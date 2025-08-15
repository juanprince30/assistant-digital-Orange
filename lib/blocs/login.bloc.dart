

import 'package:assistant/models/login.model.dart';
import 'package:assistant/models/user.model.dart';
import 'package:assistant/repositories/login.repository.dart';
import 'package:bloc/bloc.dart';

abstract class LoginEvent{}

class SendLoginRequest extends LoginEvent{
  final String phone_number;
  final int code_pin;

  SendLoginRequest({required this.phone_number, required this.code_pin});
}

abstract class LoginState{
  final Login login;
  final User user;

  LoginState({required this.login, required this.user});
}

class LoginInitialState extends LoginState{
  LoginInitialState():super(login: Login(accessToken: "", message: ""), user: User(id: 0, phone_number: "", name: "", email: "", solde: 0, unite: 0));
  
}

class LoginSuccessState extends LoginState{
  LoginSuccessState({required super.login, required super.user});

}

class LoginErrorState extends LoginState{
  final String errorMessage;
  LoginErrorState({required super.login, required this.errorMessage, required super.user});
  


}

class LoginLoadingState extends LoginState{
  LoginLoadingState({required super.login, required super.user});

}

class LoginBloc extends Bloc<LoginEvent, LoginState>{
  final LoginRepository loginRepository= LoginRepository();
  late LoginEvent lastEvent;

  LoginBloc():super(LoginInitialState()){
    on((SendLoginRequest event, emit) async{
      lastEvent= event;
      Login currentLogin=state.login;
      User currentUser=state.user;
      emit(LoginLoadingState(login: currentLogin, user: currentUser));
      print('on lance loading');
      try {
        print('on lance try et on attends la reponse');
        Map<String, dynamic> loginMessage =await loginRepository.login(event.phone_number, event.code_pin);
        print('on lance recupere la reponse');
        currentLogin=loginMessage["responseToken"];
        currentUser=loginMessage["user"];
        emit(LoginSuccessState(login: currentLogin, user: currentUser));
        await Future.delayed(const Duration(seconds: 4), () {
          emit(LoginInitialState());
          print('on emet initialstate après la connexion');
        });
        
        print('on emet loginsucces');
      } catch (err) {
        print('on recupere lerreur');
        emit(LoginErrorState(errorMessage: err.toString(), login: state.login, user: state.user));
        await Future.delayed(const Duration(seconds: 4), () {
          emit(LoginInitialState());
          print('on emet initialstate après erreur');
        });
      }
    });
  }

  
}


