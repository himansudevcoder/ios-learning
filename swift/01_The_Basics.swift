//
//  01_The_Basics.swift

// Contant & Variable
// 1. What is a variable ?
// Named box that stores some information, & its value can change.

var waterIntake = 1200
waterIntake = 1500

// var - this value is allowed to change.

//🏥 Real HealthTech example
// Hydration App

// At 9 AM:
var waterIntake = 500
// User drinks 300 ml:
waterIntake = 800
//Another 300 ml:
waterIntake = 1100

// So a variable is appropriate because the value changes throughout the day.

// 2. What is a constant ?
// named box, but once you give it a value, you cannot change it.
let dailyWaterGoal = 2000
// 📦 dailyWaterGoal contains 2000 and should not be changed.

//if try
//dailyWaterGoal = 2500 // throw an error

// 🏥 Real HealthTech example
// patient's prescribed daily water target:
let prescribedWaterGoal = 2000
// This value shouldn't change
var waterConsumed = 800

//let → 🔒 Can't change
//var → 🔓 Can change

// 3. let vs var
let userName = "Himansu"
var waterConsumed = 1000
// The user's name isn't expected to change during this particular example, so we use let.
// Water consumption changes as the user drinks water, so we use var.

// 4. Swift can figure out the type
let dailyWaterGoal = 2000 // it is an integer
let patientName = "Alex" // it is a String
let temperature: Double = 36.7 // floating-point number

// 5. A small real HealthTech example
let patientName = "Prashant"
let dailyStepGoal = 10000

var stepsToday = 4200
var waterConsumed = 1200

// then
stepsToday = 5200
waterConsumed = 1500
// Values have changed but dailyStepGoal remains 10,000

// 6. Why does Swift care whether you use let or var ?
// Programming habit

var patientName = "Himansu"
// But you never intend to change the patient's name.
// You could instead write:
let patientName = "Himansu"
// If you want patientName always be that name and cannot be change in future.


//🏥 One complete example

let patientName = "Rahul"
let dailyStepGoal = 10000

var stepsToday = 4200
var waterConsumed = 1200

stepsToday = 5200
waterConsumed = 1500

//Health App
//   │
//┌──────────────┴──────────────┐
//↓                             ↓
//CONSTANTS                     VARIABLES
//🔒                              🔓
//│                              │
//Patient ID                    Patient name
//App version                   Steps today
//Fixed limit                   Water consumed
//                              Heart rate
//                              Sleep duration


