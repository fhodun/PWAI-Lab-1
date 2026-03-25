//
//  Operation.swift
//  PWAI lab 1
//
//  Created by Filip Hodun on 09/03/2026.
//


enum Operation: String, CaseIterable, Identifiable {
    case add = "+"
    case subtract = "-"
    case multiply = "×"
    case divide = "÷"
    
    var id: String { rawValue }
    
    var title: String {
        switch self {
        case .add: return "Addition"
        case .subtract: return "Subtraction"
        case .multiply: return "Multiplication"
        case .divide: return "Division"
        }
    }
}
