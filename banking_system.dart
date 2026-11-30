import 'models.dart';

// Main banking system "accounts and operations"
class BankingSystem implements Transferable {

  // Auto-incrementing ID for new accounts
  int nextId = 1;

  // Stores all accounts (BankAccount & Wallet) by ID
  Map<int, AccountHolder> accounts = {};

  // Stores transaction history list for each account ID
  Map<int, List<Transaction>> history = {};

  // Stores transaction amounts per account (indexed by id - 1)
  List<List<double>> transactionAmounts = [];

  // Stores total amount per transaction type for each account ID
  Map<int, Map<String, double>> accountTransactions = {};

  // Stores groups of account IDs
  Set<Set<int>> relatedAccounts = {};

  // Create a new bank account or digital wallet
  void createAccount(String name, double balance, String type) {
    if (balance < 0) {
      print('Invalid balance!');
      return;
    }

    AccountHolder account;

    if (type == '1') {
      account = BankAccount(nextId, name, balance);
    } else {
      account = Wallet(nextId, name, balance);
    }

    accounts[nextId] = account;
    history[nextId] = [];
    transactionAmounts.add([balance]);
    accountTransactions[nextId] = {};

    print('Account created successfully!');
    print('Your ID is: $nextId');

    nextId++;
  }

  // Search account by ID
  AccountHolder? searchAccount(int id) {
    return accounts[id];
  }

  // Deposit money into account (with 1% reward for >= 1000)
  void deposit(int id, double amount) {
    AccountHolder? account = searchAccount(id);

    if (account == null || amount <= 0) {
      print('Invalid account or amount!');
      return;
    }

    account.balance += amount;
    transactionAmounts[id - 1].add(amount);

    history[id]!.add(Transaction('Deposit', amount, 'Money deposited'));

    accountTransactions[id]!['Deposit'] =
        (accountTransactions[id]!['Deposit'] ?? 0) + amount;

    // 1% reward for deposits of 1000 or more
    if (amount >= 1000) {
      double reward = amount * 0.01;
      account.balance += reward;

      history[id]!.add(Transaction('Reward', reward, 'Deposit reward'));

      print('Reward: \$${reward.toStringAsFixed(2)}');
    }

    print('Deposit successful!');
    print('Balance: \$${account.balance.toStringAsFixed(2)}');
  }

  // Withdraw money from account
  void withdraw(int id, double amount) {
    AccountHolder? account = searchAccount(id);

    if (account == null || amount <= 0) {
      print('Invalid account or amount!');
      return;
    }

    if (account.balance < amount) {
      print('Insufficient balance!');
      return;
    }

    account.balance -= amount;
    transactionAmounts[id - 1].add(-amount);

    history[id]!.add(Transaction('Withdraw', amount, 'Money withdrawn'));

    accountTransactions[id]!['Withdraw'] =
        (accountTransactions[id]!['Withdraw'] ?? 0) + amount;

    print('Withdrawal successful!');
    print('Balance: \$${account.balance.toStringAsFixed(2)}');
  }

  // Transfer money between accounts (with 1% fee on sender)
  @override
  void transfer(int fromId, int toId, double amount) {
    AccountHolder? sender = searchAccount(fromId);
    AccountHolder? receiver = searchAccount(toId);

    if (sender == null || receiver == null || fromId == toId || amount <= 0) {
      print('Invalid transfer!');
      return;
    }

    double fee = amount * 0.01;
    double total = amount + fee;

    if (sender.balance < total) {
      print('Insufficient balance!');
      return;
    }

    sender.balance -= total;
    receiver.balance += amount;

    transactionAmounts[fromId - 1].add(-total);
    transactionAmounts[toId - 1].add(amount);

    history[fromId]!.add(
      Transaction('Transfer Sent', amount, 'To account $toId'),
    );

    history[toId]!.add(
      Transaction('Transfer Received', amount, 'From account $fromId'),
    );

    history[fromId]!.add(Transaction('Fee', fee, 'Transfer fee'));

    accountTransactions[fromId]!['Transfer'] =
        (accountTransactions[fromId]!['Transfer'] ?? 0) + amount;

    accountTransactions[toId]!['Received'] =
        (accountTransactions[toId]!['Received'] ?? 0) + amount;

    print('Transfer successful!');
    print('Fee: \$${fee.toStringAsFixed(2)}');
  }

  // Display a single account's details
  void showAccount(int id) {
    AccountHolder? account = searchAccount(id);

    if (account == null) {
      print('Account not found!');
      return;
    }

    account.displayInfo();
  }

  // Display all registered accounts
  void showAllAccounts() {
    if (accounts.isEmpty) {
      print('No accounts found!');
      return;
    }

    for (var account in accounts.values) {
      account.displayInfo();
    }
  }

  // Display transaction history for an account
  void showHistory(int id) {
    if (!accounts.containsKey(id)) {
      print('Account not found!');
      return;
    }

    if (history[id]!.isEmpty) {
      print('No transactions found!');
      return;
    }

    for (var transaction in history[id]!) {
      transaction.display();
    }
  }

  // Link two accounts together as a related group
  void addRelatedAccounts(int id1, int id2) {
    if (!accounts.containsKey(id1) ||
        !accounts.containsKey(id2) ||
        id1 == id2) {
      print('Invalid IDs!');
      return;
    }

    relatedAccounts.add({id1, id2});
    print('Group added successfully!');
  }

  // Display all related account groups
  void showRelatedAccounts() {
    if (relatedAccounts.isEmpty) {
      print('No groups found!');
      return;
    }

    for (var group in relatedAccounts) {
      print(group);
    }
  }

  // Remove an account (only if balance is zero)
  void removeAccount(int id) {
    AccountHolder? account = searchAccount(id);

    if (account == null) {
      print('Account not found!');
      return;
    }

    if (account.balance != 0) {
      print('Account balance must be zero!');
      return;
    }

    accounts.remove(id);
    history.remove(id);
    accountTransactions.remove(id);

    relatedAccounts.removeWhere((group) {
      group.remove(id);
      return group.isEmpty;
    });

    print('Account removed successfully!');
  }



  // shallow vs deep copy on nested collections
  void copyExperiments() {
    print('\n===== LIST OF LISTS =====');

    List<List<double>> originalList = [
      [100, 200],
      [300, 400],
    ];

    var shallowList = List<List<double>>.of(originalList);

    var deepList = originalList.map((list) => List<double>.of(list)).toList();

    shallowList[0].add(500);
    deepList[0].add(600);

    print('Original: $originalList');
    print('Shallow: $shallowList');
    print('Deep: $deepList');

    print('\n===== MAP OF MAPS =====');

    Map<int, Map<String, double>> originalMap = {
      1: {'Deposit': 500},
      2: {'Withdraw': 200},
    };

    var shallowMap = Map<int, Map<String, double>>.from(originalMap);

    var deepMap = {
      for (var entry in originalMap.entries)
        entry.key: Map<String, double>.from(entry.value),
    };

    shallowMap[1]!['Deposit'] = 900;
    deepMap[1]!['Deposit'] = 700;

    print('Original: $originalMap');
    print('Shallow: $shallowMap');
    print('Deep: $deepMap');

    print('\n===== SET OF SETS =====');

    Set<Set<int>> originalSet = {
      {1, 2},
      {3, 4},
    };

    var shallowSet = Set<Set<int>>.from(originalSet);

    var deepSet = {for (var group in originalSet) Set<int>.from(group)};

    shallowSet.first.add(5);
    deepSet.first.add(6);

    print('Original: $originalSet');
    print('Shallow: $shallowSet');
    print('Deep: $deepSet');

    print('\nShallow Copy shares inner data.');
    print('Deep Copy has separate inner data.');
  }
}
