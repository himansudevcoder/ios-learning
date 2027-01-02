enum Planet: Int {
    case mercury = 1, venus, earth, mars

    // Computed property
    var distanceFromSunDescription: String {
        switch self {
        case .mercury: return "Closest to the sun"
        case .venus: return "Second from the sun"
        case .earth: return "Third from the sun"
        case .mars: return "Fourth from the sun"
        }
    }
    // Method
    func hasLiquidWater() -> Bool {
        return self == .earth
    }
}

let home = Planet.earth
print(home.distanceFromSunDescription)
print(home.hasLiquidWater())

// Method and Property Patterns
// computed property: Expose information about each case as a property
enum Season {
    case spring, summer, autumn, winter

    var emoji: String {
        switch self {
        case .spring: return "🌸"
        case .summer: return "☀️"
        case .autumn: return "🍂"
        case .winter: return "❄️"
        }
    }
}

print(Season.summer.emoji)  // ☀️


// method with parameter: Methods can accept parameters just like struct methods
enum Discount {
    case none
    case percentage(Double)
    case fixed(Double)

    func apply(to price: Double) -> Double {
        switch self {
        case .none:               return price
        case .percentage(let pct): return price * (1 - pct)
        case .fixed(let amount):  return price - amount
        }
    }
}

let sale = Discount.percentage(0.2)  // 20% off
print(sale.apply(to: 100.0))        // 80.0


// mutating method: Methods that change the case must be marked mutating
enum TrafficLight {
    case red, yellow, green

    mutating func next() {
        switch self {
        case .red:    self = .green
        case .green:  self = .yellow
        case .yellow: self = .red
        }
    }
}

var light = TrafficLight.red
light.next()
print(light)  // green

