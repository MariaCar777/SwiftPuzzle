//
//  PuzzleView.swift
//  SwiftPuzzle
//
//  Created by Maria Carmona on 4/19/26.
//
//This is the puzzle screen, where the user sees the shuffled tiles and taps them in order to build the correct line of code. this is the most interactive screen in the app

import SwiftUI

struct PuzzleView: View {
    
    //1 this pass in the lesson data from LearnView
    let lesson: Lesson
    
    //2 this @State tracks which tiles the user has placed in the answer area
    @State private var selectedTiles: [String] = []
    
    //3 this tracks which tiles are available to tap
    @State private var shuffledTiles: [String] = []
    
    //4 tracks if the answer is correct from the user
    @State private var isCorrect: Bool = false
    
    //5 tracks whether the user has already checked their answer
    @State private var hasChecked: Bool = false
    
    
    
    var body: some View {
        
        //6 this stacks all sections vertically with spacing
        VStack(spacing:20) {
            
            //7 this is the answer area. it shows the tiles the user has placed so far in there.
            VStack(alignment: .leading) {
                
                Text("Build the code:") //instructions label
                    .font(.headline)
                
                //8 this shows placed tiles or a placeholder if none placed yet
                if selectedTiles.isEmpty {
                    Text("Tap tiles below to build your answer")
                        .foregroundStyle(.secondary)
                        .font(.subheadline)
                } else {
                    
                    //9 this displays the placed tiles in a horizontal row
                    HStack {
                        ForEach(selectedTiles, id: \.self) { tile in
                            TileView(label: tile, color: .blue) //reusable title subview
                        }
                    }
                }
            }
            //10 Modifiers:
            .frame(maxWidth: .infinity, alignment: .leading)//pushes content to left
            .padding()
            .background(Color(.systemGray6))//light gray background for the answer area
            .clipShape(RoundedRectangle(cornerRadius: 10)) //rounded corners
            
            //11 MARK: this is the feedback area, it shows correct/incorrect message after checking the answer
            if hasChecked {
                Text(isCorrect ? "Correct! \(lesson.explanation)" : "Not quite, try rearranging the pieces ;)")
                    .font(.subheadline)
                    .foregroundStyle(isCorrect ? .green : .red)
                    .padding()
                    .multilineTextAlignment(.center) //this wraps texts nicely on smaller screens
            }
            //12 MARK: Available tiles, this shows the tiles that the user can still tap
            Text("Available Tiles:")
                .font(.headline)
            
            // 13 wraps tiles in a horizontal flow
            HStack(spacing: 10) {
                ForEach(shuffledTiles, id: \.self) { tile in Button {
                    tileTapped(tile) // Moves tile to answer area when tapped
                } label: {
                    TileView(label: tile, color: .orange) //reusable tile subview
                }
            }
        }
            // 14 MARK: this is for the action buttons
            HStack(spacing: 20) {
                
                //Reset button that clears the answer and starts over
                Button("Reset") {
                    resetPuzzle() // resets the puzzle back to start
                }
                .buttonStyle(.bordered)
                
                //Check button, this is enabled only when all the tiles are placed.
                Button("Check Answer") {
                    checkAnswer() //checks if the order is correct
                }
                .buttonStyle(.borderedProminent)
                .disabled(selectedTiles.count != lesson.correctOrder.count || hasChecked) //disabled until all tiles are placed OR if the answer is already checked.
            }
            Spacer() //pushes content to the top
    }
        .padding()
        .navigationTitle(lesson.title) //shows lesson title at the top
        .onAppear {
            resetPuzzle() //Shuffles tiles when the screen first appears
        }
}
    //15 MARK: Functions, moves a tile from available tiles to the answer area
    func tileTapped(_ tile: String) {
        guard let index = shuffledTiles.firstIndex(of: tile) else { return } //this safely finds tile index
        shuffledTiles.remove(at: index) //removes from available tiles
        selectedTiles.append(tile) //adds to answer area
        hasChecked = false // reserts feedback when user changes their answer
    }
    //checks if the user's answer matches the correct order
    func checkAnswer() {
        isCorrect = selectedTiles == lesson.correctOrder //compares the arrays directly
        hasChecked = true // this shows the feedback area
    }
    //resets the puzzle back to its starting state
    func resetPuzzle() {
        shuffledTiles = lesson.tiles.shuffled() //shuffles the tiles randomly
        selectedTiles = [] // clears the answer area
        isCorrect = false // resets correct state
        hasChecked = false  // hides feedback
    }
    }

#Preview {
    NavigationStack {
        PuzzleView(lesson: Lesson(
            title: "Constant (let)",
            tiles: ["=", "let", "\"Swift\"", "name"],
            correctOrder: ["let", "name", "=", "\"Swift\""],
            explanation: "let creates a constant. Once set, it cannot change."
        ))
    }
}
