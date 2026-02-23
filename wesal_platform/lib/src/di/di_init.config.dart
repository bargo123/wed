// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:cloud_firestore/cloud_firestore.dart' as _i974;
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:firebase_messaging/firebase_messaging.dart' as _i892;
import 'package:firebase_storage/firebase_storage.dart' as _i457;
import 'package:get_it/get_it.dart' as _i174;
import 'package:google_sign_in/google_sign_in.dart' as _i116;
import 'package:injectable/injectable.dart' as _i526;
import 'package:preferences/preferences.dart' as _i695;
import 'package:wesal/auth_handler.dart' as _i675;
import 'package:wesal/core/utils/toasts_manager.dart' as _i382;
import 'package:wesal/src/core/services/audio_recorder_service.dart' as _i800;
import 'package:wesal/src/core/services/firebase_storage_service.dart' as _i657;
import 'package:wesal/src/core/services/image_picker_service.dart' as _i853;
import 'package:wesal/src/core/services/notification_service.dart' as _i500;
import 'package:wesal/src/core/services/presence_service.dart' as _i301;
import 'package:wesal/src/core/utils/language_preference_manager.dart' as _i426;
import 'package:wesal/src/di/app_module.dart' as _i280;
import 'package:wesal/src/domain/repository/auth_repository.dart' as _i788;
import 'package:wesal/src/domain/repository/block_repository.dart' as _i860;
import 'package:wesal/src/domain/repository/chat_repository.dart' as _i731;
import 'package:wesal/src/domain/repository/images_repository.dart' as _i365;
import 'package:wesal/src/domain/repository/like_repository.dart' as _i540;
import 'package:wesal/src/domain/repository/token_repository.dart' as _i931;
import 'package:wesal/src/domain/repository/user_info_repository.dart' as _i708;
import 'package:wesal/src/domain/usecase/apple_signin_use_case.dart' as _i804;
import 'package:wesal/src/domain/usecase/block_user_use_case.dart' as _i733;
import 'package:wesal/src/domain/usecase/check_user_blocked_use_case.dart'
    as _i938;
import 'package:wesal/src/domain/usecase/check_user_existance_use_case.dart'
    as _i500;
import 'package:wesal/src/domain/usecase/delete_account_use_case.dart' as _i834;
import 'package:wesal/src/domain/usecase/delete_chat_use_case.dart' as _i1015;
import 'package:wesal/src/domain/usecase/deleted_images_use_case.dart' as _i967;
import 'package:wesal/src/domain/usecase/get_all_chats_use_case.dart' as _i140;
import 'package:wesal/src/domain/usecase/get_apple_signin_data_use_case.dart'
    as _i969;
import 'package:wesal/src/domain/usecase/get_blocked_users_stream_use_case.dart'
    as _i174;
import 'package:wesal/src/domain/usecase/get_blocked_users_use_case.dart'
    as _i633;
import 'package:wesal/src/domain/usecase/get_current_user_details_use_case.dart'
    as _i312;
import 'package:wesal/src/domain/usecase/get_current_user_info_use_case.dart'
    as _i276;
import 'package:wesal/src/domain/usecase/get_incoming_likes_use_case.dart'
    as _i561;
import 'package:wesal/src/domain/usecase/get_messages_use_case.dart' as _i621;
import 'package:wesal/src/domain/usecase/get_user_details_by_id_use_case.dart'
    as _i636;
import 'package:wesal/src/domain/usecase/get_user_presence_use_case.dart'
    as _i192;
import 'package:wesal/src/domain/usecase/get_users_from_firestore_use_case.dart'
    as _i576;
import 'package:wesal/src/domain/usecase/get_users_who_blocked_me_stream_use_case.dart'
    as _i513;
import 'package:wesal/src/domain/usecase/get_users_who_blocked_me_use_case.dart'
    as _i493;
import 'package:wesal/src/domain/usecase/google_signin_use_case.dart' as _i1061;
import 'package:wesal/src/domain/usecase/is_user_liked_use_case.dart' as _i334;
import 'package:wesal/src/domain/usecase/like_user_use_case.dart' as _i711;
import 'package:wesal/src/domain/usecase/remove_like_use_case.dart' as _i654;
import 'package:wesal/src/domain/usecase/save_user_info_to_firestore_use_case.dart'
    as _i38;
import 'package:wesal/src/domain/usecase/send_message_use_case.dart' as _i659;
import 'package:wesal/src/domain/usecase/signout_use_case.dart' as _i249;
import 'package:wesal/src/domain/usecase/unblock_user_use_case.dart' as _i209;
import 'package:wesal/src/domain/usecase/update_user_value_by_key_use_case.dart'
    as _i577;
import 'package:wesal/src/domain/usecase/upload_images_use_case.dart' as _i616;
import 'package:wesal/src/presentation/blocked_users/bloc/blocked_users_bloc.dart'
    as _i424;
import 'package:wesal/src/presentation/chat/bloc/chat_bloc.dart' as _i646;
import 'package:wesal/src/presentation/chat_list/bloc/chat_list_bloc.dart'
    as _i364;
import 'package:wesal/src/presentation/home/bloc/home_bloc.dart' as _i465;
import 'package:wesal/src/presentation/likes/bloc/likes_bloc.dart' as _i46;
import 'package:wesal/src/presentation/login/bloc/login_bloc.dart' as _i335;
import 'package:wesal/src/presentation/profile/bloc/profile_bloc.dart' as _i433;
import 'package:wesal/src/presentation/profile_details/bloc/profile_details_bloc.dart'
    as _i309;
import 'package:wesal/src/presentation/settings/bloc/settings_bloc.dart'
    as _i304;
import 'package:wesal/src/presentation/singup/bloc/register_bloc.dart' as _i518;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    gh.factory<_i853.ImagePickerService>(() => appModule.imagePickerService());
    gh.factory<_i657.FirebaseStorageService>(
      () => appModule.firebaseStorageService(),
    );
    gh.factory<_i800.AudioRecorderService>(() => _i800.AudioRecorderService());
    gh.lazySingleton<_i59.FirebaseAuth>(() => appModule.firebaseAuth());
    gh.lazySingleton<_i116.GoogleSignIn>(() => appModule.googleSignIn());
    gh.lazySingleton<_i974.FirebaseFirestore>(
      () => appModule.firebaseFirestore(),
    );
    gh.lazySingleton<_i457.FirebaseStorage>(() => appModule.firebaseStorage());
    await gh.lazySingletonAsync<_i695.WesalPreferences>(
      () => appModule.preferences(),
      preResolve: true,
    );
    gh.lazySingleton<_i892.FirebaseMessaging>(
      () => appModule.firebaseMessaging(),
    );
    gh.lazySingleton<_i382.ToastsManager>(() => appModule.toastsManager());
    gh.lazySingleton<_i426.LanguagePreferenceManager>(
      () => appModule.languagePreferenceManager(gh<_i695.WesalPreferences>()),
    );
    gh.factory<_i931.TokenRepository>(
      () => appModule.tokenRepository(
        gh<_i974.FirebaseFirestore>(),
        gh<_i695.WesalPreferences>(),
      ),
    );
    gh.factory<_i860.BlockRepository>(
      () => appModule.blockRepository(
        gh<_i974.FirebaseFirestore>(),
        gh<_i695.WesalPreferences>(),
      ),
    );
    gh.lazySingleton<_i301.PresenceService>(
      () => appModule.presenceService(
        gh<_i974.FirebaseFirestore>(),
        gh<_i59.FirebaseAuth>(),
        gh<_i695.WesalPreferences>(),
      ),
    );
    gh.factory<_i365.ImagesRepository>(
      () => appModule.imagesRepository(
        gh<_i457.FirebaseStorage>(),
        gh<_i695.WesalPreferences>(),
      ),
    );
    gh.factory<_i708.UserInfoRepository>(
      () => appModule.userInfoRepository(
        gh<_i974.FirebaseFirestore>(),
        gh<_i695.WesalPreferences>(),
      ),
    );
    gh.factory<_i675.AuthHandler>(
      () => appModule.authHandler(
        gh<_i974.FirebaseFirestore>(),
        gh<_i695.WesalPreferences>(),
      ),
    );
    gh.factory<_i967.DeleteImagesUseCase>(
      () => appModule.deletedImagesUseCase(gh<_i365.ImagesRepository>()),
    );
    gh.lazySingleton<_i500.NotificationService>(
      () => appModule.notificationService(
        gh<_i695.WesalPreferences>(),
        gh<_i892.FirebaseMessaging>(),
        gh<_i931.TokenRepository>(),
      ),
    );
    gh.factory<_i38.SaveUserInfoToFirestoreUseCase>(
      () => appModule.saveUserInfoToFirestoreUseCase(
        gh<_i708.UserInfoRepository>(),
      ),
    );
    gh.factory<_i576.GetUsersFromFirestoreUseCase>(
      () => appModule.getUsersFromFirestoreUseCase(
        gh<_i708.UserInfoRepository>(),
      ),
    );
    gh.factory<_i636.GetUserDetailsByIdUseCase>(
      () => appModule.getUserDetailsById(gh<_i708.UserInfoRepository>()),
    );
    gh.factory<_i500.CheckUserExistanceUseCase>(
      () => appModule.checkUserExistanceUseCase(gh<_i708.UserInfoRepository>()),
    );
    gh.factory<_i312.GetCurrentUserDetailsUseCase>(
      () => appModule.getCurrentUserDetailsUseCase(
        gh<_i708.UserInfoRepository>(),
      ),
    );
    gh.factory<_i577.UpdateUserValueByKeyUseCase>(
      () =>
          appModule.updateUserValueByKeyUseCase(gh<_i708.UserInfoRepository>()),
    );
    gh.factory<_i276.GetCurrentUserInfoUseCase>(
      () => appModule.getCurrentUserInfoUseCase(gh<_i708.UserInfoRepository>()),
    );
    gh.factory<_i788.AuthRepository>(
      () => appModule.authRepository(
        gh<_i59.FirebaseAuth>(),
        gh<_i116.GoogleSignIn>(),
        gh<_i695.WesalPreferences>(),
        gh<_i301.PresenceService>(),
      ),
    );
    gh.factory<_i540.LikeRepository>(
      () => appModule.likeRepository(
        gh<_i974.FirebaseFirestore>(),
        gh<_i695.WesalPreferences>(),
        gh<_i500.NotificationService>(),
      ),
    );
    gh.factory<_i731.ChatRepository>(
      () => appModule.chatRepository(
        gh<_i974.FirebaseFirestore>(),
        gh<_i695.WesalPreferences>(),
        gh<_i500.NotificationService>(),
      ),
    );
    gh.factory<_i209.UnblockUserUseCase>(
      () => appModule.unblockUserUseCase(gh<_i860.BlockRepository>()),
    );
    gh.factory<_i633.GetBlockedUsersUseCase>(
      () => appModule.getBlockedUsersUseCase(gh<_i860.BlockRepository>()),
    );
    gh.factory<_i493.GetUsersWhoBlockedMeUseCase>(
      () => appModule.getUsersWhoBlockedMeUseCase(gh<_i860.BlockRepository>()),
    );
    gh.factory<_i174.GetBlockedUsersStreamUseCase>(
      () => appModule.getBlockedUsersStreamUseCase(gh<_i860.BlockRepository>()),
    );
    gh.factory<_i513.GetUsersWhoBlockedMeStreamUseCase>(
      () => appModule.getUsersWhoBlockedMeStreamUseCase(
        gh<_i860.BlockRepository>(),
      ),
    );
    gh.factory<_i938.CheckUserBlockedUseCase>(
      () => appModule.checkUserBlockedUseCase(gh<_i860.BlockRepository>()),
    );
    gh.factory<_i616.UploadImagesUseCase>(
      () => appModule.uploadImagesUseCase(gh<_i365.ImagesRepository>()),
    );
    gh.factory<_i192.GetUserPresenceUseCase>(
      () => _i192.GetUserPresenceUseCase(gh<_i731.ChatRepository>()),
    );
    gh.factory<_i834.DeleteAccountUseCase>(
      () => appModule.deleteAccountUseCase(
        gh<_i788.AuthRepository>(),
        gh<_i708.UserInfoRepository>(),
        gh<_i540.LikeRepository>(),
        gh<_i731.ChatRepository>(),
      ),
    );
    gh.factory<_i1061.GoogleSigninUseCase>(
      () => appModule.googleSigninUseCase(gh<_i788.AuthRepository>()),
    );
    gh.factory<_i804.AppleSigninUseCase>(
      () => appModule.appleSigninUseCase(gh<_i788.AuthRepository>()),
    );
    gh.factory<_i249.SignoutUseCase>(
      () => appModule.signoutUseCase(gh<_i788.AuthRepository>()),
    );
    gh.factory<_i733.BlockUserUseCase>(
      () => appModule.blockUserUseCase(
        gh<_i860.BlockRepository>(),
        gh<_i540.LikeRepository>(),
        gh<_i731.ChatRepository>(),
      ),
    );
    gh.factory<_i711.LikeUserUseCase>(
      () => appModule.likeUserUseCase(gh<_i540.LikeRepository>()),
    );
    gh.factory<_i334.IsUserLikedUseCase>(
      () => appModule.isUserLikedUseCase(gh<_i540.LikeRepository>()),
    );
    gh.factory<_i561.GetIncomingLikesUseCase>(
      () => appModule.getIncomingLikesUseCase(gh<_i540.LikeRepository>()),
    );
    gh.factory<_i654.RemoveLikeUseCase>(
      () => appModule.removeLikeUseCase(gh<_i540.LikeRepository>()),
    );
    gh.factory<_i304.SettingsBloc>(
      () => appModule.settingsBloc(
        gh<_i276.GetCurrentUserInfoUseCase>(),
        gh<_i249.SignoutUseCase>(),
        gh<_i834.DeleteAccountUseCase>(),
      ),
    );
    gh.factory<_i309.ProfileDetailsBloc>(
      () => appModule.profileDetailsBloc(
        gh<_i636.GetUserDetailsByIdUseCase>(),
        gh<_i334.IsUserLikedUseCase>(),
        gh<_i711.LikeUserUseCase>(),
        gh<_i654.RemoveLikeUseCase>(),
      ),
    );
    gh.factory<_i969.GetAppleSigninDataUseCase>(
      () => _i969.GetAppleSigninDataUseCase(
        authRepository: gh<_i788.AuthRepository>(),
      ),
    );
    gh.factory<_i659.SendMessageUseCase>(
      () => appModule.sendMessageUseCase(gh<_i731.ChatRepository>()),
    );
    gh.factory<_i621.GetChatMessagesUseCase>(
      () => appModule.getChatMessagesUseCase(gh<_i731.ChatRepository>()),
    );
    gh.factory<_i140.GetAllChatsUseCase>(
      () => appModule.getAllChatsUseCase(gh<_i731.ChatRepository>()),
    );
    gh.factory<_i1015.DeleteChatUseCase>(
      () => appModule.deleteChatUseCase(gh<_i731.ChatRepository>()),
    );
    gh.factory<_i335.LoginBloc>(
      () => appModule.loginBloc(
        gh<_i1061.GoogleSigninUseCase>(),
        gh<_i804.AppleSigninUseCase>(),
        gh<_i969.GetAppleSigninDataUseCase>(),
        gh<_i500.CheckUserExistanceUseCase>(),
      ),
    );
    gh.factory<_i424.BlockedUsersBloc>(
      () => appModule.blockedUsersBloc(
        gh<_i633.GetBlockedUsersUseCase>(),
        gh<_i209.UnblockUserUseCase>(),
        gh<_i708.UserInfoRepository>(),
      ),
    );
    gh.lazySingleton<_i465.HomeBloc>(
      () => appModule.homeBloc(
        gh<_i576.GetUsersFromFirestoreUseCase>(),
        gh<_i249.SignoutUseCase>(),
        gh<_i174.GetBlockedUsersStreamUseCase>(),
        gh<_i513.GetUsersWhoBlockedMeStreamUseCase>(),
      ),
    );
    gh.factory<_i364.ChatListBloc>(
      () => appModule.chatListBloc(
        gh<_i140.GetAllChatsUseCase>(),
        gh<_i1015.DeleteChatUseCase>(),
      ),
    );
    gh.factory<_i518.RegisterBloc>(
      () => appModule.registerBloc(
        gh<_i38.SaveUserInfoToFirestoreUseCase>(),
        gh<_i616.UploadImagesUseCase>(),
      ),
    );
    gh.factory<_i433.ProfileBloc>(
      () => appModule.profileBloc(
        gh<_i616.UploadImagesUseCase>(),
        gh<_i577.UpdateUserValueByKeyUseCase>(),
        gh<_i967.DeleteImagesUseCase>(),
        gh<_i312.GetCurrentUserDetailsUseCase>(),
        gh<_i654.RemoveLikeUseCase>(),
      ),
    );
    gh.factory<_i646.ChatBloc>(
      () => appModule.chatBloc(
        gh<_i621.GetChatMessagesUseCase>(),
        gh<_i659.SendMessageUseCase>(),
        gh<_i853.ImagePickerService>(),
        gh<_i365.ImagesRepository>(),
        gh<_i800.AudioRecorderService>(),
      ),
    );
    gh.lazySingleton<_i46.LikesBloc>(
      () => appModule.likesBloc(
        gh<_i561.GetIncomingLikesUseCase>(),
        gh<_i711.LikeUserUseCase>(),
        gh<_i654.RemoveLikeUseCase>(),
      ),
    );
    return this;
  }
}

class _$AppModule extends _i280.AppModule {}
