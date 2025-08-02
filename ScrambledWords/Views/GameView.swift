import SwiftUI

struct GameView: View {
    @State private var selectedLetters: [LetterModel] = []
    @State private var score: Int = 0
    @State private var showSuccess = false
    @State private var showFailure = false

    @State var questions: [QuestionModel] = QuestionModel.generateQuestions()
    
    @State private var currentQuestionIndex = 0
    @State private var showFinalScore = false
    var body: some View {
        GeometryReader { geo in
            ZStack {
                VStack {
                    HStack {
                        Spacer()
                        Text("Score: \(score)")
                            .font(.system(size: 16, weight: .bold))
                    }
                    .padding(.horizontal)
                        
                    ZStack {
                        VStack {
                            Image(questions[currentQuestionIndex].image)
                                .resizable()
                                .frame(width: 100, height: 100)
                                .padding(64)
                                
                            HStack {
                                ForEach(selectedLetters) { selectedLetter in
                                    VStack {
                                        LetterView(letter: selectedLetter)
                                            .onTapGesture {
                                                if let index = selectedLetters.firstIndex(of: selectedLetter) {
                                                    selectedLetters.remove(at: index)
                                                    questions[currentQuestionIndex].scrambledLetters[selectedLetter.id].text = selectedLetter.text
                                                }
                                            }
                                        Rectangle()
                                            .frame(width: 25, height: 2)
                                    }
                                }
                            }
                            .frame(height: 60)
                        }
                    }
                    .frame(width: geo.size.width * 0.9, height: geo.size.width * 0.9)
                    .overlay {
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(.gray, lineWidth: 1)
                    }
                        
                    HStack {
                        ForEach(Array(questions[currentQuestionIndex].scrambledLetters.enumerated()), id: \.1) { index, letter in
                            LetterView(letter: letter)
                                .onTapGesture {
                                    if !letter.text.isEmpty {
                                        withAnimation(.bouncy) {
                                            selectedLetters.append(letter)
                                        }
                                        questions[currentQuestionIndex].scrambledLetters[index].text = ""
                                        if selectedLetters.count == questions[currentQuestionIndex].scrambledLetters.count {
                                            let guessedAnswer = selectedLetters.map { $0.text }.joined()
                                                
                                            if guessedAnswer == questions[currentQuestionIndex].answer {
                                                showSuccess = true
                                                score += 1
                                                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                                                    showSuccess = false
                                                    if currentQuestionIndex == questions.count - 1 { showFinalScore = true}
                                                    else {
                                                        currentQuestionIndex += 1
                                                    }
                                                }
                                             }
                                            else {
                                                showFailure = true
                                                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                                                    showFailure = false
                                                    if currentQuestionIndex == questions.count - 1 {showFinalScore = true}
                                                    else {
                                                        currentQuestionIndex += 1
                                                    }
                                                }
                                            }
                                            selectedLetters.removeAll()
                                        }
                                    }
                                }
                        }
                    }
                    .padding()
                    Spacer()
                }
                    
                if showFailure {
                    VStack {
                        Image("cross")
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(.black.opacity(0.3))
                    .ignoresSafeArea()
                }
                    
                if showSuccess {
                    VStack {
                        Image("tick")
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(.black.opacity(0.3))
                }
            }
        }
        .sheet(isPresented: $showFinalScore)
        {
           questions = QuestionModel.generateQuestions()
            currentQuestionIndex = 0
            score = 0
        }
            content: {
                ScoreView(score: score, questionCount: questions.count)
            }
    }
}

#Preview {
    GameView()
}
