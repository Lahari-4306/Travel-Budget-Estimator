import 'package:flutter/material.dart';

void main() => runApp(const TravelPlannerApp());

class TravelPlannerApp extends StatelessWidget {
  const TravelPlannerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Travel Budget Estimator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        fontFamily: 'Poppins',
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal,
            foregroundColor: Colors.white,
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}

// Enum for trip type
enum TripType { domestic, international }

// ------------------- SPLASH SCREEN -------------------
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeIn;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    _fadeIn = Tween<double>(begin: 0, end: 1).animate(_controller);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.teal, Colors.tealAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: FadeTransition(
            opacity: _fadeIn,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.flight_takeoff,
                    size: 100,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Travel Budget Estimator',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Plan smart. Travel better!',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: Colors.white70),
                  ),
                  const SizedBox(height: 60),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.arrow_forward),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        PageRouteBuilder<void>(
                          pageBuilder: (_, __, ___) => const StartScreen(),
                          transitionsBuilder: (_, a, __, c) =>
                              FadeTransition(opacity: a, child: c),
                        ),
                      );
                    },
                    label: const Text("Get Started"),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        vertical: 16,
                        horizontal: 30,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.teal,
                      textStyle: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ------------------- START SCREEN -------------------
class StartScreen extends StatefulWidget {
  const StartScreen({super.key});

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> {
  final List<String> cities = [
    'Mumbai',
    'Delhi',
    'Bangalore',
    'Chennai',
    'Kolkata',
  ];
  String? startCity;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Travel Budget Estimator')),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.tealAccent, Colors.teal],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 40),
              const Text(
                "Select Your Starting City",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 40),
              Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: 'Starting City',
                      border: InputBorder.none,
                      icon: Icon(Icons.location_on),
                    ),
                    value: startCity,
                    items: cities
                        .map<DropdownMenuItem<String>>(
                          (city) => DropdownMenuItem<String>(
                            value: city,
                            child: Text(city),
                          ),
                        )
                        .toList(),
                    onChanged: (String? value) =>
                        setState(() => startCity = value),
                    style: const TextStyle(color: Colors.black),
                    dropdownColor: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                icon: const Icon(Icons.arrow_forward),
                onPressed: startCity == null
                    ? null
                    : () {
                        Navigator.push(
                          context,
                          MaterialPageRoute<TripTypeSelectionScreen>(
                            builder: (_) =>
                                TripTypeSelectionScreen(startCity: startCity!),
                          ),
                        );
                      },
                label: const Text("Next"),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ------------------- TRIP TYPE SELECTION SCREEN (NEW) -------------------
class TripTypeSelectionScreen extends StatefulWidget {
  final String startCity;

  const TripTypeSelectionScreen({super.key, required this.startCity});

  @override
  State<TripTypeSelectionScreen> createState() =>
      _TripTypeSelectionScreenState();
}

class _TripTypeSelectionScreenState extends State<TripTypeSelectionScreen> {
  TripType? selectedTripType;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select Trip Type')),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.teal, Colors.tealAccent],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 40),
              Text(
                "Starting from: ${widget.startCity}",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "Are you planning a Domestic or International Trip?",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 40),
              Card(
                elevation: 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: RadioListTile<TripType>(
                  title: const Text('Domestic Trip (Within India)'),
                  secondary: const Icon(Icons.flight_land),
                  value: TripType.domestic,
                  groupValue: selectedTripType,
                  onChanged: (TripType? value) =>
                      setState(() => selectedTripType = value),
                  activeColor: Colors.teal,
                ),
              ),
              const SizedBox(height: 20),
              Card(
                elevation: 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: RadioListTile<TripType>(
                  title: const Text('International Trip (Outside India)'),
                  secondary: const Icon(Icons.public),
                  value: TripType.international,
                  groupValue: selectedTripType,
                  onChanged: (TripType? value) =>
                      setState(() => selectedTripType = value),
                  activeColor: Colors.teal,
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                icon: const Icon(Icons.arrow_forward),
                onPressed: selectedTripType == null
                    ? null
                    : () {
                        Navigator.push(
                          context,
                          MaterialPageRoute<DestinationScreen>(
                            builder: (_) => DestinationScreen(
                              startCity: widget.startCity,
                              tripType: selectedTripType!,
                            ),
                          ),
                        );
                      },
                label: const Text("Next"),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ------------------- DESTINATION SCREEN -------------------
class DestinationScreen extends StatefulWidget {
  final String startCity;
  final TripType tripType;

  const DestinationScreen({
    super.key,
    required this.startCity,
    required this.tripType,
  });

  @override
  State<DestinationScreen> createState() => _DestinationScreenState();
}

class _DestinationScreenState extends State<DestinationScreen> {
  List<String> destinations = [];
  String? selectedDestination;

  @override
  void initState() {
    super.initState();
    _setDestinations();
  }

  void _setDestinations() {
    if (widget.tripType == TripType.domestic) {
      destinations = ['Goa', 'Jaipur', 'Bengaluru', 'Kerala', 'Darjeeling'];
    } else {
      destinations = ['Paris', 'Tokyo', 'New York', 'London', 'Dubai'];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Choose Destination')),
      body: Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.teal, Colors.tealAccent],
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 40),
            Text(
              "Start: ${widget.startCity}",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "Choose Your ${widget.tripType == TripType.domestic ? 'Domestic' : 'International'} Destination",
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 40),
            Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: DropdownButtonFormField<String>(
                  decoration: const InputDecoration(
                    labelText: 'Destination',
                    border: InputBorder.none,
                    icon: Icon(Icons.flight),
                  ),
                  value: selectedDestination,
                  items: destinations
                      .map<DropdownMenuItem<String>>(
                        (place) => DropdownMenuItem<String>(
                          value: place,
                          child: Text(place),
                        ),
                      )
                      .toList(),
                  onChanged: (String? value) =>
                      setState(() => selectedDestination = value),
                  style: const TextStyle(color: Colors.black),
                  dropdownColor: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              icon: const Icon(Icons.arrow_forward),
              onPressed: selectedDestination == null
                  ? null
                  : () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<DetailsScreen>(
                          builder: (_) => DetailsScreen(
                            startCity: widget.startCity,
                            destination: selectedDestination!,
                            tripType: widget.tripType,
                          ),
                        ),
                      );
                    },
              label: const Text("Next"),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Custom TextField Widget
class TravelTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final IconData icon;

  const TravelTextField({
    super.key,
    required this.label,
    required this.controller,
    this.keyboardType = TextInputType.text,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: TextField(
          controller: controller,
          decoration: InputDecoration(
            labelText: label,
            border: InputBorder.none,
            prefixIcon: Icon(icon),
          ),
          keyboardType: keyboardType,
        ),
      ),
    );
  }
}

// ------------------- DETAILS SCREEN -------------------
class DetailsScreen extends StatefulWidget {
  final String startCity;
  final String destination;
  final TripType tripType;

  const DetailsScreen({
    super.key,
    required this.startCity,
    required this.destination,
    required this.tripType,
  });

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  final TextEditingController travelersController = TextEditingController();
  final TextEditingController daysController = TextEditingController();

  @override
  void dispose() {
    travelersController.dispose();
    daysController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Trip Details')),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.tealAccent, Colors.teal],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 40),
              Text(
                "Trip Details - ${widget.destination}",
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 40),
              TravelTextField(
                label: "Number of Travelers",
                controller: travelersController,
                keyboardType: TextInputType.number,
                icon: Icons.people,
              ),
              const SizedBox(height: 20),
              TravelTextField(
                label: "Number of Days",
                controller: daysController,
                keyboardType: TextInputType.number,
                icon: Icons.calendar_today,
              ),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                icon: const Icon(Icons.arrow_forward),
                onPressed: () {
                  if (travelersController.text.isNotEmpty &&
                      daysController.text.isNotEmpty &&
                      int.tryParse(travelersController.text) != null &&
                      int.tryParse(daysController.text) != null) {
                    Navigator.push(
                      context,
                      MaterialPageRoute<ModeSelectionScreen>(
                        builder: (_) => ModeSelectionScreen(
                          startCity: widget.startCity,
                          destination: widget.destination,
                          travelers: int.parse(travelersController.text),
                          days: int.parse(daysController.text),
                          tripType: widget.tripType,
                        ),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Please enter valid numbers for travelers and days.',
                        ),
                      ),
                    );
                  }
                },
                label: const Text("Next"),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ------------------- MODE SELECTION SCREEN -------------------
class ModeSelectionScreen extends StatefulWidget {
  final String startCity;
  final String destination;
  final int travelers;
  final int days;
  final TripType tripType;

  const ModeSelectionScreen({
    super.key,
    required this.startCity,
    required this.destination,
    required this.travelers,
    required this.days,
    required this.tripType,
  });

  @override
  State<ModeSelectionScreen> createState() => _ModeSelectionScreenState();
}

class _ModeSelectionScreenState extends State<ModeSelectionScreen> {
  String? selectedMode;
  List<String> modes = [];
  final Map<String, IconData> modeIcons = {
    'Flight': Icons.flight,
    'Train': Icons.train,
    'Car': Icons.directions_car,
  };

  @override
  void initState() {
    super.initState();
    _setAvailableModes();
  }

  void _setAvailableModes() {
    if (widget.tripType == TripType.domestic) {
      modes = ['Flight', 'Train', 'Car'];
    } else {
      // For international, primarily flight. Other options like ship could be added.
      modes = ['Flight'];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select Travel Mode')),
      body: Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.teal, Colors.tealAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 40),
            Text(
              "Select Travel Mode (${widget.tripType == TripType.domestic ? 'Domestic' : 'International'})",
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 40),
            Expanded(
              child: ListView(
                children: modes
                    .map<Widget>(
                      (mode) => Card(
                        elevation: 6,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: RadioListTile<String>(
                          title: Text(mode),
                          secondary: Icon(modeIcons[mode]),
                          value: mode,
                          groupValue: selectedMode,
                          onChanged: (String? value) =>
                              setState(() => selectedMode = value),
                          activeColor: Colors.teal,
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              icon: const Icon(Icons.calculate),
              onPressed: selectedMode == null
                  ? null
                  : () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<BudgetResultScreen>(
                          builder: (_) => BudgetResultScreen(
                            startCity: widget.startCity,
                            destination: widget.destination,
                            travelers: widget.travelers,
                            days: widget.days,
                            mode: selectedMode!,
                            tripType: widget.tripType,
                          ),
                        ),
                      );
                    },
              label: const Text("Calculate Budget"),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ------------------- BUDGET RESULT SCREEN -------------------
class BudgetResultScreen extends StatelessWidget {
  final String startCity;
  final String destination;
  final int travelers;
  final int days;
  final String mode;
  final TripType tripType;

  const BudgetResultScreen({
    super.key,
    required this.startCity,
    required this.destination,
    required this.travelers,
    required this.days,
    required this.mode,
    required this.tripType,
  });

  double _calculateBudget() {
    double travelCostPerPersonRoundTrip;
    double dailyAccommodationPerPerson;
    double dailyMealsPerPerson;
    double dailyMiscellaneousPerPerson;

    if (tripType == TripType.domestic) {
      switch (mode) {
        case 'Flight':
          travelCostPerPersonRoundTrip = 12000; // Example: Avg domestic flight
          break;
        case 'Train':
          travelCostPerPersonRoundTrip = 3000; // Example: Avg domestic train
          break;
        case 'Car':
          travelCostPerPersonRoundTrip = 6000; // Example: Avg domestic car fuel
          break;
        default:
          travelCostPerPersonRoundTrip = 0;
      }
      dailyAccommodationPerPerson = 3000; // Example: Avg domestic hotel
      dailyMealsPerPerson = 1000; // Example: Avg domestic meals
      dailyMiscellaneousPerPerson = 500; // Example: Avg domestic misc
    } else {
      // TripType.international
      // Only Flight is expected for international in this app logic
      travelCostPerPersonRoundTrip = 60000; // Example: Avg international flight
      dailyAccommodationPerPerson = 9000; // Example: Avg international hotel
      dailyMealsPerPerson = 3000; // Example: Avg international meals
      dailyMiscellaneousPerPerson = 1500; // Example: Avg international misc
    }

    double totalDailyCostPerPerson =
        dailyAccommodationPerPerson +
        dailyMealsPerPerson +
        dailyMiscellaneousPerPerson;

    // Total cost = (Round-Trip Travel Cost * Travelers) + (Daily Costs * Days * Travelers)
    return (travelCostPerPersonRoundTrip * travelers) +
        (totalDailyCostPerPerson * days * travelers);
  }

  @override
  Widget build(BuildContext context) {
    double totalBudget = _calculateBudget();

    return Scaffold(
      appBar: AppBar(title: const Text('Estimated Budget')),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.tealAccent, Colors.teal],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.monetization_on, size: 80, color: Colors.white),
              const SizedBox(height: 20),
              InfoTextRow(
                label: 'From',
                value: startCity,
                icon: Icons.flight_takeoff,
              ),
              InfoTextRow(
                label: 'To',
                value: destination,
                icon: Icons.flight_land,
              ),
              InfoTextRow(
                label: 'Trip Type',
                value: tripType == TripType.domestic
                    ? 'Domestic'
                    : 'International',
                icon: Icons.public,
              ),
              InfoTextRow(label: 'Mode', value: mode, icon: _getModeIcon(mode)),
              InfoTextRow(
                label: 'Travelers',
                value: travelers.toString(),
                icon: Icons.people,
              ),
              InfoTextRow(
                label: 'Days',
                value: days.toString(),
                icon: Icons.calendar_today,
              ),
              const SizedBox(height: 30),
              Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text(
                    '💰 Total Estimated Budget: ₹${totalBudget.toStringAsFixed(2)}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                icon: const Icon(Icons.refresh),
                onPressed: () =>
                    Navigator.popUntil(context, (route) => route.isFirst),
                label: const Text("Plan Another Trip"),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getModeIcon(String mode) {
    switch (mode) {
      case 'Flight':
        return Icons.flight;
      case 'Train':
        return Icons.train;
      case 'Car':
        return Icons.directions_car;
      default:
        return Icons.help;
    }
  }
}

// Helper widget for displaying trip info in a row
class InfoTextRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const InfoTextRow({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 18, color: Colors.white70),
          const SizedBox(width: 8),
          Text(
            '$label: $value',
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
        ],
      ),
    );
  }
}
