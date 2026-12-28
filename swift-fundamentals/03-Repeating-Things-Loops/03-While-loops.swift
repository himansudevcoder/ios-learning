//var coins = 0
//let price = 5
//
//while coins < price {
//    coins += 1
//    print("Coins inserted: \(coins)")
//}
//
//print("Vending!")


// While Loop Variations
// repeat-while: Always runs at least once before checking the condition
//var attempts = 0
//repeat {
//    attempts += 1
//    print("Attempt \(attempts)")
//} while attempts < 3


// while true: Run forever until you explicitly break out
//var number = 1
//while true { // condition is always true
//    print(number)
//    number *= 2 // double the number each time
//    if number  > 100 { // stop when number exceeds 100
//        break
//    }
//    
//}


// while with Bool variable: Use a flag to control the loop from anywhere inside it
var isRunning = true
var count = 0

while isRunning {
    count += 1
    print("Count: \(count)")
    if count == 4 {
        isRunning = false
    }
}
