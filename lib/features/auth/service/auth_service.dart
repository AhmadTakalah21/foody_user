import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:pn_fl_foody_user/features/auth/model/sign_in_model/sign_in_model.dart';
import 'package:pn_fl_foody_user/features/auth/model/sign_in_post_model/sign_in_post_model.dart';
import 'package:pn_fl_foody_user/features/auth/model/sign_up_post_model/sign_up_post_model.dart';
import 'package:pn_fl_foody_user/features/auth/model/verify_model/verify_model.dart';
import 'package:pn_fl_foody_user/global/dio/dio_client.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'auth_service_imp.dart';

abstract class AuthService {
  Future<SignInModel> signIn(SignInPostModel signInPostModel);

  Future<SignInModel> signUp(SignUpPostModel signUpPostModel);

  Future<void> verify(VerifyModel verifyModel);

  Future<void> signOut();
}
