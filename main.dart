import 'dart:io';
import 'banking_system.dart';

// Read integer input
int readInt(String message) {
  while (true) {
    stdout.write(message);
    int? value = int.tryParse(stdin.readLineSync() ?? '');

    if (value != null) return value;

    print('Enter a valid number!');
  }
}

// Read decimal input
double readDouble(String message) {
  while (true) {
    stdout.write(message);
    double? value = double.tryParse(stdin.readLineSync() ?? '');

    if (value != null && value.isFinite) return value;

    print('Enter a valid amount!');
  }
}

// Read text input
String readText(String message) {
  while (true) {
    stdout.write(message);
    String value = stdin.readLineSync()?.trim() ?? '';

    if (value.isNotEmpty) return value;

    print('Text cannot be empty!');
  }
}

// Main function
void main() {
  BankingSystem bank = BankingSystem();

  while (true) {
    print('\n====== BANKING SYSTEM ======');
    print('1. Create Account');
    print('2. Deposit');
    print('3. Withdraw');
    print('4. Transfer');
    print('5. Search Account');
    print('6. Show All Accounts');
    print('7. Transaction History');
    print('8. Add Related Accounts');
    print('9. Show Related Accounts');
    print('10. Remove Account');
    print('11. Copy Experiments');
    print('0. Exit');

    int choice = readInt('\nChoose: ');

    switch (choice) {
      case 1:
        String name = readText('Customer Name: ');

        print('1. Bank Account');
        print('2. Digital Wallet');

        String type = readText('Choose type: ');

        if (type != '1' && type != '2') {
          print('Invalid type!');
          break;
        }

        double balance = readDouble('Initial Balance: ');
        bank.createAccount(name, balance, type);
        break;

      case 2:
        int id = readInt('Account ID: ');
        double amount = readDouble('Amount: ');
        bank.deposit(id, amount);
        break;

      case 3:
        int id = readInt('Account ID: ');
        double amount = readDouble('Amount: ');
        bank.withdraw(id, amount);
        break;

      case 4:
        int from = readInt('Sender ID: ');
        int to = readInt('Receiver ID: ');
        double amount = readDouble('Amount: ');
        bank.transfer(from, to, amount);
        break;

      case 5:
        int id = readInt('Account ID: ');
        bank.showAccount(id);
        break;

      case 6:
        bank.showAllAccounts();
        break;

      case 7:
        int id = readInt('Account ID: ');
        bank.showHistory(id);
        break;

      case 8:
        int id1 = readInt('First ID: ');
        int id2 = readInt('Second ID: ');
        bank.addRelatedAccounts(id1, id2);
        break;

      case 9:
        bank.showRelatedAccounts();
        break;

      case 10:
        int id = readInt('Account ID: ');
        bank.removeAccount(id);
        break;

      case 11:
        bank.copyExperiments();
        break;

      case 0:
        print('Thank you for using Banking System!');
        return;

      default:
        print('Invalid choice!');
    }
  }
}
