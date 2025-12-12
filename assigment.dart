//Book Class
class book {
  String title;
  String author;
  int price;
  book(this.title, this.author, this.price);

  int discountedPrice(double discountPercent) {
    return price - (price * discountPercent ~/ 100);
  }
}

//Employee Class with Inheritance
class employee {
  String name;
  int salary;
  employee(this.name, this.salary);
    void displayInfo() {
        print("Employee Name: $name,\nSalary: $salary");
    }
}
//Manager Subclass
class manager extends employee {
  String department;
  manager(String name, int salary, this.department) : super(name, salary);
    @override
  void displayInfo() {
    super.displayInfo();
    print("Department: $department");
  }
}
//Developer Subclass
class developer extends employee {
  String programmingLanguage;
  developer(String name, int salary, this.programmingLanguage)
    : super(name, salary);
    @override
  void displayInfo() {
    super.displayInfo();
    print("Programming Language: $programmingLanguage \n");
  }
}
//abstract class Appliance

abstract class Appliance {
  void turnOn();
  void turnOff();
}
//Fan subclass
class Fan extends Appliance {
  @override
  void turnOn() {
    print("Fan is now running");
  }

  @override
  void turnOff() {
    print("Fan is now stopped");
  }
}
//Light subclass
class Light extends Appliance{
    @override
    void turnOn(){
        print("Light is switched on");
    }
    @override
    void turnOff(){
        print("Light is switched off");
    }
}

void main() {
  book flutterInAction = book("Flutter in Action:", "Eric Windmill ", 300);
  print("""
Title: ${flutterInAction.title}
Author: ${flutterInAction.author}
Original Price: \$${flutterInAction.price}
Discounted Price (10% off): \$${flutterInAction.discountedPrice(10)}
""");

  book masteringFlutter = book("Mastering Flutter:", "Kevin Moore", 400);
  print("""
Title: ${masteringFlutter.title}
Author: ${masteringFlutter.author}
Original Price: \$${masteringFlutter.price}
Discounted Price (15% off): \$${masteringFlutter.discountedPrice(15)}
""");

  var mgr = manager("Mb.Zohirul Islam", 100000, "IT");
  mgr.displayInfo();
  var dev = developer("Md.Sujon", 40000, "Dart");
  dev.displayInfo();

    Appliance fan = Fan();
    fan.turnOn();
    fan.turnOff();
    Appliance light = Light();
    light.turnOn();
    light.turnOff();
    




}
