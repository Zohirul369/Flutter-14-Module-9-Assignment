class book {
  String title;
  String author;
  int price;
  book(this.title, this.author, this.price);

  int discountedPrice(double discountPercent) {
    return price - (price * discountPercent ~/ 100);
  }
}

class employee {
  String name;
  int salary;
  employee(this.name, this.salary);
}

class manager extends employee {
  String department;
  manager(String name, int salary, this.department) : super(name, salary);

  void displayInfo() {
    print("Manager Name: $name, Salary: $salary, Department: $department");
  }
}

class developer extends employee {
  String programmingLanguage;
  developer(String name, int salary, this.programmingLanguage)
    : super(name, salary);
  void displayInfo() {
    print(
      "Developer Name: $name, Salary: $salary, Programming Language: $programmingLanguage",
    );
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
  var dev = developer("Md.Sujon", 50000, "Dart");
  dev.displayInfo();
}
