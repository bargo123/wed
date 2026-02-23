import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wesal/core/utils/age_calculater.dart';
import 'package:wesal/src/data/filter_model.dart';
import 'package:wesal/src/data/user_info_model.dart';
import 'package:wesal/src/domain/usecase/get_users_from_firestore_use_case.dart';
import 'package:wesal/src/domain/usecase/get_blocked_users_stream_use_case.dart';
import 'package:wesal/src/domain/usecase/get_users_who_blocked_me_stream_use_case.dart';
import 'package:wesal/src/domain/usecase/signout_use_case.dart';

part 'home_event.dart';
part 'home_state.dart';
part 'home_bloc.freezed.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetUsersFromFirestoreUseCase _getUsersFromFirestoreUseCase;
  final GetBlockedUsersStreamUseCase _getBlockedUsersStreamUseCase;
  final GetUsersWhoBlockedMeStreamUseCase _getUsersWhoBlockedMeStreamUseCase;
  final SignoutUseCase _signoutUseCase;
  StreamSubscription<List<String>>? _blockedUsersSubscription;
  StreamSubscription<List<String>>? _usersWhoBlockedMeSubscription;
  StreamSubscription<List<UserInfoModel>>? _usersSubscription;
  
  HomeBloc({
    required GetUsersFromFirestoreUseCase getUsersFromFirestoreUseCase,
    required GetBlockedUsersStreamUseCase getBlockedUsersStreamUseCase,
    required GetUsersWhoBlockedMeStreamUseCase getUsersWhoBlockedMeStreamUseCase,
    required SignoutUseCase signoutUseCase,
  }) : _getUsersFromFirestoreUseCase = getUsersFromFirestoreUseCase,
       _getBlockedUsersStreamUseCase = getBlockedUsersStreamUseCase,
       _getUsersWhoBlockedMeStreamUseCase = getUsersWhoBlockedMeStreamUseCase,
       _signoutUseCase = signoutUseCase,
       super(const HomeState()) {
    on<_GetUsers>(_onGetUsers);
    on<_SignOut>(_onSignOut);
    on<_EmitUsers>(_onEmitUsers);
    on<_ApplyFilter>(_onApplyFilter);
    on<_ClearFilter>(_onClearFilter);
    on<_RefreshBlockedUsers>(_onRefreshBlockedUsers);
    on<_UpdateBlockedUsers>(_onUpdateBlockedUsers);
    on<_UpdateUsersWhoBlockedMe>(_onUpdateUsersWhoBlockedMe);
  }

  FutureOr<void> _onGetUsers(_GetUsers event, Emitter<HomeState> emit) async {
    // Start real-time stream for blocked users (users I have blocked)
    final blockedUsersStreamResult = await _getBlockedUsersStreamUseCase().run();
    await blockedUsersStreamResult.fold(
      (l) async {
        print("Error loading blocked users stream: $l");
        if (!emit.isDone) {
          emit(state.copyWith(blockedUserIds: []));
        }
      },
      (r) async {
        print("Started blocked users stream");
        _blockedUsersSubscription?.cancel();
        _blockedUsersSubscription = r.listen((blockedUserIds) {
          print("Real-time blocked users update: $blockedUserIds");
          if (!isClosed) {
            add(HomeEvent.updateBlockedUsers(blockedUserIds));
          }
        });
      },
    );

    // Start real-time stream for users who have blocked me
    final usersWhoBlockedMeStreamResult = await _getUsersWhoBlockedMeStreamUseCase().run();
    await usersWhoBlockedMeStreamResult.fold(
      (l) async {
        print("Error loading users who blocked me stream: $l");
        if (!emit.isDone) {
          emit(state.copyWith(usersWhoBlockedMeIds: []));
        }
      },
      (r) async {
        print("Started users who blocked me stream");
        _usersWhoBlockedMeSubscription?.cancel();
        _usersWhoBlockedMeSubscription = r.listen((usersWhoBlockedMeIds) {
          print("Real-time users who blocked me update: $usersWhoBlockedMeIds");
          if (!isClosed) {
            add(HomeEvent.updateUsersWhoBlockedMe(usersWhoBlockedMeIds));
          }
        });
      },
    );

    // Then load users
    final result = await _getUsersFromFirestoreUseCase().run();
    await result.fold(
      (l) async {
        if (!emit.isDone) {
          emit(
            state.copyWith(processState: HomeProcessState.error(l.toString())),
          );
        }
      },

      (r) async {
        print("Im here");
        _usersSubscription?.cancel();
        _usersSubscription = r.listen((data) {
          if (!isClosed) {
            add(HomeEvent.emitUsers(data));
          }
        });
      },
    );
  }

  FutureOr<void> _onSignOut(_SignOut event, Emitter<HomeState> emit) async {
    final result = await _signoutUseCase().run();
    await result.fold(
      (l) async {
        print("Something went wrong");
      },
      (r) async {
        event.onSignoutSuccess();
      },
    );
  }

  FutureOr<void> _onEmitUsers(_EmitUsers event, Emitter<HomeState> emit) {
    print("Emitting users: ${event._userInfoModel.length}");
    if (event._userInfoModel.isEmpty) {
      emit(state.copyWith(processState: HomeProcessState.empty()));
    } else {
      // Use a default filter that shows all users initially
      final defaultFilter = const FilterModel(minAge: 18, maxAge: 100, gender: GenderFilter.all());
      final filteredUsers = _applyFilters(event._userInfoModel, defaultFilter);
      emit(
        state.copyWith(
          processState: HomeProcessState.success(),
          users: event._userInfoModel,
          filteredUsers: filteredUsers,
          filter: defaultFilter,
        ),
      );
    }
  }

  FutureOr<void> _onApplyFilter(_ApplyFilter event, Emitter<HomeState> emit) {
    final filteredUsers = _applyFilters(state.users, event.filter);
    print("Filtered users: ${filteredUsers.length}");
    emit(
      state.copyWith(
        filter: event.filter,
        filteredUsers: filteredUsers,
      ),
    );
  }

  FutureOr<void> _onClearFilter(_ClearFilter event, Emitter<HomeState> emit) {
    print("Clearing filter - current users count: ${state.users.length}");
    final defaultFilter = const FilterModel(minAge: 18, maxAge: 100, gender: GenderFilter.all());
    final filteredUsers = _applyFilters(state.users, defaultFilter);
    print("After clearing filter - filtered users count: ${filteredUsers.length}");
    emit(
      state.copyWith(
        filter: defaultFilter,
        filteredUsers: filteredUsers,
      ),
    );
  }

  List<UserInfoModel> _applyFilters(List<UserInfoModel> users, FilterModel filter) {
    print("Applying filters: minAge=${filter.minAge}, maxAge=${filter.maxAge}, gender=${filter.gender}");
    print("Total users before filtering: ${users.length}");
    print("Blocked user IDs: ${state.blockedUserIds}");
    print("Users who blocked me IDs: ${state.usersWhoBlockedMeIds}");
    
    final filteredUsers = users.where((user) {
      // First check if user is blocked by me
      if (state.blockedUserIds.contains(user.id)) {
        print("User ${user.name} filtered out - blocked by me");
        return false;
      }

      // Check if user has blocked me
      if (state.usersWhoBlockedMeIds.contains(user.id)) {
        print("User ${user.name} filtered out - has blocked me");
        return false;
      }

      // Filter by age - user.age contains birth date, need to calculate actual age
      final userAge = int.tryParse(AgeCalculater.calculateAge(user.age)) ?? 0;
      print("User: ${user.name}, birthDate: ${user.age}, calculated age: $userAge, gender: ${user.gender}");
      
      if (userAge < filter.minAge || userAge > filter.maxAge) {
        print("User ${user.name} filtered out by age: $userAge not in range ${filter.minAge}-${filter.maxAge}");
        return false;
      }

      // Filter by gender
      if (filter.gender != const GenderFilter.all()) {
        final userGender = user.gender.toLowerCase();
        final genderMatch = filter.gender.when(
          all: () => true,
          male: () => userGender == 'male',
          female: () => userGender == 'female',
        );
        if (!genderMatch) {
          print("User ${user.name} filtered out by gender: $userGender doesn't match filter");
          return false;
        }
      }

      print("User ${user.name} passed all filters");
      return true;
    }).toList();
    
    print("Filtered users count: ${filteredUsers.length}");
    return filteredUsers;
  }

  FutureOr<void> _onUpdateBlockedUsers(_UpdateBlockedUsers event, Emitter<HomeState> emit) {
    print("Updating blocked users: ${event.blockedUserIds}");
    emit(state.copyWith(blockedUserIds: event.blockedUserIds));
    
    // Reapply filters with updated blocked users
    if (state.users.isNotEmpty) {
      final filteredUsers = _applyFilters(state.users, state.filter);
      emit(state.copyWith(filteredUsers: filteredUsers));
    }
  }

  FutureOr<void> _onUpdateUsersWhoBlockedMe(_UpdateUsersWhoBlockedMe event, Emitter<HomeState> emit) {
    print("Updating users who blocked me: ${event.usersWhoBlockedMeIds}");
    emit(state.copyWith(usersWhoBlockedMeIds: event.usersWhoBlockedMeIds));
    
    // Reapply filters with updated users who blocked me
    if (state.users.isNotEmpty) {
      final filteredUsers = _applyFilters(state.users, state.filter);
      emit(state.copyWith(filteredUsers: filteredUsers));
    }
  }

  FutureOr<void> _onRefreshBlockedUsers(_RefreshBlockedUsers event, Emitter<HomeState> emit) async {
    // This method is no longer needed since we have real-time streams
    // But keeping it for backward compatibility
    print("Refresh blocked users - using real-time streams instead");
  }

  @override
  Future<void> close() {
    _blockedUsersSubscription?.cancel();
    _usersWhoBlockedMeSubscription?.cancel();
    _usersSubscription?.cancel();
    return super.close();
  }
}
