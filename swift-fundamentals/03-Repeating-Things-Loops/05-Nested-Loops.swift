//for row in 1...3 {
//    for col in 1...3 {
//        print("\(row) X \(col) = \(row * col)")
//    }
//    print("---")
//}

//Practical Nested Loop Patterns
// Loop over a grid: Combine row and column to address every cell
//for row in 1...5 {
//    for seat in 1...8 {
//        print("Row \(row), Seat \(seat)")
//    }
//}


// Nested loop with break: Search a grid and stop when something is found
//let grid = [
//    [1, 2, 3],
//    [4, 5, 6],
//    [7, 8, 9]
//]
//
//searchLoop: for row in grid {
//    for value in row {
//        if value == 5 {
//            print("Found 5!")
//            break searchLoop
//        }
//    }
//}
//


// When Not to Use Nested Loops
// Pattern to avoid: Don't nest unnecessarily — sometimes one loop is enough

//let names = ["Alice", "Bob", "Charlie"]
//let greetings = ["Hi", "Hello", "Hey"]

//for name in names {
//    for greeting in greetings {
//        print("\(greeting), \(name)")
//    }
//}

//for name in names {
//    print("Hi, \(name)")
//}
