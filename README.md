# EmbedControl

A Flutter/Dart learning application concept for exploring Arduino projects through a mobile interface.

## Overview

EmbedControl brings together an Arduino-oriented mobile interface, example sketches, and a virtual workspace. The project explores how a mobile application can present microcontroller learning activities and a possible hardware-control workflow.

## Current features

- **Home:** Entry screen and navigation to the main sections.
- **Connect:** Device connection interface and connection-state demonstration.
- **Lab:** Example Arduino projects, editable code area, and virtual components workspace.
- **Settings:** Theme selection and virtual-mode options.

## Hardware concept

The intended physical setup is:

- Arduino Uno
- HM-10 Bluetooth Low Energy (BLE) module

The Arduino sketch is stored in `arduino/piano.ino`. 

## Implementation status

Please distinguish the current interface from planned hardware functionality:

- The current Connect screen changes the displayed connection state in the app; it does not perform BLE scanning, pairing, or data transmission.
- The Lab interface displays example code and a virtual workspace.
- The Run action does not compile or upload a sketch to a physical Arduino.
- The virtual workspace is an interface feature, not a hardware simulator.

The repository's current Flutter dependency manifest lists Flutter, `cupertino_icons`, and `usb_serial`. The presence of an HM-10 hardware concept in the project does not mean BLE communication is implemented.

## Technologies and tools

- Flutter
- Dart
- Arduino sketch (`.ino`)
- Arduino Uno and HM-10 as the intended hardware setup

## Run locally

1. Install the [Flutter SDK](https://docs.flutter.dev/get-started/install).
2. Install [Android Studio](https://developer.android.com/studio) or [Visual Studio Code](https://code.visualstudio.com/).
3. Clone the repository:

   ```bash
   git clone https://github.com/zoubidaagoumi/EmbedControl.git
   cd EmbedControl
   ```

4. Install dependencies and run:

   ```bash
   flutter pub get
   flutter run
   ```

 > **Build note:** The source files have been reorganized into the standard Flutter-style directories. A clean build has not yet been run after this repository reorganization, so platform-specific configuration may still need verification.

## Possible next steps

- Implement and test BLE discovery and communication with the HM-10.
- Define a command protocol between the app and Arduino.
- Add code validation and physical-board upload support.
- Add screenshots and automated tests.

## Author

**Zoubida Agoumi**

Educational project exploring mobile software, Arduino, and embedded-system concepts.
