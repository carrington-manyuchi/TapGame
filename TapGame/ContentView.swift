//
//  ContentView.swift
//  TapGame
//
//  Created by Manyuchi, Carrington C on 2025/12/06.
//

import SwiftUI

struct ContentView: View {
    @State private var timer = Timer.publish(every: Difficulty.easy.rawValue, on: .main, in: .common).autoconnect()
    @State private var currentPicIndex: Int = 0
    @State private var targetindex = 1
    @State private var score: Int = 0
    @State private var alertTitle: String = ""
    @State private var alertMessage: String = ""
    @State private var showAlert: Bool = false
    @State private var difficulty: Difficulty = .easy
    @State private var isGameRunning: Bool = true
    
    let possiblePics = ["apple", "dog", "egg"]
    var randomTarget : Int {
        return Int.random(in: 0..<possiblePics.count)
    }
    
    enum Difficulty: Double {
        case easy = 1, medium = 0.5, hard = 0.1
        
        var title: String {
            switch self {
            case .easy:
                return "Easy"
            case .medium:
                return "Medium"
            case .hard:
                return "Hard"
            }
        }
    }
    
    var body: some View {
        VStack {
            HStack {
                if !isGameRunning {
                    Menu("Difficulty Level") {
                        Button(Difficulty.easy.title) {
                            difficulty = .easy
                        }
                        
                        Button(Difficulty.medium.title) {
                            difficulty = .medium
                        }
                        
                        Button(Difficulty.hard.title) {
                            difficulty = .hard
                        }
                    }
                }
                Spacer()
                Text("Score: \(score)")
            }
            .padding(.horizontal)
            Image(possiblePics[currentPicIndex])
                .resizable()
                .scaledToFit()
                .frame(height: 300)
                .onTapGesture {
                    timer.upstream.connect().cancel()
                    isGameRunning = false
                    if currentPicIndex == targetindex {
                        score += 1
                        alertTitle = "Success"
                        alertMessage = "You got the correct answer!"
                        showAlert = true
                    } else {
                        alertTitle = "Incorrect"
                        alertMessage = "You chose the wrong answer!"
                        showAlert = true
                    }
                }
            
            Text(possiblePics[targetindex])
                .font(.headline)
                .padding(.top)
            if !isGameRunning {
                Button("Restart Game") {
                    isGameRunning = true
                   targetindex = randomTarget
                    timer = Timer.publish(every: difficulty.rawValue, on: .main, in: .common).autoconnect()
                }
                .padding(.top)
            }
        }
        .onReceive(timer) { _ in
            changePic()
        }
        .alert(alertTitle, isPresented: $showAlert) {
            Button("Ok") {
                
            }
        } message: {
            Text(alertMessage)
        }
    }
    
    func changePic() {
        if currentPicIndex == possiblePics.count - 1 {
            currentPicIndex = 0
        } else {
            currentPicIndex += 1
        }
    }
}

#Preview {
    ContentView()
}
