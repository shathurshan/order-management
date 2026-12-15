import 'package:flutter/material.dart';

class FinalncialCard extends StatelessWidget {
  const FinalncialCard({super.key});

  @override
  Widget build(BuildContext context) {
    final statistics = [
      FinanceStat(
        value: '234.1k',
        title: 'Invoice value',
        icon: Icons.payments_outlined,
        color: Colors.green,
      ),
      FinanceStat(
        value: '122.3k',
        title: 'Pending Invoice',
        icon: Icons.bar_chart,
        color: Colors.blue,
      ),
      FinanceStat(
        value: '678.7k',
        title: 'Paid Invoice value',
        icon: Icons.monetization_on_outlined,
        color: Colors.orange,
      ),
      FinanceStat(
        value: '101.1k',
        title: 'Approved Invoice',
        icon: Icons.verified,
        color: Colors.green,
      ),
    ];
    return Card(
      elevation: 4,
      color: Colors.white,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.only(
          left: 16,
          right: 16,
          top: 24,
          bottom: 10,
        ),
        child: Column(
          children: [
            const Text(
              'Finance Statistics',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 35),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: statistics.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 24,
                childAspectRatio: 2.0,
              ),
              itemBuilder: (context, index) {
                return _buildStatItem(statistics[index]);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(FinanceStat stat) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: stat.color.withOpacity(0.10),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            stat.icon,
            color: stat.color,
            size: 38,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                stat.value,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 15),
              Text(
                stat.title,
                style: const TextStyle(
                  fontSize: 15,
                  color: Colors.grey,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class FinanceStat {
  final String value;
  final String title;
  final IconData icon;
  final Color color;

  FinanceStat({
    required this.value,
    required this.title,
    required this.icon,
    required this.color,
  });
}
