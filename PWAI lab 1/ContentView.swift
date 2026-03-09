//
//  ContentView.swift
//  PWAI lab 1
//
//  Created by Filip Hodun on 04/03/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var firstNumber: String = ""
    @State private var secondNumber: String = ""
    @State private var selectedOperation: Operation = .add
    @State private var result: String = ""
    @State private var validationMessage: String = ""
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Kalkulator")
                        .font(.largeTitle)
                        .fontWeight(.semibold)
                }
                
                GroupBox {
                    VStack(alignment: .leading, spacing: 16) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Pierwsza liczba")
                                .font(.headline)
                            
                            TextField("", text: $firstNumber)
                                .textFieldStyle(.roundedBorder)
                        }
                        
                        HStack(alignment: .bottom, spacing: 12) {
                            VStack(alignment: .leading, spacing: 6) {
                                Text("Operacja")
                                    .font(.headline)
                                
                                Picker("Operacja", selection: $selectedOperation) {
                                    ForEach(Operation.allCases) { operation in
                                        Text(operation.rawValue).tag(operation)
                                    }
                                }
                                .pickerStyle(.menu)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            }
                            
                            Button("=") {
                            }
                            .buttonStyle(.borderedProminent)
                            .controlSize(.large)
                            
                            VStack(alignment: .leading, spacing: 6) {
                                Text("Druga liczba")
                                    .font(.headline)
                                
                                TextField("", text: $secondNumber)
                                    .textFieldStyle(.roundedBorder)
                            }
                        }
                        
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Wynik")
                                .font(.headline)
                            
                            TextField("", text: $result)
                                .textFieldStyle(.roundedBorder)
                                .disabled(true)
                        }
                        
                        if !validationMessage.isEmpty {
                            Label(validationMessage, systemImage: "exclamationmark.triangle")
                                .font(.subheadline)
                                .foregroundStyle(.orange)
                        }
                    }
                    .padding()
                }
                
                HStack(spacing: 12) {
                    Button("Oblicz") {
                        calculate()
                    }
                    .buttonStyle(.borderedProminent)
                    .controlSize(.large)
                    
                    Button("Wyczyść") {
                        clear()
                    }
                    .buttonStyle(.bordered)
                    .controlSize(.large)
                }
                
                Spacer()
            }
            .padding(24)
            .frame(maxWidth: 560, maxHeight: .infinity, alignment: .topLeading)
            .navigationTitle("Kalkulator")
        }
    }
    
    private func clear() {
        validationMessage = String()
        result = String()
        firstNumber = String()
        secondNumber = String()
    }
    
    private func calculate() {
        validationMessage = ""
        result = ""
        
        guard !firstNumber.isEmpty, !secondNumber.isEmpty else {
            validationMessage = "Wypełnij oba pola."
            return
        }
        
        let normalizedFirstNumber = firstNumber.replacingOccurrences(of: ",", with: ".")
        let normalizedSecondNumber = secondNumber.replacingOccurrences(of: ",", with: ".")
        
        guard let first = Double(normalizedFirstNumber),
              let second = Double(normalizedSecondNumber) else {
            validationMessage = "Wprowadź poprawne liczby."
            return
        }
        
        let calculationResult: Double
        
        switch selectedOperation {
        case .add:
            calculationResult = first + second
        case .subtract:
            calculationResult = first - second
        case .multiply:
            calculationResult = first * second
        case .divide:
            guard second != 0 else {
                validationMessage = "Nie można dzielić przez zero."
                return
            }
            calculationResult = first / second
        }
        
        result = String(calculationResult)
    }
}

#Preview {
    ContentView()
}
