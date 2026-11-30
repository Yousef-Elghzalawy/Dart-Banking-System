// Abstract parent class for all account types
abstract class AccountHolder {
  int id;
  String name;
  double balance;

  // Constructor
  AccountHolder(this.id, this.name, this.balance);

  // Display account information
  void displayInfo();

  // Return account type label
  String get accountType;
}

// Bank account child class
class BankAccount extends AccountHolder {
  // Constructor
  BankAccount(int id, String name, double balance) : super(id, name, balance);

  @override
  String get accountType => 'Bank Account';

  // Display bank account details
  @override
  void displayInfo() {
    print('\nType: $accountType');
    print('ID: $id');
    print('Name: $name');
    print('Balance: \$${balance.toStringAsFixed(2)}');
  }
}

// Digital wallet child class
class Wallet extends AccountHolder {
  // Constructor
  Wallet(int id, String name, double balance) : super(id, name, balance);

  @override
  String get accountType => 'Digital Wallet';

  // Display digital wallet details
  @override
  void displayInfo() {
    print('\nType: $accountType');
    print('ID: $id');
    print('Name: $name');
    print('Balance: \$${balance.toStringAsFixed(2)}');
  }
}

// money transfer Class
abstract class Transferable {
  // Transfer money between two accounts
  void transfer(int fromId, int toId, double amount);
}

// Represents a single financial transaction
class Transaction {
  String type;
  double amount;
  String details;
  DateTime date;

  // Constructor (sets current timestamp automatically)
  Transaction(this.type, this.amount, this.details) : date = DateTime.now();

  // Display transaction details
  void display() {
    print('$type: \$${amount.toStringAsFixed(2)}');
    print(details);
    print(date);
    print('--------------------');
  }
}
