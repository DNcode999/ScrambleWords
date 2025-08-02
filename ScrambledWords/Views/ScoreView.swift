//
//  ScoreView.swift
//  ScrambledWords
//
//  Created by Daniel Joshua Ngoho on 7/20/25.
//

import SwiftUI

struct ScoreView: View {
    
    let score:Int
    let questionCount:Int
    
    var body: some View {
        ZStack
        {
            Color.black.ignoresSafeArea()
            VStack{
                Text("Final Score")
                    .foregroundStyle(.white)
                    .font(.system(size: 26, weight: .bold))
                Text("Score: \(score) / \(questionCount)")
                
            }
        }
    }
}

#Preview {
    ScoreView(score: 0, questionCount: 3)
}
