
// Problem 1: class Book
class Book {
  String title;
  String author;
  double price;

  // Constructor
  Book(this.title, this.author, this.price);

  // Method to calculate discounted price
  double discountedPrice(double discountPercent) {
    return price - (price * discountPercent / 100);
  }

  // Display book details
  void displayBook(double discountPercent){
    print("Title: $title, Author: $author, Price: $price");
    print("Discounted Price (${discountPercent}): ${discountedPrice(discountPercent)}\n");
  }
}

// Problem 2: Employee with Inheritance
class Employee {
  String name;
  double salary;

  Employee(this.name, this.salary);
}

class Manager extends Employee {
  String department;

  Manager(String name, double salary, this.department) : super(name, salary);

  void displayInfo() {
    print("Manager Name: $name, Salary: $salary, Department: $department\n");
  }
}

class Developer extends Employee {
  String programmingLanguage;

  Developer(String name, double salary, this.programmingLanguage) : super(name, salary);

  void displayInfo() {
    print("Developer Name: $name, Salary: $salary, Language: $programmingLanguage\n");
  }
}

// Problem 3: Abstract Class Appliance
abstract class Appliance {
  void turnOn();
  void turnOff();
}

class Fan extends Appliance {
  @override
  void turnOn() {
    print("Fan is now running");
  }

  @override
  void turnOff() {
    print("Fan has been turned off\n");
  }
}

class Light extends Appliance {
  @override
  void turnOn() {
    print("Light is switched on");
  }

  @override
  void turnOff() {
    print("Light has been switched off\n");
  }
}

// Main Function to Run All Problems
void main() {
  // Problem 1
  print("=== Problem 1: Book ===");
  Book book1 = Book("Atomic Habits", "James Clear", 500);
  Book book2 = Book("Rich Dad Poor Dad", "Robert Kiyosaki", 400);

  book1.displayBook(10);
  book2.displayBook(20);

  // Problem 2
  print("=== Problem 2: Employee Inheritance ===");
  Manager manager = Manager("Alice", 80000, "HR");
  Developer developer = Developer("Bob", 60000, "Dart/Flutter");

  manager.displayInfo();
  developer.displayInfo();

  // Problem 3
  print("=== Problem 3: Abstract Class Appliance ===");
  Fan fan = Fan();
  Light light = Light();

  fan.turnOn();
  fan.turnOff();

  light.turnOn();
  light.turnOff();
}

