import 'package:material_ui/material_ui.dart';
import 'aoc_page.dart';
import 'arithmetic_page.dart';
import 'si_page.dart';
import 'student_detail_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  List<Widget> lstBottomPage = [
    AocPage(),
    ArithmeticPage(),
    SiPage(),
    StudentDetailPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: lstBottomPage[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.circle_outlined),
            label: "AOC",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: "Arithmetic",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.percent),
            label: "SI",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Student",
          ),
        ],
        backgroundColor: Colors.deepPurple,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.purple[100],
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}