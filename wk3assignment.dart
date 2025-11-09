// DART-WEEK-3: OOP Concepts Demo

// ---------------------- Encapsulation ----------------------
class BankAccount {
  // Private variable
  double _balance;

  // Constructor
  BankAccount(this._balance);

  // Getter for balance (controlled access)
  double get balance => _balance;

  // Setter for deposit (controlled access)
  void deposit(double amount) {
    if (amount > 0) {
      _balance += amount;
      print('Deposited: \$${amount.toStringAsFixed(2)}');
    } else {
      print('Invalid deposit amount!');
    }
  }

  // Method to withdraw money
  void withdraw(double amount) {
    if (amount > 0 && amount <= _balance) {
      _balance -= amount;
      print('Withdrawn: \$${amount.toStringAsFixed(2)}');
    } else {
      print('Invalid or insufficient balance!');
    }
  }
}

// ---------------------- Inheritance & Polymorphism ----------------------
class Vehicle {
  void start() {
    print('Vehicle is starting...');
  }
}

// Car inherits from Vehicle
class Car extends Vehicle {
  // Method overriding (Polymorphism)
  @override
  void start() {
    print('Car is starting with ignition key...');
  }
}

// Bike inherits from Vehicle
class Bike extends Vehicle {
  // Method overriding (Polymorphism)
  @override
  void start() {
    print('Bike is starting with kick start...');
  }
}

// ---------------------- Abstraction ----------------------
abstract class Shape {
  // Abstract method
  double area();
  double perimeter();
}

// Circle implements Shape
class Circle extends Shape {
  double radius;

  Circle(this.radius);

  @override
  double area() => 3.1416 * radius * radius;

  @override
  double perimeter() => 2 * 3.1416 * radius;
}

// Rectangle implements Shape
class Rectangle extends Shape {
  double width, height;

  Rectangle(this.width, this.height);

  @override
  double area() => width * height;

  @override
  double perimeter() => 2 * (width + height);
}

// ---------------------- Main Function ----------------------
void main() {
  print('--- Encapsulation Demo ---');
  BankAccount account = BankAccount(1000);
  print('Initial Balance: \$${account.balance}');
  account.deposit(500);
  account.withdraw(200);
  print('Final Balance: \$${account.balance}');

  print('\n--- Inheritance & Polymorphism Demo ---');
  Vehicle myCar = Car();
  Vehicle myBike = Bike();
  myCar.start();
  myBike.start();

  print('\n--- Abstraction Demo ---');
  Shape circle = Circle(5);
  Shape rectangle = Rectangle(4, 6);

  print('Circle Area: ${circle.area().toStringAsFixed(2)}, Perimeter: ${circle.perimeter().toStringAsFixed(2)}');
  print('Rectangle Area: ${rectangle.area()}, Perimeter: ${rectangle.perimeter()}');
}