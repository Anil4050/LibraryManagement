import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class LibraryController extends GetxController {
  final supabase = Supabase.instance.client;

  var books = <Map<String, dynamic>>[].obs;
  var students = <Map<String, dynamic>>[].obs;
  var recentTransactions = <Map<String, dynamic>>[].obs;

  var isLoading = true.obs; // For initial data fetch
  var isActionLoading = false.obs; // For Add/Update/Delete buttons
  var selectedIndex = 0.obs;
  var selectedCategory = "".obs;
  var categories = <String>[].obs;
  @override
  void onInit() {
    super.onInit();
    initFlow();
  }

  Future<void> initFlow() async {
    try {
      isLoading.value = true;
      await fetchCategories();
      // Adding a slight delay helps with JS/Web socket initialization
      await Future.delayed(const Duration(milliseconds: 500));
      listenToData();
      listenToStudents();
    } catch (e) {
      print("Init Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void listenToStudents() {
    supabase.from('students').stream(primaryKey: ['id']).listen((data) {
      students.value = data;
    });
  }

  Future<void> addStudent(String name, String sId, String email) async {
    await supabase.from('students').insert({
      'full_name': name,
      'student_id': sId,
      'email': email,
    });
    Get.back();
  }

  Future<void> updateStudent(int id, Map<String, dynamic> data) async {
    await supabase.from('students').update(data).eq('id', id);
    Get.back();
  }

  Future<void> deleteStudent(int id) async {
    await supabase.from('students').delete().eq('id', id);
  }

  // 1. Fetch Categories from Supabase
  Future<void> fetchCategories() async {
    try {
      final response = await supabase
          .from('categories')
          .select('name')
          .order('name');
      categories.value = List<String>.from(response.map((e) => e['name']));

      if (categories.isNotEmpty && selectedCategory.value.isEmpty) {
        selectedCategory.value = categories.first;
      }
    } catch (e) {
      print("Error fetching categories: $e");
    }
  }
  // LibraryController.dart

  // RECEIVE (RETURN) BOOK FLOW
  Future<void> receiveBook(int loanId, int bookId) async {
    try {
      isActionLoading.value = true;

      // 1. Mark the loan as returned by setting the return_date
      await supabase
          .from('loans')
          .update({'return_date': DateTime.now().toIso8601String()})
          .eq('id', loanId);

      // 2. Make the book available for others again
      await supabase
          .from('books')
          .update({'is_available': true})
          .eq('id', bookId);

      Get.snackbar(
        "Book Received",
        "Inventory has been updated successfully",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.withOpacity(0.1),
        icon: const Icon(Icons.check_circle, color: Colors.green),
      );
    } catch (e) {
      Get.snackbar("Error", "Failed to return book: $e");
    } finally {
      isActionLoading.value = false;
    }
  }

  void listenToData() {
    // Real-time stream for books
    supabase.from('books').stream(primaryKey: ['id']).listen((data) {
      books.value = data;
      isLoading.value = false;
    });

    // Real-time stream for loans
    supabase.from('loans').stream(primaryKey: ['id']).listen((data) {
      recentTransactions.value = data;
    });
  }

  // --- CREATE ---
  Future<void> addBook(
    String title,
    String author,
    String isbn,
    String category,
  ) async {
    try {
      isActionLoading.value = true;
      await supabase.from('books').insert({
        'title': title,
        'author': author,
        'isbn': isbn,
        'category': category,
        'is_available': true,
      });
      Get.back();
      Get.snackbar(
        "Success",
        "$title added to catalog",
        backgroundColor: Colors.green.withOpacity(0.1),
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isActionLoading.value = false;
    }
  }

  // --- UPDATE ---
  Future<void> updateBook(int id, Map<String, dynamic> updates) async {
    try {
      isActionLoading.value = true;
      await supabase.from('books').update(updates).eq('id', id);
      Get.back();
      Get.snackbar("Updated", "Book details saved successfully");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isActionLoading.value = false;
    }
  }

  // --- DELETE (Internal implementation of removeBook) ---
  Future<void> deleteBook(int id) async {
    Get.defaultDialog(
      title: "Remove Book?",
      middleText: "Are you sure you want to delete this book permanently?",
      textConfirm: "Delete",
      confirmTextColor: Colors.white,
      buttonColor: Colors.redAccent,
      onConfirm: () async {
        try {
          await supabase.from('books').delete().eq('id', id);
          Get.back(); // Close Dialog
          if (Get.isBottomSheetOpen!) Get.back(); // Close Form
          Get.snackbar("Deleted", "Record removed");
        } catch (e) {
          Get.snackbar("Error", "Cannot delete book with active loans.");
        }
      },
    );
  }

  // --- CIRCULATION LOGIC ---
  Future<void> issueBook(int bookId, int studentId) async {
    try {
      isActionLoading.value = true;
      await supabase.from('loans').insert({
        'book_id': bookId,
        'student_id': studentId,
        'due_date': DateTime.now()
            .add(const Duration(days: 14))
            .toIso8601String(),
      });
      await supabase
          .from('books')
          .update({'is_available': false})
          .eq('id', bookId);
      Get.snackbar("Success", "Book Issued");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isActionLoading.value = false;
    }
  }
}
