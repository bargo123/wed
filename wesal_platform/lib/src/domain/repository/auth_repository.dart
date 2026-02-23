import 'package:firebase_auth/firebase_auth.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:preferences/preferences.dart';
import 'package:wesal/src/core/services/presence_service.dart';
import 'package:wesal/src/data/user_model.dart';
import 'package:wesal/src/domain/exceptions/auth_exception.dart';

class AuthRepository {
  final FirebaseAuth _firebaseAuth;
  final GoogleSignIn _googleSignIn;
  final WesalPreferences _preferences;
  final PresenceService _presenceService;

  AuthRepository({
    required FirebaseAuth firebaseAuth,
    required GoogleSignIn googleSignIn,
    required WesalPreferences preferences,
    required PresenceService presenceService,
  }) : _firebaseAuth = firebaseAuth,
       _googleSignIn = googleSignIn,
       _preferences = preferences,
       _presenceService = presenceService;

  /// Signs in a user using Google authentication.
  /// Returns a [TaskEither] that contains either an [AuthFailure] or a [UserModel].
  TaskEither<AuthFailure, UserModel> googleSignIn() {
    return _authenticateWithGoogle()
        .flatMap(_getGoogleAuth)
        .flatMap(_createFirebaseCredential)
        .flatMap(_signInWithFirebase)
        .flatMap(_getUserWithToken)
        .chainFirst((user) {
          return TaskEither.tryCatch(
            () async {
              await _preferences.setValue('uid', user.uid);
              await _preferences.setValue('email', user.email);
              await _preferences.setValue('token', user.token);
              
              // Initialize presence service to set user online
              await _presenceService.initialize();
            },
            (error, _) =>
                AuthFailure(message: 'Error saving user data: $error'),
          );
        });
  }

  /// Signs in a user using Apple authentication.
  /// Returns a [TaskEither] that contains either an [AuthFailure] or a [UserModel].
  TaskEither<AuthFailure, UserModel> appleSignIn() {
    return _authenticateWithApple()
        .flatMap(_createAppleFirebaseCredential)
        .flatMap(_signInWithFirebase)
        .flatMap(_getUserWithToken)
        .chainFirst((user) {
          return TaskEither.tryCatch(
            () async {
              await _preferences.setValue('uid', user.uid);
              await _preferences.setValue('email', user.email);
              await _preferences.setValue('token', user.token);
              
              // Initialize presence service to set user online
              await _presenceService.initialize();
            },
            (error, _) =>
                AuthFailure(message: 'Error saving user data: $error'),
          );
        });
  }

  /// Gets Apple Sign-In data for pre-populating registration form.
  /// Returns a [TaskEither] containing Apple user data if available.
  TaskEither<AuthFailure, Map<String, String?>> getAppleSignInData() {
    return _authenticateWithApple()
        .flatMap((appleCredential) {
          return TaskEither.tryCatch(
            () async {
              // Extract Apple-provided data
              final email = appleCredential.email;
              final givenName = appleCredential.givenName;
              final familyName = appleCredential.familyName;
              
              print("AuthRepository: Apple credential data:");
              print("  email: $email");
              print("  givenName: $givenName");
              print("  familyName: $familyName");
              
              // Combine first and last name
              String? fullName;
              if (givenName != null && familyName != null) {
                fullName = '$givenName $familyName';
              } else if (givenName != null) {
                fullName = givenName;
              } else if (familyName != null) {
                fullName = familyName;
              }
              
              print("AuthRepository: Combined fullName: $fullName");
              
              // If Apple didn't provide data, we still need to proceed with sign-in
              // The user will need to enter their information manually
              final result = {
                'email': email,
                'name': fullName,
                'givenName': givenName,
                'familyName': familyName,
              };
              
              print("AuthRepository: Final result: $result");
              return result;
            },
            (error, _) => AuthFailure(message: 'Failed to get Apple data: $error'),
          );
        });
  }

  /// Initiates the Google sign-in  process.
  /// Returns a [TaskEither] containing the [GoogleSignInAccount] if successful.
  TaskEither<AuthFailure, GoogleSignInAccount> _authenticateWithGoogle() {
    return TaskEither.tryCatch(
      () => _googleSignIn.authenticate(),
      (error, _) => AuthFailure(message: 'Google sign-in failed: $error'),
    ).flatMap((account) => TaskEither.right(account));
  }

  /// Retrieves Google authentication details from the signed-in account.
  /// Returns a [TaskEither] containing [GoogleSignInAuthentication] if successful.
  TaskEither<AuthFailure, GoogleSignInAuthentication> _getGoogleAuth(
    GoogleSignInAccount account,
  ) {
    return TaskEither.tryCatch(
      () async => account.authentication,
      (error, _) =>
          AuthFailure(message: 'Google authentication failed: $error'),
    );
  }

  /// Creates Firebase credentials using Google authentication details.
  /// Returns a [TaskEither] containing [AuthCredential] if successful.
  TaskEither<AuthFailure, AuthCredential> _createFirebaseCredential(
    GoogleSignInAuthentication auth,
  ) {
    return TaskEither.tryCatch(
      () async => GoogleAuthProvider.credential(idToken: auth.idToken),
      (error, _) => AuthFailure(message: 'Credential creation failed: $error'),
    );
  }

  /// Signs in to Firebase using the provided credentials.
  /// Returns a [TaskEither] containing [UserCredential] if successful.
  TaskEither<AuthFailure, UserCredential> _signInWithFirebase(
    AuthCredential credential,
  ) {
    return TaskEither.tryCatch(
      () => _firebaseAuth.signInWithCredential(credential),
      (error, _) => AuthFailure.fromFirebase(error as FirebaseAuthException),
    );
  }

  /// Initiates the Apple sign-in process.
  /// Returns a [TaskEither] containing the [AuthorizationCredentialAppleID] if successful.
  TaskEither<AuthFailure, AuthorizationCredentialAppleID> _authenticateWithApple() {
    return TaskEither.tryCatch(
      () async {
        final credential = await SignInWithApple.getAppleIDCredential(
          scopes: [
            AppleIDAuthorizationScopes.email,
            AppleIDAuthorizationScopes.fullName,
          ],
        );
        return credential;
      },
      (error, _) => AuthFailure(message: 'Apple sign-in failed: $error'),
    );
  }

  /// Creates Firebase credentials using Apple authentication details.
  /// Returns a [TaskEither] containing [AuthCredential] if successful.
  TaskEither<AuthFailure, AuthCredential> _createAppleFirebaseCredential(
    AuthorizationCredentialAppleID appleCredential,
  ) {
    return TaskEither.tryCatch(
      () async {
        final oauthCredential = OAuthProvider("apple.com").credential(
          idToken: appleCredential.identityToken,
          accessToken: appleCredential.authorizationCode,
        );
        return oauthCredential;
      },
      (error, _) => AuthFailure(message: 'Apple credential creation failed: $error'),
    );
  }

  /// Gets the user with their ID token from Firebase.
  /// Returns a [TaskEither] containing a [UserModel] with the token.
  TaskEither<AuthFailure, UserModel> _getUserWithToken(UserCredential credential) {
    return TaskEither.tryCatch(
      () async {
        final user = credential.user;
        if (user == null) {
          throw Exception('User is null');
        }
        
        // Get the ID token from Firebase user
        final idToken = await user.getIdToken();
        
        return UserModel(
          uid: user.uid,
          email: user.email ?? "",
          token: idToken!,
        );
      },
      (error, _) => AuthFailure(message: 'Failed to get user token: $error'),
    );
  }


  TaskEither<AuthFailure, Unit> signOut() {
    return TaskEither.tryCatch(() async {
      // Set user offline before signing out
      await _presenceService.setOffline();
      
      await Future.wait([
        _firebaseAuth.signOut(),
        _googleSignIn.signOut(),
        _preferences.clear(),
      ]);
      return unit;
    }, (error, _) => AuthFailure(message: error.toString()));
  }

  /// Deletes the current user's account from Firebase Auth.
  /// Returns a [TaskEither] containing either an [AuthFailure] or [Unit].
  TaskEither<AuthFailure, Unit> deleteAccount() {
    return TaskEither.tryCatch(() async {
      final user = _firebaseAuth.currentUser;
      if (user == null) {
        throw Exception('No user is currently signed in');
      }
      
      // Set user offline before deleting account
      await _presenceService.setOffline();
      
      // Delete the user account from Firebase Auth
      await user.delete();
      
      // Sign out from Google and clear preferences
      await Future.wait([
        _googleSignIn.signOut(),
        _preferences.clear(),
      ]);
      
      return unit;
    }, (error, _) => AuthFailure(message: 'Failed to delete account: $error'));
  }
}
