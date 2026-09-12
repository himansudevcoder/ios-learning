//
//  02_Overview.swift

// 80/20 swift
//1. let and var

let name = "Himansu"
var water = 2000

// let = cannot be reassigned
// var = can be reassigned
//enough initially.

//2. Types

let age: Int = 24
let weight: Double = 64.2
let isHealthy: Bool = true


// 3. Arrays
let symptoms = ["Cough", "Fever", "Headache"]
//symptoms[0]
print(symptoms[0])
print(symptoms.count)
print(symptoms.contains("Fever"))
print(symptoms.contains("illness"))

// 4. Dictionaries
let patient = ["name": "Himansu", "age": "28"]
// in real swift apps, you'll generally use structs instead.


// 5. if / else
let heartRate = 105

if heartRate > 100 {
    print("High heart rate")
} else {
    print("Normal range")
}

// 6. for
for symptom in symptoms {
    print(symptom)
}

// 7. Functions
func calculateBMI(weight: Double, height: Double) -> Double {
    return weight / (height * height)
}
// Understand func, parameters, return type, return that's enough initially.

// 8. Structs - very important

struct BloodPressure {
    let systolic: Int
    let diastolic: Int
    let date: Date
}

let reading = BloodPressure(systolic: 120, diastolic: 80, date: <#T##Date#>())
// Learn structs early.

// 9. Optionals - very imp

var heartRate: Int? = nil

if let heartRate = heartRate {
    print(heartRate)
}

//or

let rate = heartRate ?? 0

// If heartRate exists, use it. Otherwise use 0.
// learn ?, if let, guard let, ??

// 10. Enums
enum HealthStatus {
    case normal
    case elevated
    case critical
}

let status = HealthStatus.elevated

enum LoadingState {
    case idle
    case loading
    case success
    case failure
}

// will use heavily in SwiftUI.

// 11. Closures
let numbers = [1,2,3,4]
let doubled = numbers.map {
    number in number * 2
}

// Because know JS, closures will become easy.
// mainly understand {parameter in code}


// 12. map, filter, reduce
let healthReadings = readings.filter {
    $0 < 100
}

let values = readings.map {
    $0.value
}


// 13. Classes vs Structs
// struct -> value type
// class -> reference type

// 14. Protocols
protocol HealthDataProvider {
    func fetchHealthData()
}

// 15. Extensions
extension Double {
    var roundedValue: Double {
        rounded()
    }
}

// 16. async/await - v-imp
let data = try await fetchData()
// understand async, await, throws, try, do/catch

func fetchHealthData() async throws -> HealthData {
    // ...
}

do {
    let data = try await fetchHealthData()
} catch {
    print(error)
}

// 17. Date
// HealthTech = dates everywhere.
let today = Date()
// learn Calender, DateFormatter, DateComponents eventually



