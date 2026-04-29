//
//  LessonRowView.swift
//  SwiftPuzzle
//
//  Created by Maria Carmona on 4/19/26.
//
// This is a reusable subview, a separate struct that handles some parts of the UI like the appearance of one row in the list. It also shows the lesson title and how many tiles the puzzle has.

import SwiftUI

struct LessonRowView: View {
    
    //1 we will create a constant that holds the data for the lessons the row displays
    let lesson: Lesson
    
    var body : some View {
        
        VStack(alignment: .leading) { //2 Stacks content to the top left
            
            Text(lesson.title) // this shows the lesson title
                .font(.headline)
            
            Text("\(lesson.tiles.count) pieces") // this shows how many tiles the puzzle has.
                .font(.subheadline)//smaller than title
                .foregroundStyle(.secondary)//gray color
        }
        .padding(.vertical, 4)// adds more space around each row
    }
}
#Preview {
    //Sample lesson for preview only
    LessonRowView(lesson: Lesson(
        title: "Constan (let)",
        tiles: ["=", "let", "\"Swift\"", "name"],
        correctOrder: ["let", "name", "=", "\"Swift\""],
        explanation: "let creates a constant"
    ))
}
