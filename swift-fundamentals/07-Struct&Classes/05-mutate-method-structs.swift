struct StepCounter {
    var steps: Int = 0
    var goal: Int = 10_000

    // Regular method — reads data, does not change anything
    func progressMessage() -> String {
        "\(steps) of \(goal) steps"
    }

    // mutating — this method is allowed to modify properties
    mutating func addSteps(_ count: Int) {
        steps += count  // modifies the steps property
    }

    // mutating — can change multiple properties
    mutating func reset() {
        steps = 0  // resets steps back to zero
    }

    // computed property — reads goal but does not change anything, so not mutating
    var isGoalReached: Bool {
        steps >= goal
    }
}

var counter = StepCounter()  // must be var — we plan to mutate it
counter.addSteps(3_500)
counter.addSteps(4_200)
print(counter.progressMessage())
print(counter.isGoalReached)
counter.addSteps(3_000)
print(counter.isGoalReached)
print(counter.steps)
counter.reset()
print(counter.steps)

// mutating with self reassignment: A mutating method can replace the entire instance with a new one
struct TrafficLight {
    var color: String

    mutating func next() {
        switch color {
        case "red": color = "green"
        case "green": color = "yellow"
        default: color = "red"
        }
    }
}

var light = TrafficLight(color: "red")
light.next()
print(light.color)
light.next()
print(light.color)
light.next()
print(light.color)


// let vs var with mutating: Swift enforces mutating restrictions at the call site
struct Counter {
    var count: Int = 0
    mutating func increment() { count += 1}
}

var mutableCounter = Counter()
mutableCounter.increment()  //fine — mutableCounter is var
print(mutableCounter.count) // 1

let fixedCounter = Counter()
fixedCounter.increment() // error — cannot mutate a let constant
