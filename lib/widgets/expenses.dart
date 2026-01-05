import 'package:flutter/material.dart';
import 'package:interactive_app/models/expense.dart';
import 'package:interactive_app/widgets/chart/chart.dart';
import 'package:interactive_app/widgets/expense_list/expenses_list.dart';
import 'package:interactive_app/widgets/new_expense.dart';

class Expenses extends StatefulWidget {
  const Expenses({super.key});

  @override
  State<Expenses> createState() {
    return ExpensesState();
  }
}

class ExpensesState extends State<Expenses> {
  final List<Expense> _registeredExpenses = [
    Expense(
        amount: 19.99,
        title: 'Flutter course',
        date: DateTime.now(),
        category: Category.work),
    Expense(
        amount: 15.99,
        title: 'Cinema',
        date: DateTime.now(),
        category: Category.leisure),
  ];

  // Getter for accessing the list
  //List<Expense> get registeredExpenses => _registeredExpenses;

  // Method to add a new expense
  void addExpense(Expense expense) {
    setState(() {
      _registeredExpenses.add(expense);
    });
  }

  void removeExpense(Expense expense) {
    final expenseIndex = _registeredExpenses.indexOf(expense);
    setState(() {
      _registeredExpenses.remove(expense);
    });
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 3),
        content: const Text('Expense Deleted.'),
        action: SnackBarAction(
            label: 'Undo',
            onPressed: () {
              setState(() {
                _registeredExpenses.insert(expenseIndex, expense);
              });
            }),
      ),
    );
  }

  _openAddExpenseOverlay() {
    showModalBottomSheet(
        useSafeArea: true,
        isScrollControlled: true,
        context: context,
        builder: (ctx) => NewExpense(
              onAddExpsense: addExpense,
            ));
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    //print('heigth: ${MediaQuery.of(context).size.height}');
    Widget mainContent = const Center(
      child: Text('no expenses add content'),
    );

    if (_registeredExpenses.isNotEmpty) {
      mainContent = ExpensesList(
        expenses: _registeredExpenses,
        onRemovedExpense: removeExpense,
      );
    }
    return Scaffold(
        appBar: AppBar(
          title: Column(
            children: [
              Row(
                children: [
                  Image.asset(
                    'assets/images/metal_wolf_long.png',
                    height: 50,
                  ),
                  const Padding(padding: EdgeInsets.fromLTRB(10, 0, 10, 0)),
                  const Text('Expense Tracker.'),
                ],
              ),
              const Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(5, 5, 5, 5)),
            ],
          ),
          actions: [
            IconButton(
                color: Theme.of(context).shadowColor,
                onPressed: _openAddExpenseOverlay,
                icon: const Icon(Icons.add))
          ],
        ),
        body: width < 600
            ? Column(
                children: [
                  Chart(expenses: _registeredExpenses),
                  Expanded(
                    child: mainContent,
                  )
                ],
              )
            : Row(
                children: [
                  Expanded(child: Chart(expenses: _registeredExpenses)),
                  Expanded(
                    child: mainContent,
                  )
                ],
              ));
  }
}
