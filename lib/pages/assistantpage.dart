import 'package:assistant/blocs/chatbot.bloc.dart';
import 'package:assistant/main.dart';
import 'package:assistant/models/message.model.dart';
import 'package:assistant/models/plandata.model.dart';
import 'package:assistant/tools/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Assistantpage extends StatefulWidget {
  const Assistantpage({super.key});

  @override
  State<Assistantpage> createState() => _AssistantpageState();
}

class _AssistantpageState extends State<Assistantpage> {

  final messageKey= GlobalKey<FormState>();
  TextEditingController messageController=TextEditingController();
  final ScrollController _scrollController = ScrollController();
  String token="";
  String next="";
  
  List<Message> messages = [
    Message(body: "Bienvenue, Je suis l'Orange Digital Assistant", sender: "his", date: "20/06/2025"),
  ];

  void addMessage(String body) {
    DateTime now = DateTime.now();
    String currentDate = "${now.day.toString().padLeft(2, '0')}/${now.month.toString().padLeft(2, '0')}/${now.year}";
    setState(() {
      messages.add(
        Message(
          body: body,
          sender: "me",
          date: currentDate,
        ),
      );
      _scrollToBottom();
    });
  }

  void addMessagehis(String body) {
    DateTime now = DateTime.now();
    String currentDate = "${now.day.toString().padLeft(2, '0')}/${now.month.toString().padLeft(2, '0')}/${now.year}";
    
    setState(() {
      messages.add(
        Message(
          body: body,
          sender: "his",
          date: currentDate,
        ),
      );
      _scrollToBottom();
    });
  }

  void addPlanButtonsMessage(List<Plan> plans) {
  DateTime now = DateTime.now();
  String currentDate = "${now.day.toString().padLeft(2, '0')}/${now.month.toString().padLeft(2, '0')}/${now.year}";
  
  setState(() {
    messages.add(
      Message(
        body: "", // Pas de texte
        sender: "his",
        date: currentDate,
        isPlanButtons: true,
        plans: plans,
      ),
    );
    _scrollToBottom();
  });
}


  Future<void> readToken() async {
    token = (await storage.read(key: 'token'))!;
    if (token != null) {
      print("Token récupéré : $token");
    } else {
      print("Token indisponible");
    }
  }



  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
      }
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _scrollToBottom();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Orange Digital Assitant",style:TextStyle(color: thirdColor)),
        backgroundColor: fourthColor,
        actions: [
          GestureDetector(
            onTap: () {
              readToken();
              
              if (token.isNotEmpty) {
                  messageController.clear();
                  context.read<ChatBloc>().add(
                    GetInfoResponse(token),
                  );
                  addMessage("Je veux consulter mes infos et mes historiques");
                  
                } else {
                  print("⚠️ Token manquant ou vide");
                }
                
            },
            child: Icon(Icons.info, size: 30,)
          ),
        ],
        iconTheme: IconThemeData(
          color: thirdColor, // ou ta couleur personnalisée
        ),
      ),
      backgroundColor: secondaryColor,
      body: Container(
          height: MediaQuery.of(context).size.height-80-MediaQuery.of(context).viewInsets.bottom,
          width: MediaQuery.of(context).size.width,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              
              Expanded(
                child: ListView.separated(
                  controller: _scrollController,
                  separatorBuilder: (context, index) => const SizedBox(height: 12),
                  scrollDirection: Axis.vertical,
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    // Vérifie si la date est différente de la précédente
                    bool showDate = (index == 0) || (messages[index].date != messages[index - 1].date);
                    
                    return Column(
  crossAxisAlignment: CrossAxisAlignment.stretch,
  children: [
    if (showDate)
      Padding(
        padding: const EdgeInsets.only(top: 10.0, bottom: 10.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Container(
              width: MediaQuery.of(context).size.width / 3,
              height: 2,
              color: fourthColor,
            ),
            Text(
              messages[index].date,
              style: const TextStyle(color: fourthColor),
            ),
            Container(
              width: MediaQuery.of(context).size.width / 3,
              height: 2,
              color: fourthColor,
            ),
          ],
        ),
      ),

    // Affichage du message
    messages[index].sender == "me"
        ? Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                width: (MediaQuery.of(context).size.width * 2) / 3,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(15),
                    bottomLeft: Radius.circular(15),
                    topRight: Radius.circular(15),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(messages[index].body,
                        style: const TextStyle(color: Colors.white)),
                  ],
                ),
              ),
            ],
          )
        : Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                width: (MediaQuery.of(context).size.width * 2) / 3,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: fourthColor,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(15),
                    bottomRight: Radius.circular(15),
                    topRight: Radius.circular(15),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(messages[index].body,
                        style: const TextStyle(color: thirdColor)),

                    // 👇 Ajout des boutons si message spécial plans
                    if (messages[index].plans != null &&
                        messages[index].plans!.isNotEmpty)
                      ...messages[index].plans!.map((plan) {
                        return Container(
                          margin: const EdgeInsets.only(top: 8),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryColor,
                              padding: const EdgeInsets.all(12),
                            ),
                            onPressed: () {
                              addMessage(plan.name);
                              context.read<ChatBloc>().add(
                                SendUserResponse({
                                  "plan_id": plan.id.toString(),
                                }, "sessionId", token),
                              );
                            },
                            child: Text(
                              "${plan.name} - ${plan.price} (${plan.size}, ${plan.validity})",
                              style: TextStyle(color: thirdColor),
                            ),
                          ),
                        );
                      }).toList(),
                  ],
                ),
              ),
            ],
          ),
  ],
)
;
                  },
                ),
              ),

            ],
          ),
      ),

      bottomNavigationBar: BlocConsumer<ChatBloc, ChatState>(
              listener: (context, state) {
                if (state is ChatLoaded) {
                  addMessagehis(state.chatResponse.response);
                  next=state.chatResponse.nextField!;

                  if (state.chatResponse.plans != null &&
                      state.chatResponse.plans!.isNotEmpty) {
                    List<Plan> plans = state.chatResponse.plans!
                        .map<Plan>((p) => Plan.fromJson(p))
                        .toList();
                    addPlanButtonsMessage(plans);
                  }
                } else if (state is ChatError) {
                  addMessagehis("Une erreur est survenue");
                }
              },
              builder: (context, state) {
                
                return BottomAppBar(
                  height: 80+MediaQuery.of(context).viewInsets.bottom,
                  notchMargin: 10,
                  shape: const CircularNotchedRectangle(),
                  color: thirdColor,
                  child: SizedBox(
                      height: 60, 
                      child: Form(
                        key: messageKey,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            SizedBox(
                              width: MediaQuery.of(context).size.width-100,
                              child: TextFormField(
                                controller: messageController,
                                keyboardType: TextInputType.text,
                                style:  const TextStyle(
                                  color: fourthColor,
                                ),
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: secondaryColor,
                                  border: const OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.all(Radius.circular(8))
                                  ),
                                ),
                              ),
                            ),
                            
                            GestureDetector(
                              onTap: () {
                                final input = messageController.text.trim();
                                  if (input.isNotEmpty && token != null && token.isNotEmpty) {
                                      addMessage(input); // ajoute ton propre message dans la liste
                                      messageController.clear();
                                      context.read<ChatBloc>().add(
                                        SendUserResponse({
                                          next: input,
                                        }, "sessionId", token),
                                      );
                                    } else {
                                      print("⚠️ Token manquant ou vide");
                                    }
                                
                                
                              },
                              child: Padding(
                                padding:  const EdgeInsets.only(top: 15,left: 5.0),
                                child:  Icon(
                                        Icons.mic,
                                        size: 25,
                                        color: primaryColor,
                                      ),
                              ),
                            ),
                
                            GestureDetector(
                              onTap: () {
                                  readToken();
                                  final input = messageController.text.trim();
                                  if (input.isNotEmpty && token != null && token.isNotEmpty) {
                                      addMessage(input); // ajoute ton propre message dans la liste
                                      messageController.clear();
                                      context.read<ChatBloc>().add(SendInitialMessage(input, "sessionId", token));
                                    } else {
                                      print("⚠️ Token manquant ou vide");
                                    }
                
                              },
                              child: Padding(
                                padding:  const EdgeInsets.only(top: 15,left: 5.0),
                                child:  Icon(
                                        Icons.send,
                                        size: 25,
                                        color: primaryColor,
                                      ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ),
                );
        }
      ),
    );
  }

 Widget buildPlanButtons(List<Plan> plans) {
  return Align(
    alignment: Alignment.centerLeft, // s'assure que ça ne s'étale pas en largeur infinie
    child: ConstrainedBox(
      constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: plans.map<Widget>((plan) {
            return Container(
              margin: const EdgeInsets.only(bottom: 8.0),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: fourthColor,
                  padding: const EdgeInsets.all(12),
                ),
                onPressed: () {
                  addMessage(plan.name); // Ajoute le nom du plan
                  context.read<ChatBloc>().add(
                    SendUserResponse(
                      {"plan_choice": plan.id.toString()},
                      "sessionId",
                      token,
                    ),
                  );
                },
                child: Text(
                  "${plan.name} - ${plan.price} (${plan.size}, ${plan.validity})",
                  style: TextStyle(color: primaryColor),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    ),
  );
}




}

