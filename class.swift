import Foundation

// task1
func task1() {
    class Rectangle {
        var width: Double
        var height: Double

        init(width: Double, height: Double) {
            self.width = width
            self.height = height
        }

        func area() -> Double {
            return width * height
        }
    }

    print("Task 1")
    let rectangle1 = Rectangle(width: 6, height: 4.5)
    let rectangle2 = Rectangle(width: 3.5, height: 2)

    print("First rectangle area:", rectangle1.area())
    print("Second rectangle area:", rectangle2.area())
    print()
}


// task2
func task2() {
    class Book {
        var title: String
        var author: String
        var year: Int

        init(title: String, author: String, year: Int) {
            self.title = title
            self.author = author
            self.year = year
        }

        func showInfo() {
            print("Title:", title)
            print("Author:", author)
            print("Year:", year)
        }
    }

    print("Task 2")
    let book1 = Book(title: "Преступление и наказание", author: "Фёдор Достоевский", year: 1866)
    let book2 = Book(title: "Отцы и дети", author: "Иван Тургенев", year: 1862)

    book1.showInfo()
    print()
    book2.showInfo()
    print()
}


// task3
func task3() {
    class Car {
        var brand: String
        var model: String
        var year: Int

        init(brand: String, model: String, year: Int) {
            self.brand = brand
            self.model = model
            self.year = year
        }

        func showInfo() {
            print("\(brand) \(model), \(year)")
        }
    }

    print("Task 3")
    let car1 = Car(brand: "Toyota", model: "Camry", year: 2020)
    let car2 = Car(brand: "BMW", model: "X3", year: 2018)

    car1.showInfo()
    car2.showInfo()
    print()
}


// task4
func task4() {
    class Student {
        var name: String
        var age: Int
        var averageGrade: Double

        init(name: String, age: Int, averageGrade: Double) {
            self.name = name
            self.age = age
            self.averageGrade = averageGrade
        }

        func isExcellentStudent() -> Bool {
            return averageGrade > 4.5
        }
    }

    print("Task 4")
    let student1 = Student(name: "Алихан", age: 19, averageGrade: 4.8)
    let student2 = Student(name: "Нурсултан", age: 20, averageGrade: 4.2)

    print(student1.name, "excellent student:", student1.isExcellentStudent())
    print(student2.name, "excellent student:", student2.isExcellentStudent())
    print()
}


// task5
func task5() {
    class BankAccount {
        var accountNumber: String
        var balance: Double

        init(accountNumber: String, balance: Double) {
            self.accountNumber = accountNumber
            self.balance = balance
        }

        func deposit(amount: Double) {
            balance += amount
        }

        func withdraw(amount: Double) {
            balance -= amount
        }
    }

    print("Task 5")
    let account = BankAccount(accountNumber: "KZ024", balance: 85000)

    account.deposit(amount: 15000)
    print("After deposit:", account.balance)

    account.withdraw(amount: 12000)
    print("After withdrawal:", account.balance)
    print()
}


// task6
func task6() {
    class BankAccount {
        private var balance: Double = 0

        func deposit(amount: Double) {
            if amount > 0 {
                balance += amount
            }
        }

        func withdraw(amount: Double) {
            if amount <= balance {
                balance -= amount
                print("Withdrawal successful")
            } else {
                print("Not enough money")
            }
        }

        func getBalance() -> Double {
            return balance
        }
    }

    print("Task 6")
    let account = BankAccount()

    account.deposit(amount: 45000)
    account.withdraw(amount: 18000)
    print("Balance:", account.getBalance())

    account.withdraw(amount: 45000)
    print()
}


// task7
func task7() {
    class Student {
        private var name: String = ""
        private var age: Int = 0
        private var averageGrade: Double = 0

        func setName(_ newName: String) {
            name = newName
        }

        func getName() -> String {
            return name
        }

        func setAge(_ newAge: Int) {
            if newAge > 0 {
                age = newAge
            }
        }

        func getAge() -> Int {
            return age
        }

        func setAverageGrade(_ grade: Double) {
            if grade >= 0 && grade <= 5 {
                averageGrade = grade
            } else {
                print("Grade must be from 0 to 5")
            }
        }

        func getAverageGrade() -> Double {
            return averageGrade
        }
    }

    print("Task 7")
    let student = Student()

    student.setName("Raiymbek")
    student.setAge(19)
    student.setAverageGrade(4.7)

    print("Name:", student.getName())
    print("Age:", student.getAge())
    print("Average grade:", student.getAverageGrade())

    student.setAverageGrade(6)
    print()
}


// task8
func task8() {
    class Phone {
        private var phoneNumber: String = ""

        func setPhoneNumber(_ number: String) {
            let digits = String(number.dropFirst())

            if number.hasPrefix("+") &&
                digits.count == 11 &&
                digits.allSatisfy({ $0.isNumber }) {
                phoneNumber = number
            } else {
                print("Invalid phone number")
            }
        }

        func getPhoneNumber() -> String {
            return phoneNumber
        }
    }

    print("Task 8")
    let phone = Phone()

    phone.setPhoneNumber("+77054834547")
    print("Phone number:", phone.getPhoneNumber())

    phone.setPhoneNumber("123")
    print()
}


// task9
func task9() {
    class Book {
        private var title: String = ""

        func setTitle(_ newTitle: String) {
            if newTitle.count > 3 {
                title = newTitle
            } else {
                print("Title is too short")
            }
        }

        func getTitle() -> String {
            return title
        }
    }

    print("Task 9")
    let book = Book()

    book.setTitle("Муму")
    print("Book title:", book.getTitle())

    book.setTitle("Я")
    print()
}


// task10
func task10() {
    class Car {
        private var brand: String = ""
        private var model: String = ""

        func setBrand(_ newBrand: String) {
            brand = newBrand
        }

        func getBrand() -> String {
            return brand
        }

        func setModel(_ newModel: String) {
            if brand == "Toyota" {
                model = newModel
            } else {
                print("Model can be set only for Toyota")
            }
        }

        func getModel() -> String {
            return model
        }
    }

    print("Task 10")
    let car = Car()

    car.setBrand("Toyota")
    car.setModel("Camry")

    print("Brand:", car.getBrand())
    print("Model:", car.getModel())

    let secondCar = Car()
    secondCar.setBrand("BMW")
    secondCar.setModel("X3")
    print()
}


// task11
func task11() {
    class Figure {
        func calculateArea() -> Double {
            return 0
        }
    }

    class Square: Figure {
        var side: Double

        init(side: Double) {
            self.side = side
        }

        override func calculateArea() -> Double {
            return side * side
        }
    }

    class Rectangle: Figure {
        var width: Double
        var height: Double

        init(width: Double, height: Double) {
            self.width = width
            self.height = height
        }

        override func calculateArea() -> Double {
            return width * height
        }
    }

    class Triangle: Figure {
        var base: Double
        var height: Double

        init(base: Double, height: Double) {
            self.base = base
            self.height = height
        }

        override func calculateArea() -> Double {
            return base * height / 2
        }
    }

    print("Task 11")
    let square = Square(side: 6)
    let rectangle = Rectangle(width: 7, height: 3)
    let triangle = Triangle(base: 8, height: 5)

    print("Square area:", square.calculateArea())
    print("Rectangle area:", rectangle.calculateArea())
    print("Triangle area:", triangle.calculateArea())
    print()
}


// task12
func task12() {
    class Vehicle {
        func move() {
            print("Vehicle is moving")
        }
    }

    class Car: Vehicle {
        override func move() {
            print("Car moves on four wheels")
        }
    }

    class Bicycle: Vehicle {
        override func move() {
            print("Bicycle moves using pedals")
        }
    }

    class Motorcycle: Vehicle {
        override func move() {
            print("Motorcycle moves on two wheels")
        }
    }

    print("Task 12")
    let car = Car()
    let bicycle = Bicycle()
    let motorcycle = Motorcycle()

    car.move()
    bicycle.move()
    motorcycle.move()
    print()
}


// task13
func task13() {
    class Animal {
        func makeSound() {
            print("Animal makes a sound")
        }
    }

    class Cat: Animal {
        override func makeSound() {
            print("Cat says meow")
        }
    }

    class Dog: Animal {
        override func makeSound() {
            print("Dog says woof")
        }
    }

    class Lion: Animal {
        override func makeSound() {
            print("Lion roars")
        }
    }

    print("Task 13")
    let cat = Cat()
    let dog = Dog()
    let lion = Lion()

    cat.makeSound()
    dog.makeSound()
    lion.makeSound()
    print()
}


// task14
func task14() {
    class Fruit {
        func eat() {
            print("Fruit was eaten")
        }
    }

    class Apple: Fruit {
        override func eat() {
            print("Apple was eaten")
        }
    }

    class Pear: Fruit {
        override func eat() {
            print("Pear was eaten")
        }
    }

    class Orange: Fruit {
        override func eat() {
            print("Orange was eaten")
        }
    }

    print("Task 14")
    let apple = Apple()
    let pear = Pear()
    let orange = Orange()

    apple.eat()
    pear.eat()
    orange.eat()
    print()
}


// task15
func task15() {
    class Figure {
        func draw() {
            print("Drawing a figure")
        }
    }

    class Circle: Figure {
        override func draw() {
            print("Drawing a circle")
        }
    }

    class Square: Figure {
        override func draw() {
            print("Drawing a square")
        }
    }

    class Triangle: Figure {
        override func draw() {
            print("Drawing a triangle")
        }
    }

    print("Task 15")
    let circle = Circle()
    let square = Square()
    let triangle = Triangle()

    circle.draw()
    square.draw()
    triangle.draw()
    print()
}


// task16
func task16() {
    class Book {
        var title: String
        var author: String

        init(title: String, author: String) {
            self.title = title
            self.author = author
        }
    }

    class Library {
        var catalog: [Book] = []

        func addBook(_ book: Book) {
            catalog.append(book)
        }

        func removeBook(title: String) {
            catalog.removeAll { $0.title == title }
        }

        func search(text: String) {
            var found = false

            for book in catalog {
                if book.title.lowercased().contains(text.lowercased()) ||
                    book.author.lowercased().contains(text.lowercased()) {
                    print(book.title, "-", book.author)
                    found = true
                }
            }

            if !found {
                print("Book not found")
            }
        }
    }

    print("Task 16")
    let library = Library()

    library.addBook(Book(title: "Преступление и наказание", author: "Фёдор Достоевский"))
    library.addBook(Book(title: "Отцы и дети", author: "Иван Тургенев"))
    library.addBook(Book(title: "Идиот", author: "Фёдор Достоевский"))

    print("Search result:")
    library.search(text: "Достоевский")

    library.removeBook(title: "Преступление и наказание")
    print("Books after removing Crime and Punishment:", library.catalog.count)
    print()
}


// task17
func task17() {
    class Task {
        var name: String
        var description: String
        var status: String

        init(name: String, description: String, status: String) {
            self.name = name
            self.description = description
            self.status = status
        }

        func changeStatus(_ newStatus: String) {
            status = newStatus
        }

        func showInfo() {
            print("Name:", name)
            print("Description:", description)
            print("Status:", status)
        }
    }

    print("Task 17")
    let firstTask = Task(
        name: "Подготовка к экзамену",
        description: "Решить задачи по Swift",
        status: "In progress"
    )

    firstTask.showInfo()
    firstTask.changeStatus("Completed")
    print("New status:", firstTask.status)
    print()
}


// task18
func task18() {
    class Product {
        var name: String
        var price: Double
        var quantity: Int
        var category: String

        init(name: String, price: Double, quantity: Int, category: String) {
            self.name = name
            self.price = price
            self.quantity = quantity
            self.category = category
        }
    }

    class Store {
        var inventory: [Product] = []

        func addProduct(_ product: Product) {
            inventory.append(product)
        }

        func removeProduct(name: String) {
            inventory.removeAll { $0.name == name }
        }

        func search(text: String) {
            var found = false

            for product in inventory {
                if product.name.lowercased().contains(text.lowercased()) ||
                    product.category.lowercased().contains(text.lowercased()) {
                    print(
                        product.name,
                        "- price:",
                        product.price,
                        "- quantity:",
                        product.quantity
                    )
                    found = true
                }
            }

            if !found {
                print("Product not found")
            }
        }
    }

    print("Task 18")
    let store = Store()

    store.addProduct(
        Product(name: "Samsung Galaxy A55", price: 189990, quantity: 8, category: "Phones")
    )
    store.addProduct(
        Product(name: "Lenovo IdeaPad", price: 259990, quantity: 4, category: "Laptops")
    )

    store.search(text: "Phones")
    store.removeProduct(name: "Samsung Galaxy A55")

    print("Products left:", store.inventory.count)
    print()
}


// task19
func task19() {
    class Account {
        var number: String
        var balance: Double

        init(number: String, balance: Double = 0) {
            self.number = number
            self.balance = balance
        }
    }

    class Client {
        var name: String
        var account: Account?

        init(name: String) {
            self.name = name
        }
    }

    class Bank {
        var clients: [Client] = []

        func addClient(_ client: Client) {
            clients.append(client)
        }

        func openAccount(for client: Client, number: String, balance: Double) {
            client.account = Account(number: number, balance: balance)
        }

        func closeAccount(for client: Client) {
            client.account = nil
        }

        func transfer(from sender: Client, to receiver: Client, amount: Double) {
            guard let senderAccount = sender.account,
                  let receiverAccount = receiver.account else {
                print("One of the clients does not have an account")
                return
            }

            if amount <= 0 {
                print("Invalid amount")
                return
            }

            if senderAccount.balance >= amount {
                senderAccount.balance -= amount
                receiverAccount.balance += amount
                print("Transfer completed")
            } else {
                print("Not enough money")
            }
        }
    }

    print("Task 19")
    let bank = Bank()

    let client1 = Client(name: "Алихан")
    let client2 = Client(name: "Нурсултан")

    bank.addClient(client1)
    bank.addClient(client2)

    bank.openAccount(for: client1, number: "024", balance: 85000)
    bank.openAccount(for: client2, number: "025", balance: 32000)

    bank.transfer(from: client1, to: client2, amount: 15000)

    print("Алихан balance:", client1.account?.balance ?? 0)
    print("Нурсултан balance:", client2.account?.balance ?? 0)

    bank.closeAccount(for: client2)
    print()
}


// task20
func task20() {
    class Player {
        var name: String
        var score: Int

        init(name: String, score: Int) {
            self.name = name
            self.score = score
        }
    }

    class Game {
        var players: [Player] = []

        func addPlayer(_ player: Player) {
            players.append(player)
        }

        func removePlayer(name: String) {
            players.removeAll { $0.name == name }
        }

        func findWinner() -> Player? {
            if players.isEmpty {
                return nil
            }

            var winner = players[0]

            for player in players {
                if player.score > winner.score {
                    winner = player
                }
            }

            return winner
        }
    }

    print("Task 20")
    let game = Game()

    game.addPlayer(Player(name: "Алихан", score: 75))
    game.addPlayer(Player(name: "Арман", score: 110))
    game.addPlayer(Player(name: "Айгерим", score: 90))

    if let winner = game.findWinner() {
        print("Winner:", winner.name)
        print("Score:", winner.score)
    }

    game.removePlayer(name: "Алихан")
    print()
}


task1()
task2()
task3()
task4()
task5()
task6()
task7()
task8()
task9()
task10()
task11()
task12()
task13()
task14()
task15()
task16()
task17()
task18()
task19()
task20()
