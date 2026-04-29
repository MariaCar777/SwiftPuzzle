//
//  Lesson.swift
//  SwiftPuzzle
//
//  Created by Maria Carmona on 4/19/26.
// this has a struct with the data model of the app and it conforms to Identifiable

import Foundation //1 this gives access to UUID

//2 Lesson represents one puzzle card in the app
struct Lesson: Identifiable {
    
    var id = UUID() //to give a unique id to each lesson automatically
    var title: String // the topic name shown in the list
    var tiles: [String] // the shuffled puzzle pieces the user sees
    var correctOrder: [String] // the titles arranged in the right order
    var explanation: String //Easy explanation after solving the puzzle correctly
    
    
}
