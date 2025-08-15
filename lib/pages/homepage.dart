import 'package:assistant/models/user.model.dart';
import 'package:assistant/pages/profilpage.dart';
import 'package:assistant/tools/color.dart';
import 'package:assistant/tools/vidrateFab.dart';
import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  final User user;
  const Homepage({super.key, required this.user});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: fourthColor,
        title: Text("Bienvenue ${widget.user.name}", style:TextStyle(color: thirdColor)),
        actions: <Widget>[
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (context)=> Profilpage()));
            },
            child: Image.asset("assets/images/Ellipse.png"),
          ),
          SizedBox(width: 20,)
        ],
      ),
      backgroundColor: secondaryColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(top: 20, left: 10, right: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Services", style: TextStyle(fontSize: 25, color: fourthColor)),
              SizedBox(height: 20,),
              Container(
                height: 170,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: fifthColor,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          color: secondaryColor,
                          shape: BoxShape.circle, 
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: Image.asset("assets/images/utilisateur.png", width: 20, height: 20,),
                        )),
                      Text("Informations", style: TextStyle(fontSize: 20, color: fourthColor)),
                      Text("Solde: ${widget.user.solde}", style: TextStyle(fontSize: 15, color: fourthColor)),
                      Text("Unites: ${widget.user.unite}", style: TextStyle(fontSize: 15, color: fourthColor)),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20,),
              Container(
                height: 170,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: thirdColor,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          color: fifthColor,
                          shape: BoxShape.circle, 
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: Image.asset("assets/images/telephone.png", width: 20, height: 20,),
                        )),
                      Text("Recharge de Credit", style: TextStyle(fontSize: 20, color: fourthColor)),
                      Text("Recharger vos unites rapidement en quelques clics", style: TextStyle(fontSize: 15, color: fourthColor)),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 30,),
              Container(
                height: 170,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: thirdColor,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          color: fifthColor,
                          shape: BoxShape.circle, 
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: Image.asset("assets/images/wifi.png", width: 20, height: 20,),
                        )),
                      Text("Forfaits Internets", style: TextStyle(fontSize: 20, color: fourthColor)),
                      Text("Souscrivez aux meilleurs Forfaits Internets", style: TextStyle(fontSize: 15, color: fourthColor)),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 30,),
              Container(
                height: 170,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: thirdColor,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          color: fifthColor,
                          shape: BoxShape.circle, 
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: Image.asset("assets/images/argent.png", width: 20, height: 20,),
                        )),
                      Text("Transfert d'Argent", style: TextStyle(fontSize: 20, color: fourthColor)),
                      Text("Envoyer de l'argent a vos proches en toute securite", style: TextStyle(fontSize: 15, color: fourthColor)),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 50,),
            ],
          ),
        ),
      ),
      floatingActionButton: VibratingFAB(),
    );
  }
}