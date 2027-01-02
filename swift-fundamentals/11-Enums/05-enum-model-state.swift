// The four possible states of a recipe list feature
enum RecipeListState {
    case idle                        // nothing searched yet
    case loading                     // network request in flight
    case loaded([String])            // recipes arrived
    case failed(message: String)    // something went wrong
}

// In a SwiftUI view model, you'd have a @Published property like this:
var state: RecipeListState = .idle

func describeCurrentState(_ state: RecipeListState) -> String {
    switch state {
    case .idle:
        return "Search for a recipe above."
    case .loading:
        return "Loading..."
    case .loaded(let recipes):
        return "Found \(recipes.count) recipes."
    case .failed(let message):
        return "Error: \(message)"
    }
}

print(describeCurrentState(.loaded(["Pasta", "Pizza", "Salad"])))


// State Modeling Patterns
// generic LoadingState: A reusable pattern for any feature that loads data

// A generic version you can reuse across your app
enum LoadingState<T> {
    case idle
    case loading
    case loader(T)
    case failed(Error)
}

// Use it with any data type
var recipesState: LoadingState<[String]> = .idle
var userState: LoadingState<User> = .idle


// computed helper properties: Expose convenient Boolean checks on state

extension RecipeListState {
    var isLoading: Bool {
        if case .loading = self { return true }
        return false
    }

    var recipes: [String] {
        if case .loaded(let items) = self { return items }
        return []
    }
}

// Now you can do clean checks in your UI
if state.isLoading { /* show spinner */ }

// state transitions: Functions that move state forward in a controlled way
func fetchRecipes() async {
    state = .loading
    do {
        let results = try await networkCall()
        state = .loaded(results)
    } catch {
        state = .failed(message: error.localizedDescription)
    }
}

