//
//  ContentView.swift
//  TapGame
//
//  Created by Manyuchi, Carrington C on 2025/12/06.
//

import SwiftUI

struct ContentView: View {
    @State private var timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    @State private var currentPicIndex: Int = 0
    let possiblePics = ["apple", "dog", "egg"]
    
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
                Menu("Difficulty Level") {
                    Button(Difficulty.easy.title) {
                        timer = Timer.publish(every: Difficulty.easy.rawValue, on: .main, in: .common).autoconnect()
                    }
                    
                    Button(Difficulty.medium.title) {
                        timer = Timer.publish(every: Difficulty.medium.rawValue, on: .main, in: .common).autoconnect()
                    }
                    
                    Button(Difficulty.hard.title) {
                        timer = Timer.publish(every: Difficulty.hard.rawValue, on: .main, in: .common).autoconnect()
                    }
                }
                Spacer()
                
                Text("Score: 0")
            }
            .padding(.horizontal)
            
            Image(possiblePics[currentPicIndex])
                .resizable()
                .scaledToFit()
                .frame(height: 300)
        }
        .onReceive(timer) { _ in
            changePic()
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
