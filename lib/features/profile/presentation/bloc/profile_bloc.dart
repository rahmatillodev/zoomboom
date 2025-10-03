import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:zoom_boom/features/profile/domain/entities/user_entity.dart';
import 'package:zoom_boom/features/profile/domain/repository/profile_repository.dart';

part 'profile_bloc.freezed.dart';
part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileRepository _profileRepository;

  ProfileBloc(this._profileRepository) : super(const _ProfileState()) {
    on<ProfileEvent>((event, emit) async {
      await event.map(
        clearAllStates: (e) => _onClearAllStates(e, emit),
        deleteAccount: (e) => _onDeleteAccount(e, emit),
        saveUserToDB: (value) => _onSaveUserToDB(value, emit),
        getUserFromDB: (value) => _onGetUserFromDB(value, emit),
        // getAvailableProducts: (value) => _onGetAvailableProducts(value, emit),
        // purchaseProduct: (value) => _onPurchaseProduct(value, emit),
        getCurrentSubscription: (value) => _onGetCurrentSubscription(value, emit),
        checkIfUserIsAnonymous: (value) => _onCheckIfUserIsAnonymous(value, emit),
        setUserName: (value) => _onSetUserName(value, emit),
      );
    });
  }

  Future<void> _onClearAllStates(
    _ClearAllStates event,
    Emitter<ProfileState> emit,
  ) async {
    emit(const _ProfileState());
  }

  Future<void> _onCheckIfUserIsAnonymous(
    _CheckIfUserIsAnonymousEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
      successMessage: null,
      isSuccess: false,
    ));

    final result = await _profileRepository.checkIfUserIsAnonymous(
      userId: state.userFromDB?.id ?? '',
      email: state.userFromDB?.email ?? '',
      displayName: state.userFromDB?.firstName ?? ' ${state.userFromDB?.lastName}',
    );

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error,
          isSuccess: false,
        ));
      },
      (data) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: null,
          isSuccess: true,
        ));
      },
    );
  }

  Future<void> _onGetCurrentSubscription(
    _GetCurrentSubscriptionEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
      successMessage: null,
      isSuccess: false,
    ));

    final result = await _profileRepository.getCurrentSubscription();

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error,
          isSuccess: false,
          successMessage: null,
          currentSubscription: null,
        ));
      },
      (data) {
        emit(state.copyWith(
          isLoading: false,
          isSuccess: true,
          errorMessage: null,
          successMessage: 'Current subscription fetched successfully',
          currentSubscription: data,
        ));
      },
    );
  }

  /// Save the user to DB
  Future<void> _onSaveUserToDB(
    _SaveUserToDBEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
      successMessage: null,
      isSuccess: false,
    ));

    final userId = Supabase.instance.client.auth.currentUser?.id ?? '';
    final email = Supabase.instance.client.auth.currentUser?.email ?? '';
    final firstName = state.userName ??
        Supabase.instance.client.auth.currentUser?.userMetadata?['full_name']
            ?.toString()
            .split(' ')
            .first ??
        '';
    final lastName = state.lastName ??
        Supabase.instance.client.auth.currentUser?.userMetadata?['full_name']
            ?.toString()
            .split(' ')
            .last ??
        '';

    final user = UserEntity(
      id: userId,
      firstName: firstName,
      lastName: lastName,
      email: email,
      appsflyerId: event.appsflyerId,
    );

    final result = await _profileRepository.saveUserToDB(user);
    debugPrint('result: $result');

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error,
          successMessage: null,
          isSuccess: false,
        ));
      },
      (data) {
        emit(state.copyWith(
          isLoading: false,
          userFromDB: data,
          isSuccess: true,
        ));
      },
    );
  }

  /// Get the user from DB
  Future<void> _onGetUserFromDB(
    _GetUserFromDBEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
      successMessage: null,
      isSuccess: false,
    ));

    final result = await _profileRepository.getUserFromDB();
    debugPrint('get user from db result: $result');

    result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error,
          successMessage: null,
          isSuccess: false,
        ));
      },
      (data) {
        emit(state.copyWith(
          isLoading: false,
          userFromDB: data,
          isSuccess: true,
        ));
      },
    );
  }

  Future<void> _onDeleteAccount(
    _DeleteAccount event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
      successMessage: null,
      isSuccess: false,
      isDeleteAccountSuccess: false,
    ));

    final result = await _profileRepository.deleteAccount(
      state.userFromDB?.id ?? '',
    );

    await result.fold(
      (error) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: error,
          isSuccess: false,
          successMessage: null,
          isDeleteAccountSuccess: false,
        ));
      },
      (data) async {
        emit(state.copyWith(
          isLoading: false,
          isSuccess: true,
          successMessage: 'Your account has been deleted successfully',
          isDeleteAccountSuccess: true,
        ));
      },
    );
  }

  /// Set the user name
  Future<void> _onSetUserName(
    _SetUserNameEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(userName: event.userName, lastName: event.lastName));
  }
}



// Future<void> _onGetAvailableProducts(
//     _GetAvailableProductsEvent event,
//     Emitter<ProfileState> emit,
//   ) async {
//     emit(state.copyWith(
//       isLoading: true,
//       errorMessage: null,
//       successMessage: null,
//       isSuccess: false,
//     ));

//     final result = await _profileRepository.getAvailableProducts(
//       state.userFromDB?.id ?? '',
//       state.userFromDB?.email ?? '',
//       state.userFromDB?.firstName ?? ' ${state.userFromDB?.lastName}',
//     );

//     result.fold(
//       (error) {
//         emit(state.copyWith(
//           isLoading: false,
//           errorMessage: error,
//           isSuccess: false,
//           successMessage: null,
//         ));
//       },
//       (data) {
//         // Sort products: weekly first, then monthly, then yearly
//         data.sort((a, b) {
//           int getOrder(String id) {
//             if (id.contains('weekly')) return 0;
//             if (id.contains('monthly')) return 1;
//             if (id.contains('yearly')) return 2;
//             return 3;
//           }

//           return getOrder(a.identifier).compareTo(getOrder(b.identifier));
//         });

//         emit(state.copyWith(
//           isLoading: false,
//           isSuccess: true,
//           successMessage: 'Available products fetched successfully',
//           availableProducts: data,
//         ));
//       },
//     );
//   }




  // Future<void> _onPurchaseProduct(
  //   _PurchaseProductEvent event,
  //   Emitter<ProfileState> emit,
  // ) async {
  //   emit(state.copyWith(
  //     isLoading: true,
  //     isPurchaseSuccess: false,
  //     isTrialPurchaseSuccess: false,
  //     errorMessage: null,
  //     purchaseErrorMessage: null,
  //     successMessage: null,
  //   ));

  //   final result = await _profileRepository.purchaseProduct(event.product);

  //   await result.fold(
  //     (error) {
  //       emit(state.copyWith(
  //         isLoading: false,
  //         errorMessage: error,
  //         purchaseErrorMessage: error.contains('purchaseCancelledError') ? null : error,
  //         isPurchaseSuccess: false,
  //         isTrialPurchaseSuccess: false,
  //         successMessage: null,
  //       ));
  //     },
  //     (data) async {
  //       emit(state.copyWith(
  //         isLoading: false,
  //         isPurchaseSuccess: !event.isTrial,
  //         isTrialPurchaseSuccess: event.isTrial,
  //         purchaseErrorMessage: null,
  //         successMessage: 'Product purchased successfully',
  //       ));
  //     },
  //   );
  // }
