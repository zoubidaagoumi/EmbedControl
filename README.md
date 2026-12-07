# EmbedControl

**EmbedControl** is a Flutter-based mobile application concept designed to help beginners explore Arduino programming through a simple, interactive interface.

The project brings together a mobile app interface, introductory Arduino code examples, and a virtual Arduino workspace. It was developed as a learning project to explore the relationship between mobile software and microcontroller-based systems.

## Project objectives

- Provide a beginner-friendly interface for exploring Arduino projects.
- Introduce basic microcontroller programming concepts.
- Present example commands and code in an accessible way.
- Explore how a mobile application could be used as an interface for hardware projects.

## Current application structure

The current source code includes the following main screens:

- **Home:** Main entry point to the application.
- **Connect:** Connection interface and connection-state demonstration.
- **Lab:** Code editor-style interface, Arduino code examples, and a virtual workspace.
- **Settings:** Application settings and appearance options, including light and dark themes.

> **Implementation note:** The current Connect screen demonstrates the connection flow using a simulated delay. Actual Bluetooth Low Energy (BLE) scanning, pairing, and data transmission are not implemented in the submitted source version. Likewise, the Lab interface presents code examples and a virtual workspace; its Run action does not compile and execute a sketch on a physical Arduino board.

## Technologies

- **Flutter**
- **Dart**
- **Android project configuration**
- **Arduino programming concepts**
- **HM-10 Bluetooth Low Energy module** — considered in the project design; physical BLE communication is not implemented in the current source version.

## Hardware concept

The intended hardware setup for a future physical connection is:

- Arduino Uno
- HM-10 BLE module

The application was designed around the idea of sending commands from a mobile interface to a microcontroller. The hardware communication should be treated as a planned extension unless separately implemented and tested.

## Run the project locally

1. Install the [Flutter SDK](https://docs.flutter.dev/get-started/install).
2. Install and configure an IDE such as [Visual Studio Code](https://code.visualstudio.com/) or [Android Studio](https://developer.android.com/studio).
3. Clone this repository:

   ```bash
   git clone https://github.com/YOUR-USERNAME/EmbedControl.git
   ```

4. Open the project directory:

   ```bash
   cd EmbedControl
   ```

5. Install the project dependencies:

   ```bash
   flutter pub get
   ```

6. Run the application on a configured emulator or connected device:

   ```bash
   flutter run
   ```

## Project status and limitations

This repository represents the current development version of EmbedControl. The user interface and learning-oriented examples are included, but some planned hardware-control functionality remains incomplete.

In particular:

- Real BLE device discovery and communication are not implemented in this version.
- Arduino sketches are not compiled or uploaded from the application.
- The Lab Run action does not execute code on a physical board.
- The virtual workspace is an interface feature, not a hardware simulator.

These limitations are documented to distinguish implemented features from the project's intended direction.

## Possible future improvements

- Implement and test BLE scanning and communication with an HM-10 module.
- Add a reliable command protocol between the application and Arduino.
- Support sending commands to a connected Arduino Uno.
- Add code validation and execution feedback.
- Expand the beginner tutorials and project examples.
- Add automated tests for core application behaviour.

## Author

**[Your Name]**

Computer Science student interested in embedded systems, microcontrollers, and the interaction between software and hardware.

---

This project was developed for educational purposes.
