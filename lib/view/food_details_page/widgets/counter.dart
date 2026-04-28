import 'package:flutter/material.dart';
import 'package:luqma/core/const/app_color.dart';
import 'package:luqma/provider/counter_provider.dart';
import 'package:provider/provider.dart';

class CounterDetails extends StatelessWidget {
  const CounterDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final counterProvider = Provider.of<CounterProvider>(context);
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColor.loginTextColor.withValues(alpha: 0.2),
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          IconButton(
            icon: Icon(Icons.remove),
            onPressed: () {
              counterProvider.decrement();
            },
          ),
          Text(counterProvider.count.toString()),
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () {
              counterProvider.increment();
            },
          ),
        ],
      ),
    );
  }
}
