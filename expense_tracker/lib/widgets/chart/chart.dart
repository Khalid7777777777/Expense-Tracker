import 'package:expense_tracker/widgets/chart/chartbar.dart';
import 'package:flutter/material.dart';

import '../../models/expense.dart';

class Chart extends StatelessWidget {
  const Chart({super.key, required this.expenses});

  final List<Expense> expenses;

  List<ExpenseBucket> get buckets {
    return [
      ExpenseBucket.forCategory(Category.food, expenses),
      ExpenseBucket.forCategory(Category.travel, expenses),
      ExpenseBucket.forCategory(Category.leisure, expenses),
      ExpenseBucket.forCategory(Category.movies, expenses),
      ExpenseBucket.forCategory(Category.work, expenses),
    ];
  }

  double get maxTotalExpense {
    double maxTotalExpense = 0;
    for (var element in buckets) {
      if (element.totalExpenses > maxTotalExpense) {
        maxTotalExpense = element.totalExpenses;
      }
    }
    return maxTotalExpense;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      width: double.infinity,
      height: 175,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          gradient: LinearGradient(colors: [
            Theme.of(context).colorScheme.primary.withAlpha(0.3 as int),
            Theme.of(context).colorScheme.primary.withAlpha(0.0 as int),
          ], begin: Alignment.bottomCenter, end: Alignment.topCenter)),
      child: Column(
        children: [
          Expanded(
              child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (final ele in buckets)
                ChartBar(
                  fill: ele.totalExpenses,
                )
            ],
          )),
          SizedBox(height: 12),
          Row(
            children: buckets
                .map((e) => Expanded(
                        child: Padding(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 4),
                      child: Icon(Icons.abc),
                    )))
                .toList(),
          )
        ],
      ),
    );
  }
}
