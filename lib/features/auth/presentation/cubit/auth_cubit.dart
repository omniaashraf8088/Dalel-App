import 'package:bloc/bloc.dart';
import 'package:dalel_app/core/api/api_consumer.dart';
import 'package:dalel_app/core/api/chache_helper.dart';
import 'package:dalel_app/core/api/end_pionts.dart';
import 'package:dalel_app/core/error/exception.dart';
import 'package:dalel_app/core/function/upload_image_to_api.dart';
import 'package:dalel_app/features/auth/models/sign_in_model.dart';
import 'package:dalel_app/features/auth/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:meta/meta.dart';
import 'package:supabase_auth_ui/supabase_auth_ui.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final ApiConstants api;
  AuthCubit(this.api) : super(AuthInitial());

  // Controllers for sign in
  final TextEditingController signInEmail = TextEditingController();
  final TextEditingController signInPassword = TextEditingController();
  final GlobalKey<FormState> signInFormKey = GlobalKey<FormState>();

  // Controllers for sign up
  final TextEditingController signUpName = TextEditingController();
  final TextEditingController signUpEmail = TextEditingController();
  final TextEditingController signUpPassword = TextEditingController();
  final TextEditingController signUpConfirmPassword = TextEditingController();
  final TextEditingController signUpLocation = TextEditingController();
  final GlobalKey<FormState> signUpFormKey = GlobalKey<FormState>();

  dynamic profilePic;

  SignInModel? user;

  void uploadProfilePic(dynamic image) async {
    profilePic = image;
    emit(UploadProfilePic());
  }

  Future<void> signIn() async {
    try {
      emit(SignInLoadingState());
      final response = await api.post(
        EndPionts.signIn,
        data: {
          ApiKey.email: signInEmail.text,
          ApiKey.password: signInPassword.text,
        },
      );
      user = SignInModel.fromJson(response);
       final decodedToken = JwtDecoder.decode(user!.token); 
       CacheHelper().saveData(
        key: ApiKey.token,
        value:user!.token
       );
       CacheHelper().saveData(key:ApiKey.id,
       value: decodedToken[
        ApiKey.id
       ]);
      emit(SignInSuccessState());
    } on ServiceException catch (e) {
      emit(SignInFailureState(errorMessage: e.erroeModel.errorMessage));
    }
  }

  Future<void> signUp() async {
    try {
      emit(SignUpLoadingState());
      final response = await api.post(
        EndPionts.signUp,
        isFormData: true,
        data: {
          ApiKey.name: signUpName.text,
          ApiKey.email: signUpEmail.text,
          ApiKey.password: signUpPassword.text,
          ApiKey.confirmPassword: signUpConfirmPassword.text,
          ApiKey.location: signUpLocation.text,
          ApiKey.profilePic: await upLoadImageToApi(profilePic!),
        },
      );
      user = SignInModel.fromJson(response);
      final decodedToken = JwtDecoder.decode(user!.token);
      CacheHelper().saveData(key: ApiKey.token, value: user!.token);
      CacheHelper().saveData(key: ApiKey.id, value: decodedToken[ApiKey.id]);
      emit(SignUpSuccessState(message: user!.message));
    } on ServiceException catch (e) {
      emit(SignUpFailureState(errorMessage: e.erroeModel.errorMessage));
    }
  }

  Future<void> getUserProfile(String id) async {
    try {
      emit(GetUserLoadingState());
      final response = await api.get(
        EndPionts.getUserDataPiont(
          CacheHelper().getDataString(key: ApiKey.id)!,
        ),
      );
      user = SignInModel.fromJson(response);
      emit(GetUserSuccessState(userModel: UserModel.fromJson(response)));
    } on ServiceException catch (e) {
      emit(GetUserFailureState(errorMessage: e.erroeModel.errorMessage));
    }
  }
}
