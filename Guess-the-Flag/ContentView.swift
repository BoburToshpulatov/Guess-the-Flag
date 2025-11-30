//
//  ContentView.swift
//  Guess-the-Flag
//
//  Created by Bobur Toshpulatov on 16/11/25.
//

import SwiftUI


struct TitleL: ViewModifier {
    func body(content: Content) -> some View {
        content
            .foregroundStyle(.white)
            .font(.largeTitle.bold())
    }
}
extension View {
    func guessTitle() -> some View {
        modifier(TitleL())
    }
}

struct FlagImage: View {
    var countries: [String]
    var number: Int
    
    var body: some View {
        Image(countries[number])
            .clipShape(.capsule)
            .shadow(radius: 5)
    }
}



struct ContentView: View {
    @State private var countries = ["Estonia", "France", "Germany", "Ireland", "Italy", "Monaco", "Nigeria", "Poland", "Spain", "UK", "Ukraine", "US" ].shuffled()
    
    @State private var correctAnswer = Int.random(in: 0...2)
    
    @State private var showingScore = false
    @State private var scoreTitle = ""
    @State private var overallScore = 0
    @State private var endGame = false
    @State private var questionNumber = 0
    var body: some View {
        ZStack{
            RadialGradient(stops: [
                .init(color: Color(red: 0.76, green: 0.15, blue: 0.26), location: 0.3),
                .init(color: Color(red: 0.1, green: 0.2, blue: 0.45), location: 0.3),
            ], center: .top, startRadius: 400, endRadius: 300)
                .ignoresSafeArea()
            VStack{
                Spacer()
                Text("Guess the Flag")
                    .guessTitle()
                Spacer()
                VStack(spacing: 15){
                    VStack{
                        Text("Tap the flaf of")
                            .foregroundColor(.secondary)
                            .font(.subheadline.weight(.heavy))
                        Text(countries[correctAnswer])
                            .foregroundColor(.primary)
                            .font(.largeTitle.weight(.semibold))
                    }
                    ForEach(0..<3) {number in
                        Button {
                            flagTapped(number)
                        }label: {
                            FlagImage(countries: countries, number: number)
                        }
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 20)
                .background(.regularMaterial)
                .clipShape(.rect(cornerRadius: 20))
                
                
                Spacer()
                Spacer()
                Text("Score: \(overallScore)")
                    .foregroundStyle(.white)
                    .font(.title.bold())
                Spacer()
            }
            .padding(20)
        }
        .alert(scoreTitle, isPresented: $showingScore) {
            Button("Continue", action: askQuestion)
        }message: {
            Text("Your score is \(overallScore)")
        }
        .alert("It's end of the game. Your score is \(overallScore)", isPresented: $endGame){
            Button("Play again") {
                reset()
            }
        }
    }
    func flagTapped(_ number: Int) {
        if number == correctAnswer {
            scoreTitle = "Correct"
            overallScore += 1
        }else {
            scoreTitle = "Wrong! That's is the flag of \(countries[number])"
        }
        
        showingScore = true
        questionNumber += 1
        
        if questionNumber == 8 {
            endGame = true
            showingScore = false
        }
    }
    
    func askQuestion() {
        countries.shuffle()
        correctAnswer = Int.random(in: 0...2)
    }
    
    func reset() {
        questionNumber = 0
        overallScore = 0
    }
}

#Preview {
    ContentView()
}
