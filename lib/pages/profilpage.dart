import 'package:assistant/tools/color.dart';
import 'package:flutter/material.dart';

class Profilpage extends StatefulWidget {
  const Profilpage({super.key});


  @override
  State<Profilpage> createState() => _ProfilpageState();
}

class _ProfilpageState extends State<Profilpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: secondaryColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              width: MediaQuery.of(context).size.width,
              height: 300,
              child: Stack(
                children: [ 
                  Container(
                    color: primaryColor,
                    width: MediaQuery.of(context).size.width,
                    height: 263,),
                  Positioned(
                    top: 0,
                    child: Padding(
                      padding:  EdgeInsets.only(top: MediaQuery.of(context).padding.top+10, left: 20),
                      child: FloatingActionButton(
                        onPressed: (){
                          Navigator.of(context).pop();
                        },
                        backgroundColor: fourthColor,
                        child: const Icon(Icons.arrow_back, size: 20,color: thirdColor,),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 0,
                    left: (MediaQuery.of(context).size.width/2)-120/2,
                    child: Padding(
                      padding:  EdgeInsets.only(top: MediaQuery.of(context).padding.top+20, left: 20),
                      child: const Text("Profil", style: TextStyle(fontFamily: "Gendy", fontSize: 28),),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    left: (MediaQuery.of(context).size.width/2)-120/2,
                    child: Stack(
                      children: [
                        CircleAvatar(
                              backgroundImage: const AssetImage("assets/images/Ellipse.png"), 
                              radius: 60.0,
                            ),
                         Positioned(
                          bottom: 0,
                          right: 0,
                          child: GestureDetector(
                            onTap: (){
                            },
                            child: Container(
                              height: 35,
                              width: 35,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                color: thirdColor,
                              ),
                              child: const Icon(Icons.edit),
                            ),
                          ),
                         ),

                      ],
                    ),
                  ),
                ]
              ),
            ),
            const SizedBox(
              height: 5,
            ),
            Text("Juan Prince", style: const TextStyle(fontSize: 25, ),),
            Text( "67501316", style: const TextStyle(fontSize: 20,),),
            const SizedBox(
              height: 33,
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width-61,
              height: 390,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: MediaQuery.of(context).size.width-61,
                    height: 100,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF4F4F4),
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: fourthColor, // Couleur de l'ombre avec transparence
                          spreadRadius: 2, // Expansion de l'ombre
                          blurRadius: 10, // Flou de l'ombre
                          offset: const Offset(2, 4), // Décalage horizontal et vertical de l'ombre
                        ),
                      ],
                    ),
                    child:  Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left :10.0, right: 10.0),
                          child: Row(
                            children: [
                              Icon(Icons.history, size: 24,),
                              const SizedBox(
                                width: 13,
                              ),
                              const Text("Historiques", style: TextStyle(fontFamily: "Gendy", fontSize :20),),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left :10.0, right: 10.0),
                          child: Row(
                            children: [
                              Icon(Icons.notifications, size: 24,),
                              const SizedBox(
                                width: 13,
                              ),
                              const Text("Notifications", style: TextStyle(fontFamily: "Gendy", fontSize :20),),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left :10.0, right: 10.0),
                          child: Row(
                            children: [
                              Icon(Icons.language, size: 24,),
                              const SizedBox(
                                width: 13,
                              ),
                              const Text("Langue", style: TextStyle(fontFamily: "Gendy", fontSize :20),),
                            ],
                          ),
                        )
                      ],
                    ),
                  ), 
                  Container(
                    width: MediaQuery.of(context).size.width-61,
                    height: 86,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF4F4F4),
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: fourthColor, // Couleur de l'ombre avec transparence
                          spreadRadius: 2, // Expansion de l'ombre
                          blurRadius: 10, // Flou de l'ombre
                          offset: const Offset(2, 4), // Décalage horizontal et vertical de l'ombre
                        ),
                      ],
                    ),
                    child:const Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left :10.0, right: 10.0),
                          child: Row(
                            children: [
                              Icon(Icons.security, size: 24,),
                              SizedBox(
                                width: 13,
                              ),
                              Text("Securite", style: TextStyle(fontFamily: "Gendy", fontSize :20),),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left :10.0, right: 10.0),
                          child: Row(
                            children: [
                              Icon(Icons.favorite, size: 24,),
                              SizedBox(
                                width: 13,
                              ),
                              Text("Theme", style: TextStyle(fontFamily: "Gendy", fontSize :20),),
                            ],
                          ),
                        ),
                        
                      ],
                    ),
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width-61,
                    height: 121,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF4F4F4),
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: fourthColor, // Couleur de l'ombre avec transparence
                          spreadRadius: 2, // Expansion de l'ombre
                          blurRadius: 10, // Flou de l'ombre
                          offset: const Offset(2, 4), // Décalage horizontal et vertical de l'ombre
                        ),
                      ],
                    ),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left :10.0, right: 10.0),
                          child: Row(
                            children: [
                              Icon(Icons.assistant, size: 24,),
                              SizedBox(
                                width: 13,
                              ),
                              Text("Aide et Assistance", style: TextStyle(fontFamily: "Gendy", fontSize :20),),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left :10.0, right: 10.0),
                          child: Row(
                            children: [
                              Icon(Icons.contact_support, size: 24,),
                              SizedBox(
                                width: 13,
                              ),
                              Text("Contactez nous", style: TextStyle(fontFamily: "Gendy", fontSize :20),),
                            ],
                          ),
                        ),
                        Padding(
                          padding:  EdgeInsets.only(left :10.0, right: 10.0),
                          child: Row(
                            children: [
                              Icon(Icons.lock, size: 24,),
                              SizedBox(
                                width: 13,
                              ),
                              Text("Confidentialite", style: TextStyle(fontFamily: "Gendy", fontSize :20),),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    width: MediaQuery.of(context).size.width-61,
                    height: 40,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF4F4F4),
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: fourthColor, // Couleur de l'ombre avec transparence
                          spreadRadius: 2, // Expansion de l'ombre
                          blurRadius: 10, // Flou de l'ombre
                          offset: const Offset(2, 4), // Décalage horizontal et vertical de l'ombre
                        ),
                      ],
                    ),
                    child: Padding(
                          padding: const EdgeInsets.only(left :10.0, right: 10.0),
                          child: Row(
                            children: [
                              const Icon(Icons.logout_outlined, size: 24, color: primaryColor,),
                              const SizedBox(
                                width: 13,
                              ),
                              TextButton(
                              onPressed: () {
                                
                              }, 
                              child: const Text("Se Deconnecter", style: TextStyle(fontFamily: "Gendy", fontSize :20, color: primaryColor),),),
                            ],
                          ),
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}