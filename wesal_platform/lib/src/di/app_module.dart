import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';
import 'package:preferences/preferences.dart';
import 'package:wesal/auth_handler.dart';
import 'package:wesal/core/utils/toasts_manager.dart';
import 'package:wesal/src/domain/repository/auth_repository.dart';
import 'package:wesal/src/domain/repository/chat_repository.dart';
import 'package:wesal/src/domain/repository/images_repository.dart';
import 'package:wesal/src/domain/repository/like_repository.dart';
import 'package:wesal/src/domain/repository/block_repository.dart';
import 'package:wesal/src/domain/repository/token_repository.dart';
import 'package:wesal/src/domain/repository/user_info_repository.dart';
import 'package:wesal/src/core/services/firebase_storage_service.dart';
import 'package:wesal/src/core/services/image_picker_service.dart';
import 'package:wesal/src/core/services/audio_recorder_service.dart';
import 'package:wesal/src/domain/usecase/block_user_use_case.dart';
import 'package:wesal/src/domain/usecase/check_user_blocked_use_case.dart';
import 'package:wesal/src/domain/usecase/check_user_existance_use_case.dart';
import 'package:wesal/src/domain/usecase/delete_account_use_case.dart';
import 'package:wesal/src/domain/usecase/deleted_images_use_case.dart';
import 'package:wesal/src/domain/usecase/get_all_chats_use_case.dart';
import 'package:wesal/src/domain/usecase/delete_chat_use_case.dart';
import 'package:wesal/src/domain/usecase/get_blocked_users_use_case.dart';
import 'package:wesal/src/domain/usecase/get_blocked_users_stream_use_case.dart';
import 'package:wesal/src/domain/usecase/get_users_who_blocked_me_use_case.dart';
import 'package:wesal/src/domain/usecase/get_users_who_blocked_me_stream_use_case.dart';
import 'package:wesal/src/domain/usecase/unblock_user_use_case.dart';
import 'package:wesal/src/domain/usecase/get_current_user_details_use_case.dart';
import 'package:wesal/src/domain/usecase/get_current_user_info_use_case.dart';
import 'package:wesal/src/domain/usecase/get_user_details_by_id_use_case.dart';
import 'package:wesal/src/domain/usecase/get_users_from_firestore_use_case.dart';
import 'package:wesal/src/domain/usecase/google_signin_use_case.dart';
import 'package:wesal/src/domain/usecase/apple_signin_use_case.dart';
import 'package:wesal/src/domain/usecase/get_apple_signin_data_use_case.dart';
import 'package:wesal/src/domain/usecase/is_user_liked_use_case.dart';
import 'package:wesal/src/domain/usecase/like_user_use_case.dart';
import 'package:wesal/src/domain/usecase/get_messages_use_case.dart';
import 'package:wesal/src/domain/usecase/remove_like_use_case.dart';
import 'package:wesal/src/domain/usecase/save_user_info_to_firestore_use_case.dart';
import 'package:wesal/src/domain/usecase/send_message_use_case.dart';
import 'package:wesal/src/domain/usecase/signout_use_case.dart';
import 'package:wesal/src/domain/usecase/update_user_value_by_key_use_case.dart';
import 'package:wesal/src/domain/usecase/upload_images_use_case.dart';
import 'package:wesal/src/presentation/chat/bloc/chat_bloc.dart';
import 'package:wesal/src/presentation/chat_list/bloc/chat_list_bloc.dart';
import 'package:wesal/src/presentation/home/bloc/home_bloc.dart';
import 'package:wesal/src/presentation/login/bloc/login_bloc.dart';
import 'package:wesal/src/presentation/likes/bloc/likes_bloc.dart';
import 'package:wesal/src/domain/usecase/get_incoming_likes_use_case.dart';
import 'package:wesal/src/presentation/profile/bloc/profile_bloc.dart';
import 'package:wesal/src/presentation/profile_details/bloc/profile_details_bloc.dart';
import 'package:wesal/src/presentation/settings/bloc/settings_bloc.dart';
import 'package:wesal/src/presentation/singup/bloc/register_bloc.dart';
import 'package:wesal/src/presentation/blocked_users/bloc/blocked_users_bloc.dart';
import 'package:wesal/src/core/utils/language_preference_manager.dart';
import 'package:wesal/src/core/services/notification_service.dart';
import 'package:wesal/src/core/services/presence_service.dart';

@module
abstract class AppModule {
  @lazySingleton
  FirebaseAuth firebaseAuth() => FirebaseAuth.instance;

  @lazySingleton
  GoogleSignIn googleSignIn() => GoogleSignIn.instance;

  @lazySingleton
  FirebaseFirestore firebaseFirestore() {
    final firestore = FirebaseFirestore.instance;
    
    // Disable caching - always fetch from server
    firestore.settings = const Settings(
      persistenceEnabled: false,
      cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
    );
    
    return firestore;
  }

  @lazySingleton
  FirebaseStorage firebaseStorage() => FirebaseStorage.instance;

  @lazySingleton
  @preResolve
  Future<WesalPreferences> preferences() => Preferences.create();

  @lazySingleton
  LanguagePreferenceManager languagePreferenceManager(WesalPreferences preferences) =>
      LanguagePreferenceManager(preferences);

  @lazySingleton
  FirebaseMessaging firebaseMessaging() => FirebaseMessaging.instance;

  @lazySingleton
  NotificationService notificationService(
    WesalPreferences preferences,
    FirebaseMessaging firebaseMessaging,
    TokenRepository tokenRepository,
  ) => NotificationService(firebaseMessaging, preferences, tokenRepository);

  @lazySingleton
  PresenceService presenceService(
    FirebaseFirestore firestore,
    FirebaseAuth firebaseAuth,
    WesalPreferences preferences,
  ) => PresenceService(
    firestore: firestore,
    auth: firebaseAuth,
    preferences: preferences,
  );


  @injectable
  AuthRepository authRepository(
    FirebaseAuth firebaseAuth,
    GoogleSignIn googleSignIn,
    WesalPreferences preferences,
    PresenceService presenceService,
  ) => AuthRepository(
    firebaseAuth: firebaseAuth,
    googleSignIn: googleSignIn,
    preferences: preferences,
    presenceService: presenceService,
  );

  @injectable
  GoogleSigninUseCase googleSigninUseCase(AuthRepository authRepository) =>
      GoogleSigninUseCase(authRepository: authRepository);

  @injectable
  AppleSigninUseCase appleSigninUseCase(AuthRepository authRepository) =>
      AppleSigninUseCase(authRepository: authRepository);


  @injectable
  LoginBloc loginBloc(
    GoogleSigninUseCase googleSigninUsecase,
    AppleSigninUseCase appleSigninUseCase,
    GetAppleSigninDataUseCase getAppleSigninDataUseCase,
    CheckUserExistanceUseCase checkUserExistanceUseCase,
  ) => LoginBloc(
    googleSigninUseCase: googleSigninUsecase,
    appleSigninUseCase: appleSigninUseCase,
    getAppleSigninDataUseCase: getAppleSigninDataUseCase,
    checkUserExistanceUseCase: checkUserExistanceUseCase,
  );

  @injectable
  RegisterBloc registerBloc(
    SaveUserInfoToFirestoreUseCase saveUserInfoUseCase,
    UploadImagesUseCase uploadImagesUseCase,
  ) => RegisterBloc(
    saveUserInfoToFirestoreUseCase: saveUserInfoUseCase,
    uploadImagesUseCase: uploadImagesUseCase,
  );

  @injectable
  ImagesRepository imagesRepository(
    FirebaseStorage firebaseStorage,
    WesalPreferences preferences,
  ) => ImagesRepository(storage: firebaseStorage, preferences: preferences);

  @injectable
  UploadImagesUseCase uploadImagesUseCase(ImagesRepository repository) =>
      UploadImagesUseCase(imagesRepository: repository);

  @injectable
  ImagePickerService imagePickerService() => ImagePickerService();

  @injectable
  FirebaseStorageService firebaseStorageService() => FirebaseStorageService();

  @injectable
  UserInfoRepository userInfoRepository(
    FirebaseFirestore firebaseFirestore,
    WesalPreferences preferences,
  ) => UserInfoRepository(
    firestore: firebaseFirestore,
    preferences: preferences,
  );

  @injectable
  SaveUserInfoToFirestoreUseCase saveUserInfoToFirestoreUseCase(
    UserInfoRepository repository,
  ) => SaveUserInfoToFirestoreUseCase(userInfoRepository: repository);

  @injectable
  AuthHandler authHandler(
    FirebaseFirestore firebaseFirestore,
    WesalPreferences preferences,
  ) => AuthHandler(firestore: firebaseFirestore, preferences: preferences);

  @lazySingleton
  HomeBloc homeBloc(
    GetUsersFromFirestoreUseCase getUsersFromFirestoreUseCase,
    SignoutUseCase signoutUseCase,
    GetBlockedUsersStreamUseCase getBlockedUsersStreamUseCase,
    GetUsersWhoBlockedMeStreamUseCase getUsersWhoBlockedMeStreamUseCase,
  ) => HomeBloc(
    getUsersFromFirestoreUseCase: getUsersFromFirestoreUseCase,
    signoutUseCase: signoutUseCase,
    getBlockedUsersStreamUseCase: getBlockedUsersStreamUseCase,
    getUsersWhoBlockedMeStreamUseCase: getUsersWhoBlockedMeStreamUseCase,
  );

  @injectable
  GetUsersFromFirestoreUseCase getUsersFromFirestoreUseCase(
    UserInfoRepository repository,
  ) => GetUsersFromFirestoreUseCase(userInfoRepository: repository);

  @injectable
  SignoutUseCase signoutUseCase(AuthRepository authRepository) =>
      SignoutUseCase(authRepository: authRepository);

  @injectable
  CheckUserExistanceUseCase checkUserExistanceUseCase(
    UserInfoRepository userInfoRepository,
  ) => CheckUserExistanceUseCase(userInfoRepository: userInfoRepository);

  @injectable
  GetCurrentUserDetailsUseCase getCurrentUserDetailsUseCase(
    UserInfoRepository userInfoRepository,
  ) => GetCurrentUserDetailsUseCase(userInfoRepository: userInfoRepository);

  @injectable
  SettingsBloc settingsBloc(
    GetCurrentUserInfoUseCase getCurrentUserInfoUseCase,
    SignoutUseCase signoutUseCase,
    DeleteAccountUseCase deleteAccountUseCase,
  ) => SettingsBloc(
    getCurrentUserInfoUseCase: getCurrentUserInfoUseCase,
    signoutUseCase: signoutUseCase,
    deleteAccountUseCase: deleteAccountUseCase,
  );
  
  @injectable
  DeleteAccountUseCase deleteAccountUseCase(
    AuthRepository authRepository,
    UserInfoRepository userInfoRepository ,
    LikeRepository likeRepository,
    ChatRepository chatRepository,
  ) => DeleteAccountUseCase(authRepository,userInfoRepository, likeRepository, chatRepository);
@injectable
     UnblockUserUseCase unblockUserUseCase(BlockRepository blockRepository) =>
      UnblockUserUseCase(blockRepository);

  @injectable
  DeleteImagesUseCase deletedImagesUseCase(ImagesRepository imagesRepository) =>
      DeleteImagesUseCase(imagesRepository: imagesRepository);

  @injectable
  UpdateUserValueByKeyUseCase updateUserValueByKeyUseCase(
    UserInfoRepository userInfoRepository,
  ) => UpdateUserValueByKeyUseCase(userRepository: userInfoRepository);

  @injectable
  ProfileBloc profileBloc(
    UploadImagesUseCase uploadImagesUseCase,
    UpdateUserValueByKeyUseCase updateUserValueByKeyUseCase,
    DeleteImagesUseCase deletedImagesUseCase,
    GetCurrentUserDetailsUseCase getCurrentUserDetailsUseCase,
    RemoveLikeUseCase removeLikeUseCase,
  ) => ProfileBloc(
    uploadImagesUseCase: uploadImagesUseCase,
    updateUserValueByKeyUseCase: updateUserValueByKeyUseCase,
    deleteImagesUseCase: deletedImagesUseCase,
    getCurrentUserDetailsUseCase: getCurrentUserDetailsUseCase, removeLikeUseCase: removeLikeUseCase,
  );

  @injectable
  GetCurrentUserInfoUseCase getCurrentUserInfoUseCase(
    UserInfoRepository userInfoRepository,
  ) => GetCurrentUserInfoUseCase(userInfoRepository: userInfoRepository);

  @injectable
  GetUserDetailsByIdUseCase getUserDetailsById(UserInfoRepository repository) =>
      GetUserDetailsByIdUseCase(repository: repository);

  @injectable
  ProfileDetailsBloc profileDetailsBloc(
    GetUserDetailsByIdUseCase getUserDetailsByIdUseCase,
    IsUserLikedUseCase isUserLikedUseCase,
    LikeUserUseCase likeUserUseCase,
    RemoveLikeUseCase removeLikeUseCase,
  ) => ProfileDetailsBloc(
    getUserDetailsByIdUseCase: getUserDetailsByIdUseCase,
    isUserLikedUseCase: isUserLikedUseCase,
    likeUserUseCase: likeUserUseCase,
    removeLikeUseCase: removeLikeUseCase,
  );

  @injectable
  LikeRepository likeRepository(
    FirebaseFirestore firestore,
    WesalPreferences preferences,
    NotificationService notificationService,
  ) => LikeRepository(
    firestore: firestore, 
    preferences: preferences,
    notificationService: notificationService,
  );

  @injectable
  LikeUserUseCase likeUserUseCase(LikeRepository likeRepository) =>
      LikeUserUseCase(likeRepository: likeRepository);

  @injectable
  IsUserLikedUseCase isUserLikedUseCase(LikeRepository likeRepository) =>
      IsUserLikedUseCase(likeRepository: likeRepository);

  @injectable
  GetIncomingLikesUseCase getIncomingLikesUseCase(
    LikeRepository likeRepository,
  ) => GetIncomingLikesUseCase(likeRepository: likeRepository);

  @lazySingleton
  LikesBloc likesBloc(
    GetIncomingLikesUseCase getIncomingLikesUseCase,
    LikeUserUseCase likeUserUseCase,
    RemoveLikeUseCase removeLikeUseCase,
  ) => LikesBloc(
    getIncomingLikesUseCase: getIncomingLikesUseCase,
    likeUserUseCase: likeUserUseCase,
    removeLikeUseCase: removeLikeUseCase,
  );

  @injectable
  RemoveLikeUseCase removeLikeUseCase(LikeRepository likeRepository) =>
      RemoveLikeUseCase(likeRepository: likeRepository);

  // Chat Repository
  @injectable
  ChatRepository chatRepository(
    FirebaseFirestore firestore,
    WesalPreferences preferences,
    NotificationService notificationService,
  ) => ChatRepository(
    firestore: firestore, 
    preferences: preferences,
    notificationService: notificationService,
  );

  // Chat Use Cases
  @injectable
  SendMessageUseCase sendMessageUseCase(ChatRepository chatRepository) =>
      SendMessageUseCase(chatRepository);

  @injectable
  GetChatMessagesUseCase getChatMessagesUseCase(ChatRepository chatRepository) =>
      GetChatMessagesUseCase(chatRepository);


  // Chat BLoC
  @injectable
  ChatBloc chatBloc(
    GetChatMessagesUseCase getChatMessagesUseCase,
    SendMessageUseCase sendMessageUseCase,
    ImagePickerService imagePickerService,
    ImagesRepository imagesRepository,
    AudioRecorderService audioRecorderService,
  ) => ChatBloc(
    getMessagesUseCase: getChatMessagesUseCase,
    sendMessageUseCase: sendMessageUseCase,
    imagePickerService: imagePickerService,
    imagesRepository: imagesRepository,
    audioRecorderService: audioRecorderService,
  );

  @injectable
  TokenRepository tokenRepository(
    FirebaseFirestore firestore,
    WesalPreferences preferences,
  ) => TokenRepository(firestore: firestore, preferences: preferences);

  // Block Repository
  @injectable
  BlockRepository blockRepository(
    FirebaseFirestore firestore,
    WesalPreferences preferences,
  ) => BlockRepository(firestore: firestore, preferences: preferences);

  @injectable
  GetBlockedUsersUseCase getBlockedUsersUseCase(BlockRepository blockRepository) =>
      GetBlockedUsersUseCase(blockRepository);

  @injectable
  GetUsersWhoBlockedMeUseCase getUsersWhoBlockedMeUseCase(BlockRepository blockRepository) =>
      GetUsersWhoBlockedMeUseCase(blockRepository);

  @injectable
  GetBlockedUsersStreamUseCase getBlockedUsersStreamUseCase(BlockRepository blockRepository) =>
      GetBlockedUsersStreamUseCase(blockRepository);

  @injectable
  GetUsersWhoBlockedMeStreamUseCase getUsersWhoBlockedMeStreamUseCase(BlockRepository blockRepository) =>
      GetUsersWhoBlockedMeStreamUseCase(blockRepository);

  @injectable
  CheckUserBlockedUseCase checkUserBlockedUseCase(BlockRepository blockRepository) =>
      CheckUserBlockedUseCase(blockRepository);

  // Blocked Users Bloc
  @injectable
  BlockedUsersBloc blockedUsersBloc(
    GetBlockedUsersUseCase getBlockedUsersUseCase,
    UnblockUserUseCase unblockUserUseCase,
    UserInfoRepository userInfoRepository,
  ) => BlockedUsersBloc(
    getBlockedUsersUseCase: getBlockedUsersUseCase,
    unblockUserUseCase: unblockUserUseCase,
    userInfoRepository: userInfoRepository,
  );

  @lazySingleton
  ToastsManager toastsManager() => ToastsManager();

  @injectable
  ChatListBloc chatListBloc(
    GetAllChatsUseCase getAllChatsUseCase,
    DeleteChatUseCase deleteChatUseCase,
  ) => ChatListBloc(
    getAllChatsUseCase: getAllChatsUseCase,
    deleteChatUseCase: deleteChatUseCase,
  );

  @injectable
  GetAllChatsUseCase getAllChatsUseCase(ChatRepository chatRepository) =>
      GetAllChatsUseCase(chatRepository);

  @injectable
  DeleteChatUseCase deleteChatUseCase(ChatRepository chatRepository) =>
      DeleteChatUseCase(chatRepository);
  @injectable
  BlockUserUseCase blockUserUseCase(BlockRepository blockRepository, LikeRepository likeRepository, ChatRepository chatRepository) =>
      BlockUserUseCase(blockRepository, likeRepository, chatRepository);
}
