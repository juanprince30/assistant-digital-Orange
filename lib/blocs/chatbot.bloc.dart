import 'package:assistant/models/chatresponse.model.dart';
import 'package:assistant/models/historique.model.dart';
import 'package:assistant/repositories/chatbot.repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class ChatEvent {}

class SendInitialMessage extends ChatEvent {
  final String message;
  final String sessionId;
  final String token;

  SendInitialMessage(this.message, this.sessionId, this.token);
}

class SendUserResponse extends ChatEvent {
  final Map<String, dynamic> responseData;
  final String sessionId;
  
  final String token;

  SendUserResponse(this.responseData, this.sessionId, this.token);
}

class GetInfoResponse extends ChatEvent {
  final String token;

  GetInfoResponse(this.token);
}

abstract class ChatState {}

class ChatInitial extends ChatState {}

class ChatLoading extends ChatState {}

class ChatLoaded extends ChatState {
  final ChatResponse chatResponse;

  ChatLoaded(this.chatResponse);
}

class HistoriqueLoaded extends ChatState {
  final HistoriqueResponse historique;

  HistoriqueLoaded(this.historique);
}

class HistoriqueError extends ChatState {
  final String error;

  HistoriqueError(this.error);
}

class ChatError extends ChatState {
  final String error;

  ChatError(this.error);
}

// ✅ ChatBloc SANS paramètre, comme LoginBloc
class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final ChatRepository chatRepository = ChatRepository();

  ChatBloc() : super(ChatInitial()) {
    on<SendInitialMessage>((event, emit) async {
      emit(ChatLoading());
      try {
        final response = await chatRepository.sendInitialMessage(event.message, event.sessionId, event.token);
        emit(ChatLoaded(response));
      } catch (e) {
        emit(ChatError(e.toString()));
      }
    });

    on<SendUserResponse>((event, emit) async {
      emit(ChatLoading());
      try {
        final response = await chatRepository.sendUserResponse(event.responseData, event.sessionId, event.token);
        emit(ChatLoaded(response));
      } catch (e) {
        emit(ChatError(e.toString()));
      }
    });

    on<GetInfoResponse>((event, emit) async {
      emit(ChatLoading());
      try {
        final historique = await chatRepository.getInfoResponse(event.token);
        emit(HistoriqueLoaded(historique));
      } catch (e) {
        emit(ChatError(e.toString()));
      }
    });
  }
}
