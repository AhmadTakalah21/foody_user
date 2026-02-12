import 'dart:async';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:pn_fl_foody_user/features/auth/model/sign_in_model/sign_in_model.dart';
import 'package:pn_fl_foody_user/features/auth/model/sign_in_post_model/sign_in_post_model.dart';
import 'package:pn_fl_foody_user/features/auth/model/sign_up_post_model/sign_up_post_model.dart';
import 'package:pn_fl_foody_user/features/auth/model/verify_model/verify_model.dart';
import 'package:pn_fl_foody_user/features/auth/service/auth_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:easy_localization/easy_localization.dart';

part 'states/auth_state.dart';
part 'states/sign_in_state.dart';
part 'states/text_field_state.dart';

@injectable
class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this.authService) : super(AuthInitial());

  final AuthService authService;

  SignInPostModel signInPostModel = const SignInPostModel();
  SignUpPostModel signUpPostModel = const SignUpPostModel();
  VerifyModel verifyModel = const VerifyModel();

  void setUserName(String username) {
    signInPostModel = signInPostModel.copyWith(identifier: username);
  }

  void setPassword(String password) {
    signInPostModel = signInPostModel.copyWith(password: password);
  }

  void setUserNameSignUp(String username) {
    signUpPostModel = signUpPostModel.copyWith(name: username);
  }

  void setPasswordSignUp(String password) {
    signUpPostModel = signUpPostModel.copyWith(password: password);
  }

  void setPhoneNumberSignUp(String phoneNumber) {
    signUpPostModel = signUpPostModel.copyWith(phone: phoneNumber);
  }

  void setEmail(String email) {
    signUpPostModel = signUpPostModel.copyWith(email: email);
  }

  void setEmailVerify(String email) {
    verifyModel = verifyModel.copyWith(email: email);
  }

  void setCode(String code) {
    verifyModel = verifyModel.copyWith(code: code);
  }


  Future<void> signIn() async {
    final prefs = await SharedPreferences.getInstance();
    final fcmToken = prefs.getString("fcm_token");
    signInPostModel = signInPostModel.copyWith(fcmToken: fcmToken);

    emit(SignInLoading());

    try {
      final user = await authService.signIn(signInPostModel);
      emit(SignInSuccess(user));
      prefs.setBool("is_login", true);
    } catch (e) {
      String message = "unknown".tr();

      if (e is DioError) {
        final statusCode = e.response?.statusCode;

        if (statusCode == 401) {
          message = "wrong_credentials".tr();
        } else if (statusCode == 500) {
          message = "server_error".tr();
        } else if (e.type == DioErrorType.connectionTimeout ||
            e.type == DioErrorType.sendTimeout ||
            e.type == DioErrorType.receiveTimeout) {
          message = "timeout".tr();
        } else if (e.type == DioErrorType.connectionError ||
            e.error is SocketException) {
          message = "no_connection".tr();
        }
      } else if (e is SocketException) {
        message = "no_connection".tr();
      } else if (e is TimeoutException) {
        message = "timeout".tr();
      }

      emit(SignInFail(message));
    }
  }


  Future<void> signUp() async {
    emit(SignInLoading());

    try {
      final prefs = await SharedPreferences.getInstance();
      final fcmToken = prefs.getString("fcm_token");

      signUpPostModel = signUpPostModel.copyWith(fcmToken: fcmToken);

      final user = await authService.signUp(signUpPostModel);
      emit(SignUpSuccess(user));
    } catch (e) {
      String message = "unknown".tr();

      if (e.toString().contains("422")) {
        message = "username_or_email_taken".tr();
      }

      emit(SignInFail(message));
    }
  }

  Future<void> signOut() async {
    final prefs = await SharedPreferences.getInstance();
    emit(SignInLoading());

    try {
      await authService.signOut();
      emit(SignOutSuccess("logout_success".tr()));
      prefs.setBool("is_login", false);
    } catch (e) {
      emit(SignInFail("errors.unknown".tr()));
    }
  }

  Future<void> verifyEmail() async {
    final prefs = await SharedPreferences.getInstance();
    emit(SignInLoading());

    try {
      await authService.verify(verifyModel);
      emit(VerifyEmailSuccess("verify_success".tr()));
      prefs.setBool("is_login", true);
    } catch (e) {
      emit(SignInFail("errors.verification_failed".tr()));
    }
  }
}
