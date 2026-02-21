import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:library_management/Controllers/library_controller.dart';
import 'package:library_management/Widgts/book_form_sheet.dart';
import 'package:library_management/screens/login_screen.dart';
import 'package:library_management/screens/main_dashboard.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   // Replace these with your actual Supabase URL and Anon Key
//   await Supabase.initialize(
//     url: 'https://exlbatmjuxheemmmtety.supabase.co', // project URL
//     anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImV4bGJhdG1qdXhoZWVtbW10ZXR5Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzE1NzQyNTEsImV4cCI6MjA4NzE1MDI1MX0.seBvL5me-favm14aYA9sE9kgCe_CrCefhbeO7wF0bEc',
//   );

//   runApp(const LibraryApp());
// }

// class LibraryApp extends StatelessWidget {
//   const LibraryApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Library Pro',
//       theme: ThemeData(primarySwatch: Colors.indigo, useMaterial3: true),
//       home: const AuthGate(),
//     );
//   }
// }

// // --- AUTHENTICATION GATE ---
// class AuthGate extends StatelessWidget {
//   const AuthGate({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final session = Supabase.instance.client.auth.currentSession;
//     return session == null ? const LoginScreen() : const LibraryDashboard();
//   }
// }

// // --- LOGIN SCREEN ---
// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();

//   Future<void> _handleAuth(bool isSignUp) async {
//     try {
//       if (isSignUp) {
//         await Supabase.instance.client.auth.signUp(
//           email: _emailController.text,
//           password: _passwordController.text,
//         );
//       } else {
//         await Supabase.instance.client.auth.signInWithPassword(
//           email: _emailController.text,
//           password: _passwordController.text,
//         );
//       }
//       if (mounted) Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LibraryDashboard()));
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Library Login")),
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           children: [
//             TextField(controller: _emailController, decoration: const InputDecoration(labelText: 'Email')),
//             TextField(controller: _passwordController, decoration: const InputDecoration(labelText: 'Password'), obscureText: true),
//             const SizedBox(height: 20),
//             Row(
//               children: [
//                 ElevatedButton(onPressed: () => _handleAuth(false), child: const Text("Login")),
//                 const SizedBox(width: 10),
//                 TextButton(onPressed: () => _handleAuth(true), child: const Text("Sign Up")),
//               ],
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }

// // --- MAIN DASHBOARD ---
// class LibraryDashboard extends StatefulWidget {
//   const LibraryDashboard({super.key});

//   @override
//   State<LibraryDashboard> createState() => _LibraryDashboardState();
// }

// class _LibraryDashboardState extends State<LibraryDashboard> {
//   final _supabase = Supabase.instance.client;

//   // READ: Get list of books
//   Stream<List<Map<String, dynamic>>> _getBooks() {
//     return _supabase.from('books').stream(primaryKey: ['id']);
//   }

//   // CREATE: Add a book
//   Future<void> _addBook() async {
//     await _supabase.from('books').insert({'title': 'New Book', 'author': 'Author Name'});
//   }

//   // UPDATE: Assign a book
//   Future<void> _assignBook(int id) async {
//     final user = _supabase.auth.currentUser;
//     await _supabase.from('books').update({'is_available': false}).eq('id', id);
//     await _supabase.from('assignments').insert({'book_id': id, 'user_email': user?.email});
//   }

//   // DELETE: Remove a book
//   Future<void> _deleteBook(int id) async {
//     await _supabase.from('books').delete().eq('id', id);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Library System"),
//         actions: [IconButton(onPressed: () => _supabase.auth.signOut(), icon: const Icon(Icons.logout))],
//       ),
//       body: StreamBuilder<List<Map<String, dynamic>>>(
//         stream: _getBooks(),
//         builder: (context, snapshot) {
//           if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
//           final books = snapshot.data!;
//           return ListView.builder(
//             itemCount: books.length,
//             itemBuilder: (context, index) {
//               final book = books[index];
//               return ListTile(
//                 title: Text(book['title']),
//                 subtitle: Text("By: ${book['author']}"),
//                 trailing: Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     if (book['is_available'])
//                       IconButton(icon: const Icon(Icons.assignment_ind, color: Colors.green), onPressed: () => _assignBook(book['id'])),
//                     IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () => _deleteBook(book['id'])),
//                   ],
//                 ),
//               );
//             },
//           );
//         },
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _addBook,
//         child: const Icon(Icons.add),
//       ),
//     );
//   }
// }

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'AA', // project URL
    anonKey:
        'asdfg',

    realtimeClientOptions: const RealtimeClientOptions(eventsPerSecond: 10),
  );
  Get.put(LibraryController()); // Initialize Controller
  runApp(const GetLibraryApp());
}

class GetLibraryApp extends StatelessWidget {
  const GetLibraryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Library Pro',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      initialRoute: Supabase.instance.client.auth.currentSession == null
          ? '/login'
          : '/home',
      getPages: [
        GetPage(name: '/login', page: () => const LoginScreen()),
        GetPage(name: '/home', page: () => MainDashboard()),
      ],
    );
  }
}

//  class ResponsiveDashboard extends StatelessWidget {
//   const ResponsiveDashboard({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final LibraryController c = Get.find();

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Library Master"),
//         actions: [IconButton(onPressed: c.signOut, icon: const Icon(Icons.logout))],
//       ),
//       body: Obx(() {
//         if (c.isLoading.value) return const Center(child: CircularProgressIndicator());
        
//         // Responsive Layout Calculation
//         double width = MediaQuery.of(context).size.width;
//         int crossAxisCount = width > 900 ? 4 : (width > 600 ? 2 : 1);

//         return GridView.builder(
//           padding: const EdgeInsets.all(16),
//           gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//             crossAxisCount: crossAxisCount,
//             crossAxisSpacing: 16,
//             mainAxisSpacing: 16,
//             childAspectRatio: 1.2,
//           ),
//           itemCount: c.books.length,
//           itemBuilder: (context, index) => BookCard(book: c.books[index]),
//         );
//       }),
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: () => _showAddDialog(context),
//         label: const Text("Add Book"),
//         icon: const Icon(Icons.add),
//       ),
//     );
//   }

//   void _showAddDialog(BuildContext context) {
//     final titleC = TextEditingController();
//     final authC = TextEditingController();
//     Get.defaultDialog(
//       title: "Add New Book",
//       content: Column(
//         children: [
//           TextField(controller: titleC, decoration: const InputDecoration(labelText: "Book Title")),
//           TextField(controller: authC, decoration: const InputDecoration(labelText: "Author")),
//         ],
//       ),
//       onConfirm: () {
//         Get.find<LibraryController>().addBook(titleC.text, authC.text);
//         Get.back();
//       }
//     );
//   }
// }