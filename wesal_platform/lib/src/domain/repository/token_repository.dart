import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fpdart/fpdart.dart';
import 'package:preferences/preferences.dart';
import 'package:wesal/core/constants/app_constants.dart';

class TokenRepository {
  final FirebaseFirestore _firestore;
  final WesalPreferences _preferences;

  TokenRepository({required FirebaseFirestore firestore, required WesalPreferences preferences}) : _firestore = firestore, _preferences = preferences;


  TaskEither<Exception, void> saveToken(String token) {
    final userId = _preferences.getValue(AppConstants.uid, "");

    return TaskEither.tryCatch(() async {
      await _firestore.collection(AppConstants.tokens).doc(userId).set({
        'token': token,
      });
    }, (error, stackTrace) => Exception(error.toString()));
  }

  TaskEither<Exception, String> getToken(String userId) {
    return TaskEither.tryCatch(() async {
      final token = await _firestore.collection(AppConstants.tokens).doc(userId).get();
      return token.data()?['token'] ?? "";
    }, (error, stackTrace) => Exception(error.toString()));
  }
 
}