import 'package:material_ui/material_ui.dart';

class AocPage extends StatefulWidget {
  const AocPage({super.key});

  @override
  State<AocPage> createState() => _AocPageState();
}

class _AocPageState extends State<AocPage> {
  final _formKey = GlobalKey<FormState>();
  final _radiusController = TextEditingController();

  double area = 0;

  void calculateArea() {
    if (_formKey.currentState!.validate()) {
      double radius = double.parse(_radiusController.text);

      setState(() {
        area = 3.14159 * radius * radius;
      });
    }
  }

  @override
  void dispose() {
    _radiusController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Area of Circle"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _radiusController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Enter Radius",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter radius";
                  }

                  double? radius = double.tryParse(value);

                  if (radius == null ||
                      !radius.isFinite ||
                      radius <= 0) {
                    return "Enter a valid positive radius";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: calculateArea,
                child: const Text("Calculate"),
              ),

              const SizedBox(height: 20),

              Text(
                "Area of Circle: ${area.toStringAsFixed(2)}",
                style: const TextStyle(fontSize: 22),
              ),
            ],
          ),
        ),
      ),
    );
  }
}