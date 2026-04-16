// import 'package:flutter/material.dart';

// void main() => runApp(const MyApp());

// class MyApp extends StatelessWidget {
//   static const String title = 'ListView Deep Dive';

//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: title,
//       theme: ThemeData(primarySwatch: Colors.blue),
//       home: HomePage(title: title),
//     );
//   }
// }

// class HomePage extends StatefulWidget {
//   final String title;

//   const HomePage({required this.title});

//   @override
//   _HomePageState createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   int index = 0;
//   final items = List.generate(100, (counter) => 'Item: $counter');

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(widget.title),
//       ),
//       body: buildListViews(),
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: index,
//         items: const [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.view_list),
//             label: 'Basic',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.list_alt_rounded),
//             label: 'Vertical',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.line_style),
//             label: 'Horizontal',
//           ),
//         ],
//         onTap: (int index) => setState(() => this.index = index),
//       ),
//     );
//   }

//   Widget buildListViews() {
//     if (index == 0) {
//       return buildBasicListView();
//     } else if (index == 1) {
//       return buildVerticalListView();
//     } else if (index == 2) {
//       return buildHorizontalListView();
//     } else {
//       return Container();
//     }
//   }

//   // Basic List View Builder method
//   Widget buildBasicListView() {
//     return ListView(
//       children: [
//         ListTile(
//           leading: CircleAvatar(
//             backgroundColor: Colors.brown.shade800,
//             child: const Text('H'),
//           ),
//           title: const Text('HungDV'),
//           subtitle: const Text('Flutter Developer'),
//           trailing: const Icon(Icons.star, color: Colors.orange),
//         ),
//         ListTile(
//           leading: CircleAvatar(
//             backgroundColor: Colors.brown.shade800,
//             child: const Text('N'),
//           ),
//           title: const Text('NguyenLKH'),
//           subtitle: const Text('Android Developer'),
//           trailing: const Icon(Icons.star, color: Colors.orange),
//         ),
//         ListTile(
//           leading: CircleAvatar(
//             backgroundColor: Colors.brown.shade800,
//             child: const Text('H'),
//           ),
//           title: const Text('HungPV'),
//           subtitle: const Text('iOS Developer'),
//           trailing: const Icon(Icons.star, color: Colors.orange),
//         ),
//       ],
//     );
//   }

//   // Vertical List View Builder method
//   Widget buildVerticalListView() {
//     return ListView.separated(
//       separatorBuilder: (context, index) => const Divider(
//         color: Colors.black,
//       ),
//       itemCount: items.length,
//       itemBuilder: (context, index) {
//         return ListTile(
//           title: Text(items[index]),
//         );
//       },
//     );
//   }

//   // Horizontal List View Builder method
//   Widget buildHorizontalListView() {
//     return ListView.separated(
//       padding: const EdgeInsets.all(16),
//       scrollDirection: Axis.horizontal,
//       separatorBuilder: (context, index) => const Divider(
//         color: Colors.black,
//       ),
//       itemCount: items.length,
//       itemBuilder: (context, index) {
//         return SizedBox(
//           width: 100,
//           height: 50,
//           child: ListTile(
//             title: Text(items[index]),
//           ),
//         );
//       },
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'home.dart';
import 'login.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Deep Dive Named Route',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: '/',
      routes: {
        '/':(ctx)=>Login(),
        Home.routeName:(ctx)=>Home(),
      },
    );
  }
}



