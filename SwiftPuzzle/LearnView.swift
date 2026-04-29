//
//  LearnView.swift
//  SwiftPuzzle
//
//  Created by Maria Carmona on 4/19/26.
// This uses a NavigationStack that wraps a List, this list loops through the sampleLessons array using a ForEach. Each row is wrapped in a NavigationLink so when tapped it navigates to the PuzzleView and passes the lesson data.

import SwiftUI

struct LearnView: View {
    
    //2 this is the list of lessons coming from our data file
    let lessons: [Lesson] = sampleLessons
    
    var body: some View {
        
        //1 navigationStack allows navigation between screens inside this tab, so the user can tap a lesson and navigate to its puzzle
        NavigationStack {
            
            //3 this loops through each lesson
            List(lessons) { lesson in
                
                //4 navigationLink wraps each row, when you tap it, it takes you to PuzzleView
                NavigationLink(destination: PuzzleView(lesson: lesson)) {
                    
                    //5 LessonRowView is our reusable subview for each row
                    LessonRowView(lesson: lesson)
                }
            }
            .navigationTitle("Learn Swift") // Title shown at the top.
        }
    }
}

#Preview {
    LearnView()
}
