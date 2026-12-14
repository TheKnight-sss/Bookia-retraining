import 'package:bookia/feature/auth/data/models/auth_params.dart';
import 'package:bookia/feature/auth/data/repo/auth_rep.dart';
import 'package:bookia/feature/auth/presentation/cubit/auth_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitialState());

  var formkey = GlobalKey<FormState>();
  var emailController = TextEditingController();
  var nameController = TextEditingController();
  var passwordController = TextEditingController();
  var confirmpassController = TextEditingController();

  register() async {
    emit(AuthLoadingState());

    var res = await AuthRep.register(
      AuthParams(
        name: nameController.text,
        email: emailController.text,
        password: passwordController.text,
        confirmpassword: confirmpassController.text,
      ),
    );
    if (res != null) {
      emit(AuthSuccessState());
    } else {
      emit(AuthFailedState());
    }
  }

  login() async {
    emit(AuthLoadingState());

    var res = await AuthRep.login(
      AuthParams(
        email: emailController.text,
        password: passwordController.text,
      ),
    );
    if (res != null) {
      emit(AuthSuccessState());
    } else {
      emit(AuthFailedState());
    }
  }
}
