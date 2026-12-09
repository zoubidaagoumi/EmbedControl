#include <SoftwareSerial.h>

SoftwareSerial BT(11, 10); // Arduino RX, TX
int buzzer = 8;

void setup() {
  pinMode(buzzer, OUTPUT);
  Serial.begin(9600);
  BT.begin(9600);
}

void loop() {
  if (BT.available()) {
    char cmd = BT.read();
    Serial.println(cmd);

    if (cmd == '1') {
      tone(buzzer, 262);   // C note
    }
    else if (cmd == '2') {
      tone(buzzer, 294);   // D note
    }
    else if (cmd == '3') {
      tone(buzzer, 330);   // E note
    }
    else if (cmd == '0') {
      noTone(buzzer);      // stop
    }
  }
}