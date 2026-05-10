import 'package:flutter/material.dart';
import 'employee_view.dart';
import 'grid_view_screen.dart';
import '../models/employee_controller.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: Colors.blue.shade600,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Welcome', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Select a section', style: TextStyle(fontSize: 16, color: Colors.grey)),
              const SizedBox(height: 32),
              Row(
                children: [
                  _buildCard(context, Icons.people, 'Employee', Colors.blue, () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const EmployeeView()));
                  }),
                  const SizedBox(width: 16),
                  _buildCard(context, Icons.grid_view, 'Grid View', Colors.orange, () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const GridViewScreen()));
                  }),
                ],
              ),
              const SizedBox(height: 32),
              const Text('Saved Employees', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              EmployeeController.savedEmployees.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32),
                        child: Text('No employees added yet', style: TextStyle(color: Colors.grey.shade600)),
                      ),
                    )
                  : GridView.count(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      children: List.generate(EmployeeController.savedEmployees.length, (index) {
                        final emp = EmployeeController.savedEmployees[index];
                        final imagePath = 'assets/images/employee_${index + 1}.png';
                        return Card(
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CircleAvatar(
                                  radius: 30,
                                  backgroundImage: AssetImage(imagePath),
                                  // onBackgroundImageError: (_, __) {},
                                  child: const Icon(Icons.person, size: 30),
                                ),
                                const SizedBox(height: 12),
                                Text(emp.fullName, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14), textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis),
                                const SizedBox(height: 4),
                                Text(emp.department, style: const TextStyle(fontSize: 12, color: Colors.grey), maxLines: 1, overflow: TextOverflow.ellipsis),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCard(BuildContext context, IconData icon, String label, Color color, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 140,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: color.withValues(alpha: 0.3), blurRadius: 8, offset: const Offset(0, 4))],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 48, color: Colors.white),
              const SizedBox(height: 12),
              Text(label, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ),
    );
  }
}