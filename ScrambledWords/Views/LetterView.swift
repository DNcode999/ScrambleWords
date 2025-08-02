//
//  LetterView.swift
//  ScrambledWords
//
//  Created by Daniel Joshua Ngoho on 7/20/25.
//

import Foundation
import SwiftUI

struct LetterView: View {
    let letter: LetterModel
    var body: some View {
        Text(letter.text)
            .font(.system(size: 24, weight: .bold))
            .foregroundColor(.white)
            .frame(width: 42, height: 42)
            .background(Color.gray)
            .clipShape(RoundedRectangle(cornerRadius: 4))
    }
}

