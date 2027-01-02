enum TrafficLight {
    case red
    case yellow
    case green
}

let currentLight: TrafficLight = .red

switch currentLight {
case .red:
    print("Stop")
case .yellow:
    print("Slow down")
case .green:
    print("Go")
}

// Ways to Write Enum Cases
// one per line: Most readable — preferred for three or more cases
enum Direction {
    case north
    case south
    case east
    case west
}

// comma-separated: Compact — works for small enums with related cases
enum Direction {
    case north, south, east, west
}

// type inference: Shorter dot syntax when the type is already known
var heading: Direction = .north
heading = .east  // no need to write Direction.east

// switch exhaustiveness: Swift requires every case to be handled
switch heading {
case .north: print("Going north")
case .south: print("Going south")
case .east: print("Going east")
case .west: print("Going west")
// No default needed — Swift knows all cases are covered
}

