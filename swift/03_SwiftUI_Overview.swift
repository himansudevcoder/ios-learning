// 1. View
struct HealthCard: View {
    var body: some view {
        Text("Heart Rate: 72")
    }
}

// Understand struct, View, body

// 2. some view - will see everywhere
var body: somve view
// returns a SwiftUI view.

// 3. Text
Text("Heart Rate")
Text("72 BPM")
    .font(.title)
    .bold()

// 4. VStack = vartical layout
VStack {
    Text("Heart Rate")
    Text("72 BPM")
}

// VStack -> vertical
// HStack -> horizontal
// ZStack -> layered
// extremely imp

//5. HStack
HStack {
    Text("❤️")
    Text("72 BPM")
}

// Think display: flex, flex-direction: row

// 6. ZStack
ZStack {
    RoundedRectangle(cornerRadius: 20)
    Text("72 BPM")
}

// Think put things on top of each other

// 7. Spacer
HStack {
    Text("Heart Rate")
    Spacer()
    Text("72 BPM")
}

// Think roughly: flex: 1 very useful

// 8. Padding & frames
Text("72 BPM")
    .padding()
    .frame(maxWidth: .infinity)
// Know padding(), frame(), background(), cornerRadius(), overlay()
// that's enough initially

// 9. Color and backgrounds
Text("Health")
    .padding()
    .background(.blue)

or

    .background(Color(.systemBackground))
// Health apps often need light/dark mode


// 10. Images and SF Symbols
Image(systemName: "heart.fill")
// for HealthTech app
Image(systemName: "figure.walk")
Image(systemName: "drop.fill")
Image(systemName: "bed.double.fill")
Image(systemName: "heart.fill")


// 11. Buttons
Button("Drink 250 ml") {
    print("Water addes")
}


// 12. @State - the most important concept
@State private var water = 0
Button("Drink 250 ml") {
    water += 250
}

Text("\(water) ml")


// 13. String interpolation
Text("\(water) ml")

// 14. @Binding - parent own state
@State private var water = 1000

struct WaterButton: View {
    @Binding var water: Int
    
    var body: some view {
        Button("Drink") {
            water += 250
        }
    }
}

// 15. ForEach
// Swift
let metrics = [
    "Heart Rate",
    "Steps",
    "Sleep",
    "Water"
]

// SwiftUI
ForEach(metrics, id: \.self) {
    metric in Text(metric)
}

// 16. List
List {
    Text("Heart Rate")
    Text("Steps")
    Text("Sleep")
}

// 17. ScrollView
ScrollView {
    VStack{
        // health data
    }
}

// 18. LazyVStack - for longer lists
ScrollView {
    LazyVStack {
        ForEach(metrics, id: \.self) {
            metric in Text(metric)
        }
    }
}

// 19. Navigation
NavigationStack {
    NavigationLink("Heart Rate") {
        HeartRateView()
    }
}

// 20. TabView
TabView {
    HomeView()
        .tabItem{
            Label("Home", systemImage: "house")
        }
    
    HealthView()
        .tabItem{
            Label("Health", systemImage: "heart")
        }
    
    ProfileView()
        .tabItem {
            Label("Profile", systemImage: "person")
        }
}

// 21. TextField
@State private var weight = ""
TextField("Weight", text: $weight)

//$weight - that means passing binding

// 22. SecureField
SecureField("Password", text: $password)

// 23. Toggle - very useful in HealthTech
@State private var remindersEnabled = true

Toggle(
    "Water reminders",
    isOn: $remindersEnabled
)

// 24. Slider
Slider(value: $waterGoal, in: 1000...5000)
// represent
// 1 L -------- 5 L

//25. Picker
Picker("Unit", selection: $unit) {
    Text("kg".tag("kg"))
    Text("lb".tag("lb"))
}

// use it for
// kb / lb
// bm / ft
// male / female / ...

// 26. DatePicker - very common in HealthTech
DatePicker{
    "Date",
    selection: $selectedData
}
// Used for: Medication schedule, Sleep entry, Journal Entry, Appointment, Workout

// 27. Form - useful for settings & data entry.
Form {
    TextField("Name", text: $name)
    Toggle("Reminders", isOn: $reminders)
}

// think - native iOS settings/input screen.

// 28. .sheet() - very common for dashboard to modal screen

.sheet(isPresented: $showAddWater) {
    AddWaterView()
}

// 29. .alert() - for confirmation/errors
.alert("Delete Entry?", isPresented: $showAlert) {
    Button("Delete", role: .destructive) {
        deleteEntry()
    }
    Button("Cancel", role: .cancel) {}
}

// 30. Conditional UI
if water >= waterGoal {
    Text("Goal achieved")
} else {
    Text("Keep going")
}

if isLoading {
    ProgressView()
}

// 31. switch - perfect for HealthTech states.
switch status {
case .normal:
    Text("Everything looks normal")
    
case .warning:
    Text("keep an eye on this")

case .critical:
    Text("Seek appropriate medical attention")
}

// 32. @Observable / observable app state
// Once your app gets larger, don't put all your logic inside the view.

@Observable
class HealthViewModel {
    var heartRate = 72
    var steps = 8000
}

// your view observes the data and updates when it changes.
// "when this view becomes active, perform asynchronous work"

// 34. .onAppear - for simple lifecycle actions
    .onAppear{
        print("Dashbaord appeared")
    }

// 35. Reusable components
// instead of 1 giant screen
// create
// HealthMetricCard
// WaterProgressCard
// SleepCard
// HeartRateCard

struct HealthMetricCard: View {
    let title: String
    let value: String
    let icon: String
    
    var body: some View {
        VStack {
            Image(systemName: icon)
            Text(title)
            Text(value)
        }
    }
}

HealthMetricCard(
    title: "Heart Rate",
    value: "72 BPM",
    icon: "heart.fill"
)
