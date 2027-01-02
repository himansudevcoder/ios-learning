import Foundation
enum ParcelStatus {
    case waitingToShip
    case inTransit(currentCity: String)
    case delivered(at: Date)
    case failed(reason: String)
}

let status = ParcelStatus.inTransit(currentCity: "Bhubaneswar")
//let status = ParcelStatus.delivered(at: .now)
//let status = ParcelStatus.failed(reason: "Road construction working")

switch status {
case .waitingToShip:
    print("Your parcel is being prepared.")
case .inTransit(let city):
    print("Your parcel is in \(city)")
case .delivered(let date):
    print("Delivered on \(date)")
case .failed(let reason):
    print("Delivery failed: \(reason)")
}


// Associated Value Patterns: A single case can carry more than one piece of data
enum Location {
    case coordinates(lat: Double, lon: Double)
    case cityName(String)
}

let loc = Location.coordinates(lat: 51.5, lon: -0.1)

switch loc {
case .coordinates(let lat, let lon):
    print("Lat: \(lat), Lon: \(lon)")
case .cityName(let name):
    print("City: \(name)")
}


// if case let: Match and extract a single case without a full switch
if case .inTransit(let city) = status {
    print("Currently in: \(city)")
}
// Only runs if status is the .inTransit case


// unlabelled values: Associated values don't require argument labels
enum Shape {
    case circle(Double) // radius
    case rectangle(Double, Double) // width, height
}

let s = Shape.circle(5.0)

switch s {
case .circle(let r):
    print("Area: \(3.14159 * r * r)")
case .rectangle(let w, let h):
    print("Area: \(w * h)")
}


// guard case let: Early exit if a specific case isn't matched
func handledDelivery(_ status: ParcelStatus) {
    guard case .delivered(let date) = status else {
        print("Not delivered yet")
        return
    }
    print("Delivered at \(date)")
}
