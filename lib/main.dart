import 'package:flutter/material.dart';

void main() {
  runApp(CalorieCalculatorApp());
}

class CalorieCalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calorie Calculator',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: CalorieCalculatorPage(),
    );
  }
}

class CalorieCalculatorPage extends StatefulWidget {
  @override
  _CalorieCalculatorPageState createState() => _CalorieCalculatorPageState();
}

class _CalorieCalculatorPageState extends State<CalorieCalculatorPage> {
  String? _selectedGender;
  String? _selectedActivity;
  String? _selectedTarget;

  double _weight = 70;
  double _height = 170;
  int _age = 25;

  String _resultText = '';

  final List<String> _genders = ['Male', 'Female'];
  final List<String> _activities = [
    'Sedentary',
    'Lightly active',
    'Moderately active',
    'Very active',
    'Extra active'
  ];
  final List<String> _targets = ['Weight Loss', 'Weight Gain', 'Maintenance'];

  final Map<String, double> _activityFactors = {
    'Sedentary': 1.2,
    'Lightly active': 1.375,
    'Moderately active': 1.55,
    'Very active': 1.725,
    'Extra active': 1.9,
  };

  final Map<String, int> _targetAdjustments = {
    'Weight Loss': -500,
    'Weight Gain': 500,
    'Maintenance': 0,
  };

  void _calculateCalories() {
    if (_selectedGender == null ||
        _selectedActivity == null ||
        _selectedTarget == null) {
      setState(() {
        _resultText = 'Please fill all fields';
      });
      return;
    }

    double bmr = 0;
    if (_selectedGender == 'Male') {
      bmr = 10 * _weight + 6.25 * _height - 5 * _age + 5;
    } else {
      bmr = 10 * _weight + 6.25 * _height - 5 * _age - 161;
    }

    double calories = bmr * _activityFactors[_selectedActivity]!;
    calories += _targetAdjustments[_selectedTarget]!;

    setState(() {
      _resultText =
      'Your total calories a day should be: ${calories.round()} kcal';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Calorie Calculator')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: _selectedGender,
              hint: Text('Select Gender'),
              items: _genders
                  .map((gender) =>
                  DropdownMenuItem(value: gender, child: Text(gender)))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _selectedGender = value;
                });
              },
            ),
            SizedBox(height: 16),
            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Age (years)',
              ),
              onChanged: (value) {
                _age = int.tryParse(value) ?? 25;
              },
            ),
            SizedBox(height: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Weight: ${_weight.round()} kg'),
                Slider(
                  min: 30,
                  max: 200,
                  divisions: 170,
                  value: _weight,
                  label: '${_weight.round()} kg',
                  onChanged: (value) {
                    setState(() {
                      _weight = value;
                    });
                  },
                ),
              ],
            ),
            SizedBox(height: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Height: ${_height.round()} cm'),
                Slider(
                  min: 100,
                  max: 220,
                  divisions: 120,
                  value: _height,
                  label: '${_height.round()} cm',
                  onChanged: (value) {
                    setState(() {
                      _height = value;
                    });
                  },
                ),
              ],
            ),
            SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedActivity,
              hint: Text('Select Activity Level'),
              items: _activities
                  .map((activity) =>
                  DropdownMenuItem(value: activity, child: Text(activity)))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _selectedActivity = value;
                });
              },
            ),
            SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedTarget,
              hint: Text('Select Target'),
              items: _targets
                  .map((target) =>
                  DropdownMenuItem(value: target, child: Text(target)))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _selectedTarget = value;
                });
              },
            ),
            SizedBox(height: 24),
            ElevatedButton(
              onPressed: _calculateCalories,
              child: Text('Calculate'),
            ),
            SizedBox(height: 24),
            Text(
              _resultText,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
