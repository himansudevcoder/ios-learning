//var appName = "MyApp"              // Declared at the top level (global scope)
//
//func showAppName() {
//    print(appName)                  // Can access appName — it's in a wider scope
//    var localMessage = "Hello!"    // Only exists inside this function
//    print(localMessage)
//}
//
//showAppName()
//
//// print(localMessage)  ← This would be a compile error!
//// localMessage doesn't exist outside the function


//func functionOne() {
//    var secret = "I'm in function one"
//    print(secret)
//}
//
//
//func functionTwo() {
//    // print(secret)  ← Compile error — 'secret' doesn't exist here
//    var secret = "I'm in function two"
//    print(secret)
//}
//
//functionOne()
//functionTwo()


// Nested scope: if and for blocks create their own scope too
//func checkScore(score: Int) {
//    if score >= 80 {
//        let grade = "Pass" // 'grade' only exists inside this if block
//        print("Grade: \(grade)")
//    }
//    // print(grade)  ← Compile error — 'grade' is out of scope here
//    print("Score checked.")
//}
//
//checkScore(score: 90)



// Passing is not sharing: Passing a variable to a function gives it a copy, not access to the original

func doubleIt(_ number: Int) -> Int {
    let result = number * 2 // 'number' here is a local copy of whatever was passed in
    return result
}

var myNumber = 10
let doubled = doubleIt(myNumber)
print(myNumber)
print(doubled)
