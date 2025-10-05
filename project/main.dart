import 'dart:io';
void main() {
  print('Enter your Birth date (dd-mm-yyyy): ');
  String? input = stdin.readLineSync();
  if (input != null && input.isNotEmpty) {
    var parts = input.split('-');
    int day = int.parse(parts[0]);
    int month = int.parse(parts[1]);
    int year = int.parse(parts[2]);
    DateTime birthDate = DateTime(year, month, day);
    DateTime today = DateTime.now();

    Duration difference = today.difference(birthDate);
    int years = (difference.inDays / 365).floor();
    int days = difference.inDays % 365;

    print('Your age is $years years and $days days 🎂');
  }
  else{
    print("invalid input!");
  }
}
