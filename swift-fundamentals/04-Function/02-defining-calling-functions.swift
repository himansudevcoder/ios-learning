//func sayHello() {
//    print("Hello! welcome to the app.")
//}
//
//sayHello()
//sayHello()
//sayHello()

// func name(): Basic function — no input, no output
//func showWelcomeMessage() {
//    print("Welcome!")
//    print("Tap anywhere to get started.")
//}
//
//showWelcomeMessage()


//Calling multiple times
//One definition, many calls

//func drawSeparator() {
//    print("---------")
//}
//
//print("Section One")
//drawSeparator()
//print("Section Two")
//drawSeparator()
//print("Section Three")
//drawSeparator()

// Function calling a function: Functions can call other functions inside their body
func printTitle() {
    print("My App!")
}

func launchScreen() {
    printTitle()
    print("Loading...")
}

launchScreen()
