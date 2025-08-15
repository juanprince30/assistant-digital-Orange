class Transaction {
  final String type;
  final String date;
  final int montant;
  final String statut;
  final String? destinataire;
  final int? unites;

  Transaction({
    required this.type,
    required this.date,
    required this.montant,
    required this.statut,
    this.destinataire,
    this.unites,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      type: json['type'],
      date: json['date'],
      montant: json['montant'],
      statut: json['statut'],
      destinataire: json['destinataire'],
      unites: json['unites'],
    );
  }
}

class HistoriqueResponse {
  final String status;
  final int count;
  final List<Transaction> transactions;

  HistoriqueResponse({
    required this.status,
    required this.count,
    required this.transactions,
  });

  factory HistoriqueResponse.fromJson(Map<String, dynamic> json) {
    return HistoriqueResponse(
      status: json['status'],
      count: json['count'],
      transactions: List<Transaction>.from(
        json['transactions'].map((t) => Transaction.fromJson(t)),
      ),
    );
  }
}
