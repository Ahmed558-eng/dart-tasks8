
class BankAccount {
  String _accountHolder;
  String _accountNumber;
  double _balance;

  BankAccount(this._accountHolder, this._accountNumber, this._balance);

  String get accountHolder => _accountHolder;
  String get accountNumber => _accountNumber;
  double get balance => _balance;

  set accountHolder(String name) => _accountHolder = name;

  void deposit(double amount) {
    if (amount > 0) {
      _balance += amount;
    } else {
      print('Deposit amount must be positive');
    }
  }
  void withdraw(double amount) {
    if (amount > 0 && amount <= _balance) {
      _balance -= amount;
    } else {
      print('Invalid withdrawal amount');
    }
  }
}
class Employee {
  String _name;
  String _employeeId;
  double _salary;
  String _department;

  Employee(this._name, this._employeeId, this._salary,this._department);

  String get name => _name;
  String get employeeId => _employeeId;
  double get salary => _salary;
  String get department => _department;

  set name(String name) => _name = name;
  set salary(double salary) => _salary = salary;
  set department(String department) => _department = department;
  set employeeId(String employeeId) => _employeeId = employeeId;
 void setSalary(double newsalary) {
if (newsalary<0) 
{
  print('Salary cannot be negative');
}
else {
  _salary = newsalary;
  
}
}

void displayInfo() {
  print('Name: ${_name}');
  print('Employee ID: ${_employeeId}');
  print('Salary: ${_salary}');
  print('Department: ${_department}');
}
void increaseSalary(double amount) {
  if (amount > 0) {
    _salary += amount ;
  } else {
    print('Amount must be positive');
  }

}
}
class Animal {
  String _name;
  int _age;

  Animal(this._name, this._age);

  String get name => _name;
  int get age => _age;

  set name(String name) => _name = name;
  set age(int age) => _age = age;

void eat()
    {
      print('Animal is eating');
    }
  void makeSound() {
    print('Animal makes a sound');
  }
}
class Dog extends Animal{
  Dog(String name, int age) : super(name, age);
  @override
  void makeSound() {
    print('Dog : Woof Woof');
  }
}
class Cat extends Animal{
  Cat(String name, int age) : super(name, age);
  @override
  void makeSound() {
    print('Cat : Meow Meow');
  }
}
class Bird extends Animal{
  Bird(String name, int age) : super(name, age);
  @override
  void makeSound() {
    print('Bird : Tweet Tweet');
  }
}
class student {
  String _name;
  double _grade;
  String _studentId;

  student(this._name, this._grade, this._studentId);

  String get name => _name;
  double get grade => _grade;
  String get studentId => _studentId;

  set name(String name) => _name = name;
  set grade(double grade) => _grade = grade;
  void setgrade(double newgrade) {
    if (newgrade < 0 || newgrade > 100) {
      print('ERROR :The grade must be between 0 and 100');
    } else {
      _grade = newgrade;
    }
  }
  void displaydetails() {
    print('Name: ${_name}');
    print('Grade: ${_grade}');
    print('Student ID: ${_studentId}');
  }
}

class Employees {
  String _name;
  String _employeeId;
  double _salary;

  Employees(this._name, this._employeeId, this._salary);

  double get salary => _salary;
  String get name => _name;
  String get employeeId => _employeeId;

  set salary(double salary) => _salary = salary;
  void setSalary(double newsalary) {
if (newsalary<0) 
{
  print('Salary cannot be negative');
}
else {
  _salary = newsalary;
  
}
}

  void displayrole(){
    print('I am an employee');
  }

}
class Manager extends Employees {
  

  int _teamsSize;

  Manager(String name, String employeeId, double salary, this._teamsSize)
      : super(name, employeeId, salary);

  int get teamsSize => _teamsSize;

  @override
  void displayrole() {
    print('I am a manager ');
  }
}
class Developer extends Employees {
  String _programmingLanguage;

  Developer(String name, String employeeId, double salary, this._programmingLanguage)
      : super(name, employeeId, salary);

  String get programmingLanguage => _programmingLanguage;

  @override
  void displayrole() {
    print('I am a developer');
  }
}

void main() {

//-----------task-1
  BankAccount account = BankAccount('Ahmed', '12345', 1000);
  account.deposit(500);
  account.withdraw(200);
  print('${account.accountHolder}: ${account.balance}'); 
//------------task-2
  Employee employee = Employee('Ahmed', 'E001', 5000,'IT');
  employee.displayInfo();
  employee.increaseSalary(1000);
  print('Updated Salary: ${employee.salary}');
//------------task-3
  Dog dog = Dog('woo', 3);
  Cat cat = Cat('pinny', 2);
  Bird bird = Bird('Tweety', 1);

  dog.eat();
  dog.makeSound();

  cat.eat();
  cat.makeSound();

  bird.eat();
  bird.makeSound();
//-------------task-4
student student1 = student('Ahmed', 85, 'S001');
  student1.displaydetails();
  student1.setgrade(90);
  print('Updated Grade: ${student1.grade}');
  //-------------task-5
  Employees employee1 = Employees('Ahmed', 'E001', 5000);
  employee1.displayrole();
  Manager manager = Manager('Ahmed', 'M001', 8000, 5);
  manager.displayrole();
  Developer developer1 = Developer('Mohammed', 'D001', 6000, 'Python');
  developer1.displayrole();
  Developer developer2 = Developer('Ali', 'D002', 7000, 'Java');
  developer2.displayrole();
}
