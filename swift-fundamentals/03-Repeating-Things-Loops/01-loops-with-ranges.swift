//for i in 1...5 {
//    print("Lap \(i)")
//}

// The Two Range Operators
// 1...10: Closed range — includes the last number
//for i in 1...10 {
//    print(i)
//}

// 1..<10: Half-open range — excludes the last number
//for i in 1..<10 {
//    print(i)
//}

// _ in range: When you don't need the loop variable

//for _ in 1...3 {
//    print("Hello!")
//}


// stride(from:to:by:): Count by custom steps — skip numbers or count down
for i in stride(from: 0, to: 11, by: 2) {
    print(i)
}
