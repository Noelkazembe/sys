import 'package:flutter/material.dart';
import 'package:student_manager/util/title_text.dart';
import 'package:student_manager/util/action_button.dart';

class FeesPage extends StatefulWidget {
  const FeesPage({super.key});

  @override
  State<FeesPage> createState() => _FeesPageState();
}

class _FeesPageState extends State<FeesPage> {

  String _selectedFilter = 'All';

  // Core Matrix Local Dataset
  final List<Map<String, dynamic>> _invoices = [
    {'id': 'INV-2026-001', 'student': 'Alex Morgan', 'class': 'Class 10-A', 'amount': 1200.00, 'status': 'Paid', 'date': '2026-07-15'},
    {'id': 'INV-2026-002', 'student': 'David Miller', 'class': 'Class 12-B', 'amount': 1500.00, 'status': 'Pending', 'date': '2026-07-18'},
    {'id': 'INV-2026-003', 'student': 'Sophia Chen', 'class': 'Class 09-C', 'amount': 1200.00, 'status': 'Overdue', 'date': '2026-06-01'},
    {'id': 'INV-2026-004', 'student': 'Emma Watson', 'class': 'Class 11-A', 'amount': 1350.00, 'status': 'Paid', 'date': '2026-07-20'},
    {'id': 'INV-2026-005', 'student': 'Ryan Reynolds', 'class': 'Class 10-B', 'amount': 1200.00, 'status': 'Pending', 'date': '2026-07-21'},
  ];


  @override
  Widget build(BuildContext context) {
    final filteredInvoices = _selectedFilter == 'All'
        ? _invoices
        : _invoices.where((inv) => inv['status'] == _selectedFilter).toList();

    return Container(
      padding: .all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F6FA),
        borderRadius: .circular(15)
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TitleText(title: "Fees overview"),
                  const Text('Track school revenue pipeline, outstanding bills, and process student invoices.'),
                ],
              ),
              
              ActionButton(label: 'Export Financial Report', myIcon: Icons.picture_as_pdf,)
            ],
          ),
          const SizedBox(height: 24),
          Card(
            elevation: 0,
            color: Colors.blue.shade50.withValues(alpha: 0.5),
            shape: RoundedRectangleBorder(side: BorderSide(color: Colors.blue.shade100)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text('Semester Collection Target Balance', style: TextStyle(fontWeight: FontWeight.bold)),
                      Text('82% (MWK78,450 / MWK95,000)', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(
                    value: 0.82,
                    minHeight: 10,
                    borderRadius: BorderRadius.circular(8),
                    backgroundColor: Colors.grey.shade300,
                    valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF1E3A8A)),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          // Custom Layout Category Chip Row
          Row(
            children: ['All', 'Paid', 'Pending', 'Overdue'].map((status) {
              final isSelected = _selectedFilter == status;
              return Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: ChoiceChip(
                  label: Text(status),
                  selected: isSelected,
                  onSelected: (val) {
                    if (val) setState(() => _selectedFilter = status);
                  },
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          // Administrative Ledger Layout Table
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: .circular(15),
                color: Colors.white.withValues(alpha: 0.7),
                border:  .all(color: Colors.blue.shade200, width: 0.5, )
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: SizedBox(
                  width: double.infinity,
                  child: DataTable(
                    horizontalMargin: 24,
                    columns: const [
                      DataColumn(label: Text('Invoice ID', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Student Name', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Billing Amount', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Payment Status', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Issue Date', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Actions', style: TextStyle(fontWeight: FontWeight.bold))),
                    ],
                    rows: filteredInvoices.map((invoice) {
                      return DataRow(
                        cells: [
                          DataCell(Text(invoice['id'], style: const TextStyle(fontWeight: FontWeight.bold))),
                          DataCell(Text(invoice['student'])),
                          DataCell(Text('\$${invoice['amount'].toStringAsFixed(2)}')),
                          DataCell(_buildStatusBadge(invoice['status'])),
                          DataCell(Text(invoice['date'])),
                          DataCell(
                            IconButton(
                              icon: const Icon(Icons.receipt_outlined, color: Colors.blue),
                              onPressed: () {},
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildStatusBadge(String status) {
    Color bg = Colors.grey.shade100;
    Color text = Colors.grey.shade800;
    if (status == 'Paid') {
      bg = Colors.green.shade50;
      text = Colors.green.shade700;
    } else if (status == 'Pending') {
      bg = Colors.orange.shade50;
      text = Colors.orange.shade700;
    } else if (status == 'Overdue'|| status == "Not paid") {
      bg = Colors.red.shade50;
      text = Colors.red.shade700;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
      child: Text(
        status,
        style: TextStyle(color: text, fontSize: 12, fontWeight: FontWeight.bold),
      ),
    );
  }


}

