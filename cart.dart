import 'dart:io';

void main() async {
  // ==============================
  // Part 1: String Manipulation
  // ==============================
  String firstName = "John";
  String lastName = "Doe";

  // Concatenation
  String fullName = firstName + " " + lastName;
  print("Full Name: $fullName");

  // Interpolation
  print("Hello, $fullName!");

  // Substring
  print("First name substring: ${firstName.substring(0, 2)}");

  // Case conversion
  print("Uppercase: ${fullName.toUpperCase()}");
  print("Lowercase: ${fullName.toLowerCase()}");

  // Reverse string
  String reversed = fullName.split('').reversed.join();
  print("Reversed: $reversed");

  // String length
  print("Length: ${fullName.length}");

  // ==============================
  // Part 2: Collections
  // ==============================

  // List
  List<String> items = ["apple", "banana", "orange"];
  items.add("grape");
  items.remove("banana");
  print("\nList items:");
  items.forEach((item) => print(item));

  // Set
  Set<int> numbers = {1, 2, 3};
  numbers.add(2); // Duplicate ignored
  numbers.add(4);
  numbers.remove(1);
  print("\nSet numbers:");
  numbers.forEach((n) => print(n));

  // Map
  Map<String, int> stock = {"apple": 5, "orange": 3};
  stock["banana"] = 10;
  stock.remove("orange");
  print("\nMap stock:");
  stock.forEach((key, value) => print("$key: $value"));

  // ==============================
  // Part 3: File Handling
  // ==============================
  try {
    // Write to a file
    File outputFile = File('output.txt');
    await outputFile.writeAsString("Full Name: $fullName\nList Items: $items\n");

    // Read from a file (if exists)
    File inputFile = File('output.txt');
    if (await inputFile.exists()) {
      String content = await inputFile.readAsString();
      print("\nFile content:\n$content");
    }
  } catch (e) {
    print("File operation error: $e");
  }

  // ==============================
  // Part 4: Date and Time
  // ==============================
  DateTime now = DateTime.now();
  DateTime futureDate = now.add(Duration(days: 7));
  DateTime pastDate = now.subtract(Duration(days: 3));

  print("Now: $now");
  print("7 days later: $futureDate");
  print("3 days ago: $pastDate");

  // Difference between dates
  Duration diff = futureDate.difference(now);
  print("Difference in days: ${diff.inDays}");

  // ==============================
  // Exercise: Combine everything
  // ==============================
  List<Map<String, dynamic>> logEntries = [];

  // Simulate user input
  stdout.write("\nEnter a string to manipulate: ");
  String? userInput = stdin.readLineSync();

  if (userInput != null && userInput.isNotEmpty) {
    String reversedInput = userInput.split('').reversed.join();
    int length = userInput.length;

    logEntries.add({
      "original": userInput,
      "reversed": reversedInput,
      "length": length,
      "timestamp": DateTime.now()
    });

    // Save to file
    try {
      File logFile = File('log.txt');
      await logFile.writeAsString(
          "${logEntries.last['timestamp']}: ${logEntries.last['original']} -> Reversed: ${logEntries.last['reversed']}, Length: ${logEntries.last['length']}\n",
          mode: FileMode.append);
      print("\nEntry saved to log.txt");
    } catch (e) {
      print("Error writing log file: $e");
    }
  }
}
