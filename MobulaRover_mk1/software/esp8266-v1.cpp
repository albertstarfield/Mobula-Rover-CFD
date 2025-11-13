#include <Servo.h>

// Create a Servo object
Servo myServo;

// Define the GPIO pin for the servo signal
const int servoPin = D1; // D1 on NodeMCU is GPIO5

void setup() {
  // Start serial communication at 115200 baud rate.
  Serial.begin(115200);

  // Attach the servo on the specified pin
  myServo.attach(servoPin);

  // Set the servo to a neutral starting position (90 degrees)
  myServo.write(90);

  // Print a one-time message when the board resets.
  // This is helpful to know it's ready.
  Serial.println("\nESP8266 Servo Controller READY. Waiting for commands...");
}

void loop() {
  // Check if there is data available to read from the serial port
  if (Serial.available() > 0) {
    // Read the incoming text until a newline character is received
    String input = Serial.readStringUntil('\n');

    // Convert the received string of text into an integer
    int angle = input.toInt();

    // Command the servo. The myServo.write() function constrains values
    // automatically, but we can still print a message.
    myServo.write(angle);

    // Print a confirmation message back to the serial monitor
    Serial.print("ACK: Angle set to ");
    Serial.println(angle);
  }
}
