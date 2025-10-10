import 'package:expense_tracker/models/expense.dart';
import 'package:expense_tracker/widgets/chart/chart.dart';
import 'package:expense_tracker/widgets/expenses_list/expenses_list.dart';
import 'package:expense_tracker/widgets/new_expense.dart';
import 'package:flutter/material.dart';

class Expenses extends StatefulWidget {
  const Expenses({super.key});

  @override
  State<Expenses> createState() => _ExpensesState();
}

class _ExpensesState extends State<Expenses> {
  final List<Expense> _expenses = [
    Expense(
        title: "Flutter Course",
        category: Category.work,
        amount: 29.9,
        date: DateTime.now()),
    Expense(
        title: "Cheese  Fries with Crispy",
        category: Category.food,
        amount: 5,
        date: DateTime.now()),
    Expense(
        title: "Playing Command and Coquer Generals ",
        category: Category.leisure,
        amount: 0,
        date: DateTime.now()),
    Expense(
        title: "Italy",
        category: Category.travel,
        amount: 300,
        date: DateTime.now()),
    Expense(
        title: "Fast and Furios ",
        category: Category.movies,
        amount: 0,
        date: DateTime.now()),
  ];

  void _addExpense(Expense expense) {
    setState(() {
      _expenses.add(expense);
    });
  }

  void _removeExpense(Expense expense) {
    setState(() {
      _expenses.remove(expense);
    });
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    Widget mainContent = const Center(
      child: Text("No expenses found. Start adding some!"),
    );
    if (_expenses.isNotEmpty) {
      mainContent =
          ExpensesList(onremoveExpense: _removeExpense, expenses: _expenses);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Expenses "),
        actions: [
          IconButton(
              onPressed: () {
                showModalBottomSheet(
                    isScrollControlled: true,
                    useSafeArea: true,
                    context: context,
                    builder: (ctx) => NewExpense(onAddExpense: _addExpense));
              },
              icon: const Icon(Icons.add))
        ],
      ),
      body: Center(
        child: width < 600
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Chart(
                      expenses: _expenses,
                    ),
                  ),
                  Expanded(child: mainContent)
                ],
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Chart(
                      expenses: _expenses,
                    ),
                  ),
                  Expanded(child: mainContent)
                ],
              ),
      ),
    );
  }
}
