import 'package:material_ui/material_ui.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  final _formKey = GlobalKey<FormState>();
  final _firstController = TextEditingController();
  final _secondController = TextEditingController();

  String result = "0";

  void calculate(String operation) {
    if (_formKey.currentState!.validate()) {
      double first = double.parse(_firstController.text);
      double second = double.parse(_secondController.text);

      setState(() {
        if (operation == "+") {
          result = (first + second).toString();
        } else if (operation == "-") {
          result = (first - second).toString();
        } else if (operation == "*") {
          result = (first * second).toString();
        } else if (operation == "/") {
          if (second == 0) {
            result = "Cannot divide by zero";
          } else {
            result = (first / second).toString();
          }
        }
      });
    }
  }

  @override
  void dispose() {
    _firstController.dispose();
    _secondController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Arithmetic"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _firstController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Enter First Number",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null ||
                      double.tryParse(value) == null) {
                    return "Enter a valid number";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: _secondController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Enter Second Number",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null ||
                      double.tryParse(value) == null) {
                    return "Enter a valid number";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () => calculate("+"),
                    child: const Text("+"),
                  ),
                  ElevatedButton(
                    onPressed: () => calculate("-"),
                    child: const Text("-"),
                  ),
                  ElevatedButton(
                    onPressed: () => calculate("*"),
                    child: const Text("*"),
                  ),
                  ElevatedButton(
                    onPressed: () => calculate("/"),
                    child: const Text("/"),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Text(
                "Result: $result",
                style: const TextStyle(fontSize: 22),
              ),
            ],
          ),
        ),
      ),
    );
  }
}