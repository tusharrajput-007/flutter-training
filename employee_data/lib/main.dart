import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.grey,
        appBar: AppBar(
          backgroundColor: Colors.green,
          title: const Text(
            'Employee Data',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        body: const SafeArea(
          child: EmployeePage(),
        ),
      ),
    );
  }
}

class EmployeePage extends StatefulWidget {
  const EmployeePage({super.key});

  @override
  State<EmployeePage> createState() => _EmployeePageState();
}

class _EmployeePageState extends State<EmployeePage> {
  // Data from the "Day 2 Exercise data" sheet.
  // The sheet's image links no longer work, so the photos are in the images folder.
  List<Map<String, String>> employees = [
    {
      'name': 'Donald Lewis',
      'about':
          'I taught myself how to use Photoshop to improve the quality of our photos and graphics. I soon became the go-to person for any design needs.',
      'contact': '10 10 10 1001',
      'email': 'donald@outlook.com',
      'image': 'images/donald.jpg',
    },
    {
      'name': 'John Doe',
      'about':
          'I am ambitious and driven. I thrive on challenge and constantly set goals for myself, so I have something to strive towards. I’m not comfortable with settling, and I’m always looking for an opportunity to do better and achieve greatness.',
      'contact': '21 21 20 2004',
      'email': 'john@velsof.com',
      'image': 'images/john.jpg',
    },
    {
      'name': 'Robert Tennyson',
      'about':
          'I’m a people person. I love meeting new people and learning about their lives and their backgrounds. I can almost always find common ground with strangers, and I like making people feel comfortable in my presence.',
      'contact': '56 12 12 4004',
      'email': 'robert@tens.com',
      'image': 'images/robert.jpg',
    },
    {
      'name': 'Benjamin Putin',
      'about':
          'I am an excellent communicator. I pride myself on making sure people have the right information because it drives better results.',
      'contact': '98 22 22 8009',
      'email': 'benjaminp@gmail.com',
      'image': 'images/benjamin.jpg',
    },
  ];

  int employeeIndex = 0; // which employee is shown
  int clickCount = 1; // the task says this starts at 1

  void showNextEmployee() {
    setState(() {
      employeeIndex++;
      if (employeeIndex == employees.length) {
        employeeIndex = 0; // after the last one, go back to the first
      }
      clickCount++;
    });
  }

  void showPreviousEmployee() {
    setState(() {
      employeeIndex--;
      if (employeeIndex < 0) {
        employeeIndex = employees.length - 1; // before the first one, go to the last
      }
      clickCount++;
    });
  }

  @override
  Widget build(BuildContext context) {
    Map<String, String> employee = employees[employeeIndex];

    return Column(
      children: [
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 80.0,
                backgroundColor: Colors.white,
                backgroundImage: AssetImage(employee['image']!),
              ),
              Text(
                employee['name']!,
                style: const TextStyle(
                  fontFamily: 'Pacifico',
                  fontSize: 40.0,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Text(
                  employee['about']!,
                  style: const TextStyle(
                    fontFamily: 'Source Sans Pro',
                    fontSize: 18.0,
                    color: Colors.white,
                    letterSpacing: 2.5,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(
                height: 20.0,
                width: 150.0,
                child: Divider(
                  color: Colors.grey.shade300,
                ),
              ),
              Card(
                margin: const EdgeInsets.symmetric(
                  vertical: 10.0,
                  horizontal: 25.0,
                ),
                child: ListTile(
                  leading: const Icon(
                    Icons.phone,
                    color: Colors.black,
                  ),
                  title: Text(
                    employee['contact']!,
                    style: TextStyle(
                      fontFamily: 'Source Sans Pro',
                      fontSize: 20.0,
                      color: Colors.grey.shade700,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Card(
                margin: const EdgeInsets.symmetric(
                  vertical: 10.0,
                  horizontal: 25.0,
                ),
                child: ListTile(
                  leading: const Icon(
                    Icons.person,
                    color: Colors.black,
                  ),
                  title: Text(
                    employee['email']!,
                    style: TextStyle(
                      fontFamily: 'Source Sans Pro',
                      fontSize: 20.0,
                      color: Colors.grey.shade700,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(
              onPressed: showPreviousEmployee,
              icon: const Icon(
                Icons.arrow_back,
                color: Colors.white,
                size: 40.0,
              ),
            ),
            Text(
              '$clickCount',
              style: const TextStyle(
                fontSize: 40.0,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            IconButton(
              onPressed: showNextEmployee,
              icon: const Icon(
                Icons.arrow_forward,
                color: Colors.white,
                size: 40.0,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20.0),
      ],
    );
  }
}
