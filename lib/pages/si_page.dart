import 'package:material_ui/material_ui.dart';

class SiPage extends StatefulWidget {
  const SiPage({super.key});

  @override
  State<SiPage> createState() => _SiPageState();
}

class _SiPageState extends State<SiPage> {
  final _formKey = GlobalKey<FormState>();
  final _principalController = TextEditingController();
  final _rateController = TextEditingController();
  final _timeController = TextEditingController();

  double simpleInterest = 0;

  void calculateInterest() {
    if (_formKey.currentState!.validate()) {
      double principal = double.parse(_principalController.text);
      double rate = double.parse(_rateController.text);
      double time = double.parse(_timeController.text);

      setState(() {
        simpleInterest = (principal * rate * time) / 100;
      });
    }
  }

  String? validateNumber(String? value) {
    if (value == null || value.isEmpty) {
      return "Please enter a value";
    }

    double? number = double.tryParse(value);

    if (number == null || !number.isFinite || number < 0) {
      return "Enter a valid number";
    }

    return null;
  }

  @override
  void dispose() {
    _principalController.dispose();
    _rateController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Simple Interest"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _principalController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Enter Principal",
                  border: OutlineInputBorder(),
                ),
                validator: validateNumber,
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: _rateController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Enter Rate (%)",
                  border: OutlineInputBorder(),
                ),
                validator: validateNumber,
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: _timeController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Enter Time (Years)",
                  border: OutlineInputBorder(),
                ),
                validator: validateNumber,
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: calculateInterest,
                child: const Text("Calculate"),
              ),

              const SizedBox(height: 20),

              Text(
                "Simple Interest: ${simpleInterest.toStringAsFixed(2)}",
                style: const TextStyle(fontSize: 22),
              ),
            ],
          ),
        ),
      ),
    );
  }
}