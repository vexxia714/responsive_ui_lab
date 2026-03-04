import 'package:flutter/material.dart';
import '../models/dashboard_data.dart';

class ResponsiveTable extends StatelessWidget {
  const ResponsiveTable({super.key});

  @override
  Widget build(BuildContext context) {
    return DataTable(
      columns: const [
        DataColumn(label: Text("Order")),
        DataColumn(label: Text("Customer")),
        DataColumn(label: Text("Amount")),
      ],
      rows: DashboardData.recentOrders.map((o) {
        return DataRow(cells: [
          DataCell(Text(o['id'].toString())),
          DataCell(Text(o['customer'].toString())),
          DataCell(Text("฿${o['amount']}")),
        ]);
      }).toList(),
    );
  }
}
