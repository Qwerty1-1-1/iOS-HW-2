import Foundation

// task1
func calculateDiscount(price: Double, discountPercent: Double) -> Double {
    let discount = price * discountPercent / 100
    return price - discount
}

print("Task 1:")
print(calculateDiscount(price: 14990, discountPercent: 15))
print(calculateDiscount(price: 32990, discountPercent: 10))
print()


// task2
func isEven(number: Int) -> Bool {
    return number % 2 == 0
}

print("Task 2:")
print(isEven(number: 24))
print(isEven(number: 17))
print(isEven(number: 36))
print()


// task3
func findMaximum(a: Int, b: Int, c: Int) -> Int {
    var biggest = a

    if b > biggest {
        biggest = b
    }

    if c > biggest {
        biggest = c
    }

    return biggest
}

print("Task 3:")
print(findMaximum(a: 12, b: 27, c: 19))
print()


// task4
func convertToMinutes(hours: Int, minutes: Int) -> Int {
    return hours * 60 + minutes
}

print("Task 4:")
print(convertToMinutes(hours: 2, minutes: 30))
print()


// task5
func calculateBMI(weight: Double, height: Double) -> Double {
    return weight / (height * height)
}

print("Task 5:")
let bmi = calculateBMI(weight: 85, height: 1.80)
print(bmi)
print()


// task6
print("Task 6:")
var favoriteMovie: String? = "Брат"

if let movie = favoriteMovie {
    print("Favorite movie:", movie)
} else {
    print("No favorite movie")
}

favoriteMovie = nil

if let movie = favoriteMovie {
    print("Favorite movie:", movie)
} else {
    print("No favorite movie")
}
print()


// task7
print("Task 7:")
var examScore: Int? = nil
let finalScore = examScore ?? 0
print("Final score:", finalScore)
print()


// task8
func printCity(city: String?) {
    guard let cityName = city else {
        print("City is unknown")
        return
    }

    print("City:", cityName)
}

print("Task 8:")
printCity(city: "Алматы")
printCity(city: nil)
print()


// task9
print("Task 9:")
var firstName: String? = "Айбек"
var lastName: String? = nil

let fullName = (firstName ?? "Unknown") + " " + (lastName ?? "Unknown")
print(fullName)
print()


// task10
struct Book {
    var title: String
    var author: String
    var pages: Int
}

print("Task 10:")
let book1 = Book(title: "Капитанская дочка", author: "Александр Пушкин", pages: 160)
let book2 = Book(title: "Герой нашего времени", author: "Михаил Лермонтов", pages: 224)

print(book1.title, "-", book1.author, "-", book1.pages, "pages")
print(book2.title, "-", book2.author, "-", book2.pages, "pages")
print()


// task11
struct Circle {
    var radius: Double

    func calculateArea() -> Double {
        return 3.14 * radius * radius
    }
}

print("Task 11:")
let circle = Circle(radius: 7)
print("Area:", circle.calculateArea())
print()


// task12
struct Temperature {
    var celsius: Double

    func toFahrenheit() -> Double {
        return (celsius * 9 / 5) + 32
    }
}

print("Task 12:")
let temperature = Temperature(celsius: 18)
print("Fahrenheit:", temperature.toFahrenheit())
print()


// task13
struct Laptop {
    var brand: String
    var model: String
    var price: Double

    init(brand: String, model: String, price: Double) {
        self.brand = brand
        self.model = model
        self.price = price
    }

    func showDetails() {
        print("Brand:", brand)
        print("Model:", model)
        print("Price:", price)
    }
}

print("Task 13:")
let laptop = Laptop(brand: "Lenovo", model: "IdeaPad 3", price: 259990)
laptop.showDetails()
print()


// task14
struct Counter {
    var value: Int

    mutating func increase() {
        value += 1
    }
}

print("Task 14:")
var counter = Counter(value: 0)
counter.increase()
counter.increase()
counter.increase()
print("Final value:", counter.value)
print()


// task15
struct Movie {
    var title: String
    var rating: Double
    var director: String?

    func showInfo() {
        print("Title:", title)
        print("Rating:", rating)
        print("Director:", director ?? "Unknown director")
    }
}

print("Task 15:")
let movie = Movie(title: "Остров", rating: 7.9, director: nil)
movie.showInfo()
print()


// task16
class Animal {
    var name: String
    var age: Int

    init(name: String, age: Int) {
        self.name = name
        self.age = age
    }

    func makeSound() {
        print("\(name) makes a sound")
    }
}

print("Task 16:")
let animal = Animal(name: "Акжол", age: 4)
animal.makeSound()
print()


// task17
class Employee {
    var name: String
    var monthlySalary: Double
    var monthsWorked: Int

    init(name: String, monthlySalary: Double, monthsWorked: Int) {
        self.name = name
        self.monthlySalary = monthlySalary
        self.monthsWorked = monthsWorked
    }

    func calculateTotalSalary() -> Double {
        return monthlySalary * Double(monthsWorked)
    }
}

print("Task 17:")
let employee = Employee(name: "Данияр", monthlySalary: 280000, monthsWorked: 5)
print("Total salary:", employee.calculateTotalSalary())
print()


// task18
class ShoppingCart {
    var totalPrice: Double = 0

    func addItem(price: Double) {
        totalPrice += price
    }

    func removeItem(price: Double) {
        totalPrice -= price
    }
}

print("Task 18:")
let cart = ShoppingCart()
cart.addItem(price: 850)
cart.addItem(price: 1290)
cart.removeItem(price: 850)
print("Total price:", cart.totalPrice)
print()


// task19
struct GamePlayer {
    var username: String
    var level: Int
    var highScore: Int?

    init(username: String, level: Int, highScore: Int? = nil) {
        self.username = username
        self.level = level
        self.highScore = highScore
    }

    func getHighScore() -> Int {
        return highScore ?? 0
    }
}

print("Task 19:")
let player1 = GamePlayer(username: "Raiymbek", level: 7, highScore: 3450)
let player2 = GamePlayer(username: "Алихан", level: 2)

print(player1.username, "high score:", player1.getHighScore())
print(player2.username, "high score:", player2.getHighScore())
print()


// task20
struct PointStruct {
    var x: Int
}

class PointClass {
    var x: Int

    init(x: Int) {
        self.x = x
    }
}

print("Task 20:")

var structPoint1 = PointStruct(x: 15)
var structPoint2 = structPoint1
structPoint2.x = 35

print("Struct first value:", structPoint1.x)
print("Struct second value:", structPoint2.x)

let classPoint1 = PointClass(x: 15)
let classPoint2 = classPoint1
classPoint2.x = 35

print("Class first value:", classPoint1.x)
print("Class second value:", classPoint2.x)
