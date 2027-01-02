struct AppUser {
    var username: String
    var email: String
    var isPremium: Bool
    var joinMessage: String
    
    // Custom initializer — we control what parameters are required
    init(username: String, email: String) {
        self.username = username  // self.username = the property, username = the parameter
        self.email = email
        self.isPremium = false // default value — new users are never premium
        self.joinMessage = "Welcome, \(username)!" // calculated from the username
    }
}

// Notice: we only pass username and email — isPremium and joinedMessage are set automatically
let user = AppUser(username: "himansu_naik", email: "himansunaik@gmail.com")
print(user.joinMessage)
print(user.isPremium)


// default property values: Set defaults inline so callers can omit them
struct NotificationSettings {
    var soundEnabled: Bool = true // default value right on the property
    var badgeEnabled: Bool = true
    var alertStyle: String = "banner"
}

// No arguments needed — all defaults apply
let defaults = NotificationSettings()

// Override just the ones you need
let custom = NotificationSettings(soundEnabled: false, badgeEnabled: false, alertStyle: "alert")
print(defaults.alertStyle) // banner
print(custom.alertStyle) // alert


// multiple initializers: A struct can have more than one init — Swift picks based on the arguments
struct Color {
    var red: Double
    var green: Double
    var blue: Double
    
    // Init from individual RGB values
    init(red: Double, green: Double, blue: Double) {
        self.red = red
        self.green = green
        self.blue = blue
    }
    
    // Convenience init for white (all channels equal)
    init(white: Double) {
        self.red = white
        self.green = white
        self.blue = white
    }
}


let red = Color(red: 1.0, green: 0.0, blue: 0.0)
let gray = Color(white: 0.5)
print(red)
print(gray)
