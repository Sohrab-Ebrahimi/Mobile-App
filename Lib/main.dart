import 'package:flutter/material.dart';
import 'pages/dashboard_page.dart';
import 'pages/heart_page.dart';
import 'pages/details_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Health App',

      // Named Routes (Bonus)
      routes: {
        '/': (context) => DashboardPage(),
        '/heart': (context) => HeartPage(),
      },

      // Advanced Routing
      onGenerateRoute: (settings) {
        if (settings.name == '/details') {
          final heartRate = settings.arguments as int;
          return MaterialPageRoute(
            builder: (context) => DetailsPage(heartRate: heartRate),
          );
        }
        return null;
      },
    );
  }
}



















// Simple Cupertino Todo App (iOS style)
// Features:
// - Add tasks
// - Delete tasks
// - Clear all tasks
// - Show dialogs for errors and deletions
//
// This is a basic stateful Flutter example using Cupertino widgets.

// import 'package:flutter/cupertino.dart';

// void main() {
//   runApp(const MyApp());
// }

// // Root of the application
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const CupertinoApp(
//       debugShowCheckedModeBanner: false,
//       home: TodoApp(),
//     );
//   }
// }

// // Main Todo screen (Stateful because data changes)
// class TodoApp extends StatefulWidget {
//   const TodoApp({super.key});

//   @override
//   State<TodoApp> createState() => _TodoAppState();
// }

// class _TodoAppState extends State<TodoApp> {
//   // Controller for text input field
//   final TextEditingController controller = TextEditingController();

//   // List that stores all todo items
//   final List<String> todos = [];

//   // ➕ Add Todo function
//   void addTodo() {
//     String text = controller.text.trim();

//     // Show error if input is empty
//     if (text.isEmpty) {
//       showCupertinoDialog(
//         context: context,
//         builder: (context) => const CupertinoAlertDialog(
//           title: Text("Error"),
//           content: Text("Please enter a task"),
//         ),
//       );
//       return;
//     }

//     // Add item to list and refresh UI
//     setState(() {
//       todos.add(text);
//       controller.clear();
//     });
//   }

//   // ❌ Delete Todo function
//   void deleteTodo(int index) {
//     setState(() {
//       todos.removeAt(index);
//     });

//     // Show temporary "Task deleted" message
//     showCupertinoDialog(
//       context: context,
//       builder: (context) {
//         Future.delayed(const Duration(seconds: 1), () {
//           if (Navigator.canPop(context)) {
//             Navigator.pop(context);
//           }
//         });

//         return const CupertinoAlertDialog(content: Text("Task deleted"));
//       },
//     );
//   }

//   // 🧹 Clear all todos
//   void clearAll() {
//     setState(() {
//       todos.clear();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return CupertinoPageScaffold(
//       // Top navigation bar
//       navigationBar: CupertinoNavigationBar(
//         middle: const Text("Todo App"),
//         trailing: GestureDetector(
//           onTap: clearAll,
//           child: const Text(
//             "Clear",
//             style: TextStyle(color: CupertinoColors.systemRed),
//           ),
//         ),
//       ),

//       // Main UI
//       child: SafeArea(
//         child: Column(
//           children: [
//             const SizedBox(height: 15),

//             // Input field
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 15),
//               child: CupertinoTextField(
//                 controller: controller,
//                 placeholder: "Enter task",
//                 prefix: const Icon(CupertinoIcons.pen),
//               ),
//             ),

//             const SizedBox(height: 10),

//             // Add button
//             CupertinoButton.filled(
//               onPressed: addTodo,
//               child: const Text("Add Task"),
//             ),

//             const SizedBox(height: 10),

//             // Todo list
//             Expanded(
//               child: todos.isEmpty
//                   ? const Center(child: Text("No tasks yet"))
//                   : ListView.builder(
//                       itemCount: todos.length,
//                       itemBuilder: (context, index) {
//                         return Padding(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 12,
//                             vertical: 6,
//                           ),
//                           child: Container(
//                             padding: const EdgeInsets.all(12),
//                             decoration: BoxDecoration(
//                               color: CupertinoColors.systemGrey6,
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Text(
//                                   todos[index],
//                                   style: const TextStyle(fontSize: 16),
//                                 ),
//                                 GestureDetector(
//                                   onTap: () => deleteTodo(index),
//                                   child: const Icon(
//                                     CupertinoIcons.delete,
//                                     color: CupertinoColors.systemRed,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';

// void main() {
//   runApp(const CupertinoTabExample());
// }

// class CupertinoTabExample extends StatelessWidget {
//   const CupertinoTabExample({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return CupertinoApp(
//       home: CupertinoTabScaffold(
//         tabBar: CupertinoTabBar(
//           items: const [
//             BottomNavigationBarItem(
//               icon: Icon(CupertinoIcons.home),
//               label: 'Home',
//             ),
//             BottomNavigationBarItem(
//               icon: Icon(CupertinoIcons.person),
//               label: 'Profile',
//             ),
//           ],
//         ),
//         tabBuilder: (context, index) {
//           return CupertinoTabView(
//             builder: (context) {
//               return CupertinoPageScaffold(
//                 navigationBar: CupertinoNavigationBar(
//                   middle: Text(index == 0 ? 'Home' : 'Profile'),
//                 ),
//                 child: Center(
//                   child: Text(index == 0 ? 'Home Page' : 'Profile Page'),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }

// import 'package:flutter/cupertino.dart';

// void main() {
//   runApp(const CupertinoActionSheetExample());
// }

// class CupertinoActionSheetExample extends StatelessWidget {
//   const CupertinoActionSheetExample({super.key});

//   void showActionSheet(BuildContext context) {
//     showCupertinoModalPopup(
//       context: context,
//       builder: (context) {
//         return CupertinoActionSheet(
//           title: const Text('Choose Option'),
//           actions: [
//             CupertinoActionSheetAction(
//               onPressed: () => Navigator.pop(context),
//               child: const Text('Camera'),
//             ),
//             CupertinoActionSheetAction(
//               onPressed: () => Navigator.pop(context),
//               child: const Text('Gallery'),
//             ),
//           ],
//           cancelButton: CupertinoActionSheetAction(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Cancel'),
//           ),
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return CupertinoApp(
//       home: CupertinoPageScaffold(
//         child: Center(
//           child: CupertinoButton(
//             onPressed: () => showActionSheet(context),
//             child: const Text('Open Action Sheet'),
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/cupertino.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const CupertinoApp(
//       debugShowCheckedModeBanner: false,
//       home: HomePage(),
//     );
//   }
// }

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   String selectedOption = "Nothing selected";

//   void showActionSheet(BuildContext context) {
//     showCupertinoModalPopup(
//       context: context,
//       builder: (context) {
//         return CupertinoActionSheet(
//           title: const Text('Select Source'),
//           message: const Text('Choose where to get image from'),
//           actions: [
//             CupertinoActionSheetAction(
//               onPressed: () {
//                 setState(() {
//                   selectedOption = "Camera selected 📷";
//                 });
//                 Navigator.pop(context);
//               },
//               child: const Text('Camera'),
//             ),
//             CupertinoActionSheetAction(
//               onPressed: () {
//                 setState(() {
//                   selectedOption = "Gallery selected 🖼️";
//                 });
//                 Navigator.pop(context);
//               },
//               child: const Text('Gallery'),
//             ),
//           ],
//           cancelButton: CupertinoActionSheetAction(
//             isDefaultAction: true,
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Cancel'),
//           ),
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return CupertinoPageScaffold(
//       navigationBar: const CupertinoNavigationBar(
//         middle: Text("Advanced Action Sheet"),
//       ),
//       child: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text(selectedOption, style: const TextStyle(fontSize: 18)),
//             const SizedBox(height: 20),
//             CupertinoButton.filled(
//               onPressed: () => showActionSheet(context),
//               child: const Text("Open Picker"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/cupertino.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const CupertinoApp(
//       debugShowCheckedModeBanner: false,
//       home: UserApp(),
//     );
//   }
// }

// class UserApp extends StatefulWidget {
//   const UserApp({super.key});

//   @override
//   State<UserApp> createState() => _UserAppState();
// }

// class _UserAppState extends State<UserApp> {
//   final TextEditingController nameController = TextEditingController();
//   final List<String> users = [];

//   void addUser() {
//     String name = nameController.text.trim();

//     if (name.isEmpty) return;

//     setState(() {
//       users.add(name);
//       nameController.clear();
//     });
//   }

//   void clearAll() {
//     setState(() {
//       users.clear();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return CupertinoPageScaffold(
//       navigationBar: CupertinoNavigationBar(
//         middle: const Text("User Manager"),
//         trailing: GestureDetector(
//           onTap: clearAll,
//           child: const Text(
//             "Clear",
//             style: TextStyle(color: CupertinoColors.systemRed),
//           ),
//         ),
//       ),
//       child: SafeArea(
//         child: Column(
//           children: [
//             const SizedBox(height: 20),

//             // INPUT FIELD
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: CupertinoTextField(
//                 controller: nameController,
//                 placeholder: "Enter name",
//                 prefix: const Icon(CupertinoIcons.person),
//               ),
//             ),

//             const SizedBox(height: 10),

//             // BUTTON
//             CupertinoButton.filled(
//               onPressed: addUser,
//               child: const Text("Add User"),
//             ),

//             const SizedBox(height: 20),

//             // LIST
//             Expanded(
//               child: users.isEmpty
//                   ? const Center(child: Text("No users yet"))
//                   : ListView.builder(
//                       itemCount: users.length,
//                       itemBuilder: (context, index) {
//                         return CupertinoListTile(
//                           title: Text(users[index]),
//                           leading: const Icon(CupertinoIcons.person_circle),
//                         );
//                       },
//                     ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }




// import 'package:flutter/cupertino.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const CupertinoApp(
//       debugShowCheckedModeBanner: false,
//       home: TodoApp(),
//     );
//   }
// }

// class TodoApp extends StatefulWidget {
//   const TodoApp({super.key});

//   @override
//   State<TodoApp> createState() => _TodoAppState();
// }

// class _TodoAppState extends State<TodoApp> {
//   final TextEditingController controller = TextEditingController();
//   final List<String> todos = [];

//   // ➕ Add Todo
//   void addTodo() {
//     String text = controller.text.trim();

//     if (text.isEmpty) {
//       showCupertinoDialog(
//         context: context,
//         builder: (context) => const CupertinoAlertDialog(
//           title: Text("Error"),
//           content: Text("Please enter a task"),
//         ),
//       );
//       return;
//     }

//     setState(() {
//       todos.add(text);
//       controller.clear();
//     });
//   }

//   // ❌ Delete Todo
//   void deleteTodo(int index) {
//     setState(() {
//       todos.removeAt(index);
//     });

//     showCupertinoDialog(
//       context: context,
//       builder: (context) {
//         Future.delayed(const Duration(seconds: 1), () {
//           if (Navigator.canPop(context)) {
//             Navigator.pop(context);
//           }
//         });

//         return const CupertinoAlertDialog(content: Text("Task deleted"));
//       },
//     );
//   }

//   // 🧹 Clear all (optional)
//   void clearAll() {
//     setState(() {
//       todos.clear();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return CupertinoPageScaffold(
//       navigationBar: CupertinoNavigationBar(
//         middle: const Text("Todo App"),
//         trailing: GestureDetector(
//           onTap: clearAll,
//           child: const Text(
//             "Clear",
//             style: TextStyle(color: CupertinoColors.systemRed),
//           ),
//         ),
//       ),
//       child: SafeArea(
//         child: Column(
//           children: [
//             const SizedBox(height: 15),

//             // INPUT
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 15),
//               child: CupertinoTextField(
//                 controller: controller,
//                 placeholder: "Enter task",
//                 prefix: const Icon(CupertinoIcons.pen),
//               ),
//             ),

//             const SizedBox(height: 10),

//             // ADD BUTTON
//             CupertinoButton.filled(
//               onPressed: addTodo,
//               child: const Text("Add Task"),
//             ),

//             const SizedBox(height: 10),

//             // LIST
//             Expanded(
//               child: todos.isEmpty
//                   ? const Center(child: Text("No tasks yet"))
//                   : ListView.builder(
//                       itemCount: todos.length,
//                       itemBuilder: (context, index) {
//                         return Padding(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 12,
//                             vertical: 6,
//                           ),
//                           child: Container(
//                             padding: const EdgeInsets.all(12),
//                             decoration: BoxDecoration(
//                               color: CupertinoColors.systemGrey6,
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Text(
//                                   todos[index],
//                                   style: const TextStyle(fontSize: 16),
//                                 ),
//                                 GestureDetector(
//                                   onTap: () => deleteTodo(index),
//                                   child: const Icon(
//                                     CupertinoIcons.delete,
//                                     color: CupertinoColors.systemRed,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
