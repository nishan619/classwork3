import 'package:material_ui/material_ui.dart';
import '../models/student_model.dart';

class StudentDetailPage extends StatefulWidget {
  const StudentDetailPage({super.key});

  @override
  State<StudentDetailPage> createState() =>
      _StudentDetailPageState();
}

class _StudentDetailPageState extends State<StudentDetailPage> {
  final _formKey = GlobalKey<FormState>();
  final _fnameController = TextEditingController();
  final _lnameController = TextEditingController();
  final _ageController = TextEditingController();
  final _genderController = TextEditingController();
  final _cityController = TextEditingController();

  StudentModel? student;

  void submitDetails() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        student = StudentModel(
          fname: _fnameController.text,
          lname: _lnameController.text,
          age: int.parse(_ageController.text),
          gender: _genderController.text,
          city: _cityController.text,
        );
      });
    }
  }

  String? validateInput(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter a value";
    }
    return null;
  }

  @override
  void dispose() {
    _fnameController.dispose();
    _lnameController.dispose();
    _ageController.dispose();
    _genderController.dispose();
    _cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Detail"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _fnameController,
                decoration: const InputDecoration(
                  labelText: "First Name",
                  border: OutlineInputBorder(),
                ),
                validator: validateInput,
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: _lnameController,
                decoration: const InputDecoration(
                  labelText: "Last Name",
                  border: OutlineInputBorder(),
                ),
                validator: validateInput,
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: _ageController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Age",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  int? age = int.tryParse(value ?? "");

                  if (age == null || age <= 0) {
                    return "Enter a valid age";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: _genderController,
                decoration: const InputDecoration(
                  labelText: "Gender",
                  border: OutlineInputBorder(),
                ),
                validator: validateInput,
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: _cityController,
                decoration: const InputDecoration(
                  labelText: "City",
                  border: OutlineInputBorder(),
                ),
                validator: validateInput,
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: submitDetails,
                child: const Text("Submit"),
              ),

              const SizedBox(height: 20),

              if (student != null) ...[
                const Text(
                  "Student Information",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text("First Name: ${student!.fname}"),
                Text("Last Name: ${student!.lname}"),
                Text("Age: ${student!.age}"),
                Text("Gender: ${student!.gender}"),
                Text("City: ${student!.city}"),
              ],
            ],
          ),
        ),
      ),
    );
  }
}