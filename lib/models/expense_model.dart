
class Expense {
  final String id;
  final double amount;
  final String category;
  final String paymentMethod;
  final String description;
  final String date;

  Expense({
    required this.id,
    required this.amount,
    required this.category,
    required this.paymentMethod,
    required this.description,
    required this.date
  });

  Map<String,dynamic> toMap(){
    return {
      "id":id,
      "amount":amount,
      "category":category,
      "payment_method":paymentMethod,
      "description":description,
      "date":date
    };
  }

  factory Expense.fromMap(Map<String,dynamic> map){
    return Expense(
      id:map["id"],
      amount:map["amount"],
      category:map["category"],
      paymentMethod:map["payment_method"],
      description:map["description"],
      date:map["date"]
    );
  }
}
