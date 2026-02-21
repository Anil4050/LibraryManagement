import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:library_management/Controllers/library_controller.dart';
import 'package:library_management/Widgts/book_form_sheet.dart';
import 'package:library_management/screens/student_form_sheet.dart';

class MainDashboard extends StatelessWidget {
  final LibraryController c = Get.put(LibraryController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Obx(
        () => FloatingActionButton.extended(
          onPressed: () {
            if (c.selectedIndex.value == 2) {
              Get.bottomSheet(StudentFormSheet(), isScrollControlled: true);
            } else {
              Get.bottomSheet(BookFormSheet(), isScrollControlled: true);
            }
          },
          label: Text(c.selectedIndex.value == 2 ? "Add Student" : "New Book"),
          icon: const Icon(Icons.add),
          backgroundColor: Colors.indigo[900],
          foregroundColor: Colors.white,
        ),
      ),
      body: Row(
        children: [
          // 1. Sidebar Navigation
          Obx(
            () => NavigationRail(
              extended: MediaQuery.of(context).size.width > 900,
              backgroundColor: Colors.grey[50],
              selectedIconTheme: IconThemeData(color: Colors.indigo[900]),
              selectedLabelTextStyle: TextStyle(
                color: Colors.indigo[900],
                fontWeight: FontWeight.bold,
              ),
              destinations: const [
                NavigationRailDestination(
                  icon: Icon(Icons.dashboard_outlined),
                  selectedIcon: Icon(Icons.dashboard),
                  label: Text('Dashboard'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.book_outlined),
                  selectedIcon: Icon(Icons.book),
                  label: Text('Catalog'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.people_outline),
                  selectedIcon: Icon(Icons.people),
                  label: Text('Students'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.history_edu),
                  selectedIcon: Icon(Icons.history),
                  label: Text('Circulation'),
                ),
              ],
              selectedIndex: c.selectedIndex.value,
              onDestinationSelected: (val) => c.selectedIndex.value = val,
            ),
          ),

          const VerticalDivider(thickness: 1, width: 1),

          // 2. Main Content Area
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Obx(() {
                switch (c.selectedIndex.value) {
                  case 0:
                    return _buildOverview();
                  case 1:
                    return _buildBookGrid();
                  case 2:
                    return _buildStudentList(); // <--- Add this line
                  case 3:
                    return _buildCirculationList();
                  default:
                    return const Center(child: Text("Feature Coming Soon"));
                }
              }),
            ),
          ),
        ],
      ),
    );
  }

  // --- UI PIECE: OVERVIEW CARDS ---
  Widget _buildOverview() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Library Overview",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _statCard("Total Books", "${c.books.length}", Colors.blue, 1),
              const SizedBox(width: 12),
              _statCard(
                "Active Loans",
                "${c.recentTransactions.where((e) => e['return_date'] == null).length}",
                Colors.orange,
                3,
              ),
              const SizedBox(width: 12),
              _statCard("Overdue", "5", Colors.red, 3),
            ],
          ),
          const SizedBox(height: 32),
          const Text(
            "Quick Actions",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _buildQuickActions(),
        ],
      ),
    );
  }

  Widget _statCard(String title, String val, Color color, int targetIndex) {
    return Expanded(
      child: InkWell(
        onTap: () => c.selectedIndex.value = targetIndex,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: color.withOpacity(0.05),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: color.withOpacity(0.1)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                targetIndex == 1 ? Icons.inventory_2 : Icons.sync_alt,
                color: color,
              ),
              const SizedBox(height: 16),
              Text(
                title,
                style: TextStyle(
                  color: Colors.grey[700],
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                val,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: [
        _actionButton(
          "Issue Book",
          Icons.outbound,
          Colors.indigo,
          () => c.selectedIndex.value = 1,
        ),
        _actionButton(
          "Register Student",
          Icons.person_add,
          Colors.teal,
          () => c.selectedIndex.value = 2,
        ),
        _actionButton("View Reports", Icons.analytics, Colors.purple, () {}),
        _actionButton("Settings", Icons.settings, Colors.blueGrey, () {}),
      ],
    );
  }

  Widget _actionButton(
    String label,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 20),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: color.withOpacity(0.2)),
        ),
        elevation: 0,
      ),
    );
  }

  // --- UI PIECE: BOOK CATALOG GRID ---
  Widget _buildBookGrid() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Book Catalog",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        Expanded(
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 280,
              mainAxisExtent: 340,
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
            ),
            itemCount: c.books.length,
            itemBuilder: (context, index) {
              final book = c.books[index];
              return Card(
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: InkWell(
                  onTap: () => Get.bottomSheet(
                    BookFormSheet(book: book),
                    isScrollControlled: true,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          color: Colors.indigo[50],
                          child: Icon(
                            Icons.import_contacts,
                            size: 48,
                            color: Colors.indigo[200],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              book['title'],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              book['author'],
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                              ),
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.indigo[900],
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                onPressed: () => _showIssueDialog(book),
                                child: const Text("Issue"),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // --- UI PIECE: CIRCULATION LIST ---
  Widget _buildCirculationList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Circulation History",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        Expanded(
          child: ListView.builder(
            itemCount: c.recentTransactions.length,
            itemBuilder: (context, index) {
              final loan = c.recentTransactions[index];
              final bool isReturned = loan['return_date'] != null;
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: isReturned
                        ? Colors.green[50]
                        : Colors.orange[50],
                    child: Icon(
                      isReturned ? Icons.check : Icons.access_time,
                      color: isReturned ? Colors.green : Colors.orange,
                      size: 20,
                    ),
                  ),
                  title: Text(
                    "Book ID: ${loan['book_id']}",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text("Student ID: ${loan['student_id']}"),
                  trailing: isReturned
                      ? const Text(
                          "Returned",
                          style: TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                      : ElevatedButton(
                          onPressed: () =>
                              c.receiveBook(loan['id'], loan['book_id']),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.indigo[900],
                            foregroundColor: Colors.white,
                          ),
                          child: const Text("Receive"),
                        ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
void _showIssueDialog(Map book) {
  // Local variable to store selected student
  String? selectedStudentId;

  Get.defaultDialog(
    title: "Issue Book",
    content: Obx(() => Column(
      children: [
        Text("Issuing: ${book['title']}"),
        const SizedBox(height: 16),
        DropdownButtonFormField<String>(
          decoration: const InputDecoration(labelText: "Select Student", border: OutlineInputBorder()),
          items: c.students.map((s) => DropdownMenuItem(
            value: s['student_id'].toString(),
            child: Text(s['full_name']),
          )).toList(),
          onChanged: (val) => selectedStudentId = val,
        ),
      ],
    )),
    textConfirm: "Confirm",
    onConfirm: () {
      if (selectedStudentId != null) {
        // c.issueBook(book['id'], selectedStudentId); // Ensure this method exists in controller
        Get.back();
      } else {
        Get.snackbar("Error", "Please select a student");
      }
    },
  );
}
  Widget _buildStudentList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Student Directory",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        Expanded(
          child: Obx(
            () => ListView.builder(
              itemCount: c.students.length,
              itemBuilder: (context, index) {
                final student = c.students[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.indigo[100],
                      child: Text(student['full_name'][0].toUpperCase()),
                    ),
                    title: Text(
                      student['full_name'],
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      "ID: ${student['student_id']} • ${student['email']}",
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.edit_outlined,
                            color: Colors.blue,
                          ),
                          onPressed: () => Get.bottomSheet(
                            StudentFormSheet(student: student),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Colors.red,
                          ),
                          onPressed: () => c.deleteStudent(student['id']),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
