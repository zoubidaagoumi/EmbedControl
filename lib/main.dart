import 'package:flutter/material.dart';
void main() {
  runApp(const EmbedControlApp());
}

class EmbedControlApp extends StatefulWidget {
  const EmbedControlApp({super.key});

  @override
  State<EmbedControlApp> createState() => _EmbedControlAppState();
}

class _EmbedControlAppState extends State<EmbedControlApp> {
  bool isDarkMode = false;
  bool isConnected = false;
  bool forceVirtualMode = false;

  int selectedIndex = 0;

  String selectedProject = "LED Blink";
  String customCode = """void setup() {
  pinMode(13, OUTPUT);
}

void loop() {
  digitalWrite(13, HIGH);
  delay(1000);
  digitalWrite(13, LOW);
  delay(1000);
}""";

  final List<String> virtualComponents = [];

  String get currentMode {
    if (forceVirtualMode) return "Virtual Mode (Forced)";
    if (isConnected) return "Real Mode";
    return "Virtual Mode";
  }

  bool get isVirtualMode {
    if (forceVirtualMode) return true;
    return !isConnected;
  }

  void toggleTheme(bool value) {
    setState(() {
      isDarkMode = value;
    });
  }

  void toggleForceVirtualMode(bool value) {
    setState(() {
      forceVirtualMode = value;
    });
  }

  void connectArduino() {
    setState(() {
      isConnected = true;
    });
  }

  void disconnectArduino() {
    setState(() {
      isConnected = false;
    });
  }

  void addComponent(String component) {
    setState(() {
      virtualComponents.add(component);
    });
  }

  void clearComponents() {
    setState(() {
      virtualComponents.clear();
    });
  }

  void loadProject(String project) {
    setState(() {
      selectedProject = project;

      if (project == "LED Blink") {
        customCode = """void setup() {
  pinMode(13, OUTPUT);
}

void loop() {
  digitalWrite(13, HIGH);
  delay(1000);
  digitalWrite(13, LOW);
  delay(1000);
}""";
      } else if (project == "Buzzer Alarm") {
        customCode = """void setup() {
  pinMode(8, OUTPUT);
}

void loop() {
  digitalWrite(8, HIGH);
  delay(500);
  digitalWrite(8, LOW);
  delay(500);
}""";
      } else if (project == "Button + LED") {
        customCode = """int buttonPin = 2;
int ledPin = 13;

void setup() {
  pinMode(buttonPin, INPUT);
  pinMode(ledPin, OUTPUT);
}

void loop() {
  int state = digitalRead(buttonPin);
  if (state == HIGH) {
    digitalWrite(ledPin, HIGH);
  } else {
    digitalWrite(ledPin, LOW);
  }
}""";
      } else if (project == "Servo Motor") {
        customCode = """#include <Servo.h>

Servo myServo;

void setup() {
  myServo.attach(9);
}

void loop() {
  myServo.write(0);
  delay(1000);
  myServo.write(90);
  delay(1000);
  myServo.write(180);
  delay(1000);
}""";
      }
    });
  }

  ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: const Color(0xFF009688),
      scaffoldBackgroundColor: Colors.white,
      cardColor: const Color(0xFFF5F5F5),
      colorScheme: const ColorScheme.light(
        primary: Color(0xFF009688),
        secondary: Color(0xFF4CAF50),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      useMaterial3: true,
    );
  }

  ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: const Color(0xFF009688),
      scaffoldBackgroundColor: const Color(0xFF121212),
      cardColor: const Color(0xFF1E1E1E),
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFF009688),
        secondary: Color(0xFF4CAF50),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF121212),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      useMaterial3: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'EmbedControl: Arduino Lab',
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("EmbedControl: Arduino Lab"),
          centerTitle: true,
        ),
        body: IndexedStack(
          index: selectedIndex,
          children: [
            HomeScreen(
              mode: currentMode,
              onNavigate: (index) {
                setState(() {
                  selectedIndex = index;
                });
              },
            ),
            const ConnectScreen(),

            LabScreen(
              mode: currentMode,
              isVirtualMode: isVirtualMode,
              selectedProject: selectedProject,
              customCode: customCode,
              virtualComponents: virtualComponents,
              onProjectSelected: loadProject,
              onCodeChanged: (value) {
                setState(() {
                  customCode = value;
                });
              },
              onAddComponent: addComponent,
              onClearComponents: clearComponents,
            ),
            SettingsScreen(
              isDarkMode: isDarkMode,
              forceVirtualMode: forceVirtualMode,
              onToggleTheme: toggleTheme,
              onToggleForceVirtual: toggleForceVirtualMode,
            ),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: selectedIndex,
          onDestinationSelected: (index) {
            setState(() {
              selectedIndex = index;
            });
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: "Home",
            ),
            NavigationDestination(
              icon: Icon(Icons.usb_outlined),
              selectedIcon: Icon(Icons.usb),
              label: "Connect",
            ),
            NavigationDestination(
              icon: Icon(Icons.science_outlined),
              selectedIcon: Icon(Icons.science),
              label: "Lab",
            ),
            NavigationDestination(
              icon: Icon(Icons.settings_outlined),
              selectedIcon: Icon(Icons.settings),
              label: "Settings",
            ),
          ],
        ),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final String mode;
  final Function(int) onNavigate;

  const HomeScreen({super.key, required this.mode, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.memory,
                  size: 50,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: 12),
                const Text(
                  "Welcome to EmbedControl",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  "A simple Arduino learning and control app.",
                  style: TextStyle(
                    fontSize: 16,
                    color: isDark ? Colors.white70 : Colors.black87,
                  ),
                ),
                const SizedBox(height: 12),
                ModeBadge(mode: mode),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            "Quick Access",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          QuickActionCard(
            icon: Icons.usb,
            title: "Connect",
            subtitle: "Connect or disconnect your Arduino",
            onTap: () => onNavigate(1),
          ),
          QuickActionCard(
            icon: Icons.science,
            title: "Lab",
            subtitle: "Use ready projects or build your own",
            onTap: () => onNavigate(2),
          ),
          QuickActionCard(
            icon: Icons.settings,
            title: "Settings",
            subtitle: "Change theme and app options",
            onTap: () => onNavigate(3),
          ),
        ],
      ),
    );
  }
}
class _ConnectScreenState extends State<ConnectScreen> {
  bool isConnected = false;

  String status = "Disconnected";
  String deviceName = "HM-10";

  Future<void> connectDevice() async {
    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      isConnected = true;
      status = "Connected";
    });
  }

  Future<void> disconnectDevice() async {
    setState(() {
      isConnected = false;
      status = "Disconnected";
    });
  }

  Future<void> sendTestMessage() async {
    if (!isConnected) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Message sent")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Connect Device")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: ListTile(
                title: Text("Status: $status"),
                subtitle: Text("Device: $deviceName"),
                trailing: Icon(
                  isConnected ? Icons.check_circle : Icons.cancel,
                ),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: isConnected ? null : connectDevice,
              child: const Text("Connect"),
            ),

            const SizedBox(height: 12),

            OutlinedButton(
              onPressed: isConnected ? disconnectDevice : null,
              child: const Text("Disconnect"),
            ),

            const SizedBox(height: 12),

            ElevatedButton(
              onPressed: isConnected ? sendTestMessage : null,
              child: const Text("Send Test Message"),
            ),
          ],
        ),
      ),
    );
  }
}
class LabScreen extends StatefulWidget {
  final String mode;
  final bool isVirtualMode;
  final String selectedProject;
  final String customCode;
  final List<String> virtualComponents;
  final Function(String) onProjectSelected;
  final Function(String) onCodeChanged;
  final Function(String) onAddComponent;
  final VoidCallback onClearComponents;

  const LabScreen({
    super.key,
    required this.mode,
    required this.isVirtualMode,
    required this.selectedProject,
    required this.customCode,
    required this.virtualComponents,
    required this.onProjectSelected,
    required this.onCodeChanged,
    required this.onAddComponent,
    required this.onClearComponents,
  });

  @override
  State<LabScreen> createState() => _LabScreenState();
}

class _LabScreenState extends State<LabScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  final List<String> projects = [
    "LED Blink",
    "Buzzer Alarm",
    "Button + LED",
    "Servo Motor",
  ];

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  void runCode(BuildContext context) {
    String message;

    if (widget.isVirtualMode) {
      message = "Project simulated in Virtual Arduino.";
    } else {
      message = "Code sent to Real Arduino.";
    }

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  Widget buildCodeEditor() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Code Editor",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            TextField(
              maxLines: 14,
              controller: TextEditingController(text: widget.customCode)
                ..selection = TextSelection.fromPosition(
                  TextPosition(offset: widget.customCode.length),
                ),
              onChanged: widget.onCodeChanged,
              decoration: InputDecoration(
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                hintText: "Write Arduino code here...",
              ),
              style: const TextStyle(fontFamily: 'monospace'),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildVirtualWorkspace() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Virtual Arduino Workspace",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.black12
                    : Colors.grey.shade100,
                border: Border.all(
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              child: Column(
                children: [
                  const Icon(Icons.memory, size: 50),
                  const SizedBox(height: 8),
                  const Text(
                    "Arduino Board",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: widget.virtualComponents.isEmpty
                        ? [const Text("No components added yet.")]
                        : widget.virtualComponents
                              .map((component) => Chip(label: Text(component)))
                              .toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                ElevatedButton(
                  onPressed: () => widget.onAddComponent("LED"),
                  child: const Text("Add LED"),
                ),
                ElevatedButton(
                  onPressed: () => widget.onAddComponent("Buzzer"),
                  child: const Text("Add Buzzer"),
                ),
                ElevatedButton(
                  onPressed: () => widget.onAddComponent("Button"),
                  child: const Text("Add Button"),
                ),
                ElevatedButton(
                  onPressed: () => widget.onAddComponent("Resistor"),
                  child: const Text("Add Resistor"),
                ),
                OutlinedButton(
                  onPressed: widget.onClearComponents,
                  child: const Text("Clear"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildReadyProjectsTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ModeBadge(mode: widget.mode),
        const SizedBox(height: 16),
        const Text(
          "Ready Projects",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ...projects.map(
          (project) => Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              leading: const Icon(Icons.lightbulb_outline),
              title: Text(project),
              subtitle: Text(
                widget.selectedProject == project
                    ? "Selected project"
                    : "Tap to load this project",
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                widget.onProjectSelected(project);
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text("$project loaded")));
              },
            ),
          ),
        ),
        const SizedBox(height: 16),
        buildCodeEditor(),
        const SizedBox(height: 16),
        if (widget.isVirtualMode) buildVirtualWorkspace(),
        const SizedBox(height: 16),
        ElevatedButton.icon(
          onPressed: () => runCode(context),
          icon: const Icon(Icons.play_arrow),
          label: Text(
            widget.isVirtualMode ? "Run Simulation" : "Send to Arduino",
          ),
        ),
      ],
    );
  }

  Widget buildBuildYourOwnTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ModeBadge(mode: widget.mode),
        const SizedBox(height: 16),
        const Text(
          "Build Your Own Project",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        buildCodeEditor(),
        const SizedBox(height: 16),
        if (widget.isVirtualMode)
          buildVirtualWorkspace()
        else
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  Icon(Icons.usb, size: 50),
                  SizedBox(height: 10),
                  Text(
                    "Virtual workspace is hidden in Real Mode.",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Use your real Arduino components and run the code from the editor.",
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        const SizedBox(height: 16),
        ElevatedButton.icon(
          onPressed: () => runCode(context),
          icon: const Icon(Icons.play_arrow),
          label: Text(
            widget.isVirtualMode ? "Run Simulation" : "Send to Arduino",
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TabBar(
          controller: tabController,
          tabs: const [
            Tab(text: "Ready Projects"),
            Tab(text: "Build Your Own"),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: tabController,
            children: [buildReadyProjectsTab(), buildBuildYourOwnTab()],
          ),
        ),
      ],
    );
  }
}

class SettingsScreen extends StatelessWidget {
  final bool isDarkMode;
  final bool forceVirtualMode;
  final ValueChanged<bool> onToggleTheme;
  final ValueChanged<bool> onToggleForceVirtual;

  const SettingsScreen({
    super.key,
    required this.isDarkMode,
    required this.forceVirtualMode,
    required this.onToggleTheme,
    required this.onToggleForceVirtual,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            children: [
              SwitchListTile(
                title: const Text("Dark Mode"),
                subtitle: const Text("Switch between light and dark theme"),
                value: isDarkMode,
                onChanged: onToggleTheme,
              ),
              const Divider(height: 1),
              SwitchListTile(
                title: const Text("Force Virtual Mode"),
                subtitle: const Text("Always use simulation mode"),
                value: forceVirtualMode,
                onChanged: onToggleForceVirtual,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          child: ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text("About App"),
            subtitle: const Text("Information about EmbedControl"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AboutScreen()),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          child: ListTile(
            leading: const Icon(Icons.help_outline),
            title: const Text("Help"),
            subtitle: const Text("How to use the app"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HelpScreen()),
              );
            },
          ),
        ),
      ],
    );
  }
}

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("About App")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "EmbedControl: Arduino Lab",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 12),
                Text("Version: 1.0"),
                SizedBox(height: 12),
                Text(
                  "EmbedControl is a mobile application designed for Arduino projects. It allows users to connect to a real Arduino or use a virtual simulation environment. Users can explore projects, write code, and learn embedded systems in a simple way.",
                ),
                SizedBox(height: 12),
                Text("Developer: zoubidaagoumi"),
                SizedBox(height: 8),
                Text("Course:  Mobile Application "),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  Widget buildHelpCard(String title, String text) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(text),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Help")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          buildHelpCard(
            "How to Use the App",
            "1. Go to the Connect screen and connect your Arduino if you want real mode.\n"
                "2. If connected, the app uses Real Mode. Otherwise, it uses Virtual Mode.\n"
                "3. Open the Lab screen.\n"
                "4. Choose a ready project or build your own project.\n"
                "5. Write or edit the code.\n"
                "6. Press Run to test the project.\n"
                "7. Use Settings to change theme and app behavior.",
          ),
          buildHelpCard(
            "Connection",
            "Go to the Connect screen and press Connect. If the device is connected, the app automatically works in Real Mode.",
          ),
          buildHelpCard(
            "Modes",
            "Real Mode controls a real Arduino device. Virtual Mode simulates the project inside the app. Force Virtual Mode keeps the app in simulation mode.",
          ),
          buildHelpCard(
            "Lab",
            "In the Lab screen, you can choose ready-made projects or build your own project using code and virtual components.",
          ),
          buildHelpCard(
            "Code",
            "You can write Arduino code and run it either in simulation mode or send it to the real Arduino.",
          ),
          buildHelpCard(
            "Settings",
            "Use Settings to switch between light and dark mode, enable Force Virtual Mode, and view app information.",
          ),
        ],
      ),
    );
  }
}

class QuickActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const QuickActionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(
          icon,
          size: 30,
          color: Theme.of(context).colorScheme.primary,
        ),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}

class ModeBadge extends StatelessWidget {
  final String mode;

  const ModeBadge({super.key, required this.mode});

  @override
  Widget build(BuildContext context) {
    Color color;

    if (mode.contains("Real")) {
      color = Colors.green;
    } else if (mode.contains("Forced")) {
      color = Colors.orange;
    } else {
      color = Colors.grey;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        mode,
        style: TextStyle(color: color, fontWeight: FontWeight.bold),
      ),
    );
  }
}
