//
//  QuestionModel.swift
//  ScrambledWords
//
//  Created by Daniel Joshua Ngoho on 7/19/25.
//

import Foundation

struct QuestionModel
{
    let image: String
    var scrambledLetters: [LetterModel]
    let answer: String
}

extension QuestionModel
{
    static func generateQuestions() -> [QuestionModel]
    {
        return [
            QuestionModel(image: "orange", scrambledLetters: [
                LetterModel(id: 0, text: "A"),
                LetterModel(id: 1, text: "O"),
                LetterModel(id: 2, text: "E"),
                LetterModel(id: 3, text: "R"),
                LetterModel(id: 4, text: "N"),
                LetterModel(id: 5, text: "G")
            ], answer: "ORANGE"),

            QuestionModel(image: "banana", scrambledLetters: [
                LetterModel(id: 0, text: "A"),
                LetterModel(id: 1, text: "N"),
                LetterModel(id: 2, text: "B"),
                LetterModel(id: 3, text: "A"),
                LetterModel(id: 4, text: "N"),
                LetterModel(id: 5, text: "A")
            ], answer: "BANANA"),

            QuestionModel(image: "apple", scrambledLetters: [
                LetterModel(id: 0, text: "E"),
                LetterModel(id: 1, text: "L"),
                LetterModel(id: 2, text: "A"),
                LetterModel(id: 3, text: "P"),
                LetterModel(id: 4, text: "P")
            ], answer: "APPLE")
        ]
    }
}
