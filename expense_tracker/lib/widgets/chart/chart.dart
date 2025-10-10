import 'dart:developer';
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
    final bool isDarkMode =
        MediaQuery.of(context).platformBrightness == Brightness.dark;
    return LayoutBuilder(
      builder: (ctx, constraint) {
        log(constraint.minHeight.toString());
        log(constraint.maxHeight.toString());
        log(constraint.minWidth.toString());
        log(constraint.maxWidth.toString());
        return Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          width: double.infinity,
          height: constraint.maxHeight ,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              gradient: LinearGradient(colors: [
                Theme.of(context).colorScheme.primary.withValues(alpha: 0.7),
                Theme.of(context).colorScheme.onPrimary.withValues(alpha: 0.3),
              ], begin: Alignment.bottomCenter, end: Alignment.topCenter)),
          child: Column(
            children: [
              Expanded(
                  child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (final ele in buckets)
                    ChartBar(
                      fill: ele.totalExpenses == 0
                          ? 0
                          : ele.totalExpenses / maxTotalExpense,
                    )
                ],
              )),
              SizedBox(height: 12),
              Row(
                children: buckets
                    .map((e) => Expanded(
                            child: Padding(
                          padding: EdgeInsetsGeometry.symmetric(horizontal: 4),
                          child: Icon(
                            categoryIcons[e.category],
                            color: isDarkMode
                                ? Theme.of(context).colorScheme.onPrimary
                                : Theme.of(context)
                                    .colorScheme
                                    .onPrimary
                                    .withValues(alpha: 0.7),
                          ),
                        )))
                    .toList(),
              )
            ],
          ),
        );
      },
    );
  }
}
