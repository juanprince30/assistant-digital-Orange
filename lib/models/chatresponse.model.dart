class ChatResponse {
  final String response;
  final bool complete;
  final String? nextField;
  final List<dynamic>? plans;
  final Map<String, dynamic>? selectedPlan;
  final bool? error;

  ChatResponse({
    required this.response,
    required this.complete,
    this.nextField,
    this.plans,
    this.selectedPlan,
    this.error,
  });

  factory ChatResponse.fromJson(Map<String, dynamic> json) {
    return ChatResponse(
      response: json['response'] is String ? json['response'] : json['response']['message'] ?? 'Réponse inconnue',
      complete: json['complete'] ?? false,
      nextField: json['next_field'],
      plans: json['plans'],
      selectedPlan: json['selected_plan'],
      error: json['error'] ?? false,
    );
  }
}
