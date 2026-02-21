import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:library_management/Controllers/library_controller.dart';

class BookFormSheet extends StatelessWidget {
  final Map<String, dynamic>? book;
  final LibraryController c = Get.find();

  final titleController = TextEditingController();
  final authorController = TextEditingController();
  final isbnController = TextEditingController();

  BookFormSheet({super.key, this.book}) {
    if (book != null) {
      titleController.text = book!['title'];
      authorController.text = book!['author'];
      isbnController.text = book!['isbn'] ?? '';
      c.selectedCategory.value = book!['category_name'] ?? c.categories.first;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 20, 
          left: 24, right: 24, top: 24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(book == null ? "New Book Entry" : "Modify Details", 
                 style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            
            _buildLabel("Essential Information"),
            _customTextField(titleController, "Book Title", Icons.book_rounded),
            const SizedBox(height: 12),
            _customTextField(authorController, "Author Name", Icons.person_rounded),
            const SizedBox(height: 12),
            _customTextField(isbnController, "ISBN / Serial", Icons.qr_code_rounded),
            
            const SizedBox(height: 20),
            _buildLabel("Classification"),
            
            // --- DYNAMIC CATEGORY DROPDOWN ---
            Obx(() => Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(16),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: c.selectedCategory.value,
                  isExpanded: true,
                  icon: const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.indigo),
                  items: c.categories.map((String cat) {
                    return DropdownMenuItem(value: cat, child: Text(cat));
                  }).toList(),
                  onChanged: (val) => c.selectedCategory.value = val!,
                ),
              ),
            )),

            const SizedBox(height: 30),
            
            // --- ACTION BUTTON ---
            Obx(() => SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo[900],
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))
                ),
                onPressed: c.isActionLoading.value ? null : _handleSave,
                child: c.isActionLoading.value 
                  ? const CircularProgressIndicator(color: Colors.white)
                  : Text(book == null ? "Add to Library" : "Update Changes", 
                         style: const TextStyle(color: Colors.white, fontSize: 16)),
              ),
            )),
            
            if (book != null) 
              Center(
                child: TextButton(
                  onPressed: () => c.deleteBook(book!['id']),
                  child: const Text("Remove Record", style: TextStyle(color: Colors.red)),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _handleSave() {
    if (book == null) {
      c.addBook(titleController.text, authorController.text, 
                isbnController.text, c.selectedCategory.value);
    } else {
      c.updateBook(book!['id'], {
        'title': titleController.text,
        'author': authorController.text,
        'isbn': isbnController.text,
        'category_name': c.selectedCategory.value,
      });
    }
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 4),
      child: Text(text, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey[600])),
    );
  }

  Widget _customTextField(TextEditingController controller, String label, IconData icon) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.indigo),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
        filled: true,
        fillColor: Colors.grey[100],
      ),
    );
  }
}