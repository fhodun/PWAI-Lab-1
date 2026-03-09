
enum Operation: String, CaseIterable, Identifiable {
    case add = "+"
    case subtract = "-"
    case multiply = "×"
    case divide = "÷"
    
    var id: String { rawValue }
    
    var title: String {
        switch self {
        case .add: return "Dodawanie"
        case .subtract: return "Odejmowanie"
        case .multiply: return "Mnożenie"
        case .divide: return "Dzielenie"
        }
    }
}
