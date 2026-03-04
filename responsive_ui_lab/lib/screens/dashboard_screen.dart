import 'package:flutter/material.dart';
import '../services/responsive_service.dart';
import '../widgets/dashboard_card.dart';
import '../widgets/stats_chart.dart';
import '../widgets/responsive_table.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pad = ResponsiveService.padding(context);

    return Padding(
      padding: EdgeInsets.all(pad),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Dashboard",
                style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 20),

            GridView.count(
              crossAxisCount: ResponsiveService.gridCount(context),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: const [
                DashboardCard(
                    icon: Icons.attach_money,
                    title: "Revenue",
                    value: "฿12M",
                    color: Colors.green),
                DashboardCard(
                    icon: Icons.shopping_cart,
                    title: "Orders",
                    value: "245",
                    color: Colors.orange),
              ],
            ),

            const SizedBox(height: 30),
            const SizedBox(height: 250, child: StatsChart()),
            const SizedBox(height: 30),
            const ResponsiveTable(),
          ],
        ),
      ),
    );
  }
}