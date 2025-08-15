import 'package:assistant/blocs/login.bloc.dart';
import 'package:assistant/main.dart';
import 'package:assistant/pages/homepage.dart';
import 'package:assistant/tools/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';



class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController loginnumberController = TextEditingController();
  TextEditingController loginpinController = TextEditingController();
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fourthColor,
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top+80),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                Container(
                  width: 150,
                  height: 100,
                  decoration: BoxDecoration(
                    color: thirdColor,
                    shape: BoxShape.circle,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Image.asset("assets/images/chat-a-bulles.png", width: 50, height: 50,),
                  ),
                ),
                const Text('Orange Digital Assistant', style: TextStyle(color: thirdColor, fontSize: 25),),
                SizedBox(height: 8,),
                const Text('Vos services en quelques secondes', style: TextStyle(color: thirdColor, fontSize: 15),),
                Container(
                  margin: EdgeInsets.only(left:10, right: 10, top: 80),
                  width: MediaQuery.of(context).size.width,
                  height: 350,
                  decoration: BoxDecoration(
                    color: thirdColor,
                    borderRadius: BorderRadius.all(Radius.circular(16))
                  ),
            
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Connexion', style: TextStyle(color: fourthColor, fontSize: 25),),
                        SizedBox(height: 20),
                        Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              TextFormField(
                                controller: loginnumberController,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  LengthLimitingTextInputFormatter(8),
                                  FilteringTextInputFormatter.digitsOnly,
                                ],
                                autovalidateMode: AutovalidateMode.onUserInteraction,
                                style: const TextStyle(
                                  color: fourthColor,
                                ),
                                decoration: const InputDecoration(
                                  filled: true,
                                  fillColor: Color(0xFFF2F2F2),
                                  border: OutlineInputBorder(borderSide: BorderSide.none,borderRadius: BorderRadius.all(Radius.circular(8))),
                                  labelText: 'Numero de Telephone',
                                  prefixIcon: Icon(Icons.phone),
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Entrer votre numero';
                                  }
                              
                                  if (value.length <8) {
                                    return 'Entrer un numero valide';
                                  }
                                  return null;
                                },
                              ),
                              SizedBox(height: 10,),
                              TextFormField(
                                controller: loginpinController,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  LengthLimitingTextInputFormatter(4),
                                  FilteringTextInputFormatter.digitsOnly,
                                ],
                                autovalidateMode: AutovalidateMode.onUserInteraction,
                                style: const TextStyle(
                                  color: fourthColor,
                                ),
                                decoration: const InputDecoration(
                                  filled: true,
                                  fillColor: Color(0xFFF2F2F2),
                                  border: OutlineInputBorder(borderSide: BorderSide.none,borderRadius: BorderRadius.all(Radius.circular(8))),
                                  labelText: 'Code PIN',
                                  prefixIcon: Icon(Icons.password),
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Entrer votre Code PIN';
                                  }
                              
                                  if (value.length!=4) {
                                    return 'Entrer un code Pin valide';
                                  }
                                  return null;
                                },
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20),
                        SizedBox(
                          height: 45,
                          width: MediaQuery.of(context).size.width,
                          child: ElevatedButton(
                            onPressed: (){
                              if (_formKey.currentState!.validate()){
                               final bloc = context.read<LoginBloc>();
                                  bloc.add(SendLoginRequest(
                                    phone_number: loginnumberController.text,
                                    code_pin: int.parse(loginpinController.text),
                                  ));
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Formulaire Invalide'),
                                    backgroundColor: Colors.red,
                                    duration: Durations.long4 ,
                                  ),
                                );
                              }
                            }, 
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryColor,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: Center(
                              child: BlocBuilder<LoginBloc, LoginState>(
                                builder:(context, state) {
                                  if(state is LoginLoadingState){
                                    return Container(
                                      margin: const EdgeInsets.all(5),
                                      child: const CircularProgressIndicator(
                                          color: fourthColor,
                                        ),
                                    );
                                  }

                                  if(state is LoginSuccessState ){
                                    print("etat success");
                                    String token_recu="";
                                    WidgetsBinding.instance.addPostFrameCallback((_) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text(state.login.message.isNotEmpty
                                              ? state.login.message
                                              : 'Succès'),
                                          backgroundColor: Colors.green,
                                        ),
                                      );
                                    });
                                    //j'enregistre ici le token sur le telephone pour le stocker localement
                                    state.login.accessToken.isNotEmpty ? token_recu =state.login.accessToken : token_recu="";
                                    if(token_recu.isNotEmpty && token_recu!=""){
                                        storage.delete(key: 'token');
                                        storage.write(key: 'token', value: token_recu);
                                    }
                                    print(token_recu);
                                    final navi=Navigator.of(context);
                                    // Délai avant la navigation pour laisser le temps au SnackBar de s'afficher
                                    Future.delayed( Duration(seconds: 1), () {
                                      if (!mounted) return;
                                      navi.pushReplacement(
                                        MaterialPageRoute(builder: (context) => Homepage(user: state.user)),
                                      );
                                    });

                                    print("on navigue vers la home page");
                                  
                                    return Container(
                                      margin: const EdgeInsets.all(5),
                                      child: const Text(
                                        'Se connecter',
                                        style: TextStyle(
                                          color: fourthColor,
                                          fontFamily: 'Gendy',
                                          fontSize: 16,
                                          ),
                                      ),
                                    );
                                    
                                  }

                                  if(state is LoginErrorState){
                                    print("etat error");
                                    WidgetsBinding.instance.addPostFrameCallback((_) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text(state.errorMessage),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                    });
                                    return Container(
                                      margin: const EdgeInsets.all(5),
                                      child: const Text(
                                        'Se connecter',
                                        style: TextStyle(
                                          color: fourthColor,
                                          fontFamily: 'Gendy',
                                          fontSize: 16,
                                          ),
                                      ),
                                    );
                                  }
                                  
                                  if (state is LoginInitialState){
                                    return Container(
                                      margin: const EdgeInsets.all(5),
                                      child: const Text(
                                        'Se connecter',
                                        style: TextStyle(
                                          color: fourthColor,
                                          fontFamily: 'Gendy',
                                          fontSize: 16,
                                          ),
                                      ),
                                    );
                                  }

                                  
                                  
                                return Container();
                                }
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
