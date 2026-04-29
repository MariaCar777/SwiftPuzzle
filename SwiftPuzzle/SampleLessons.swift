//
//  SampleLessons.swift
//  SwiftPuzzle
//
//  Created by Maria Carmona on 4/19/26.
// this is where all the lesson content lives. Its a constant arrays of lesson instances. this keeps the data in its own file separate from the UI so the UI doesnt care what the lessons are, it just knows how to display them. This way it is also easier to addd/modify the lessons later on.

import Foundation //needed to use the Lesson struct

//1 sampleLessons is the source of truth for all puzzle content in the app
let sampleLessons: [Lesson] = [
    
    //2 this are the lessons for variables and constants
    
    Lesson(
        title: "Constant (let)",
           tiles: ["=", "let", "\"Swift\"", "name"],
           correctOrder: ["let", "name", "=", "\"Swift\""],
           explanation: "let creates a constant. Once you set its value, it cannot change. Use let when your value stays the same."
        ),
    Lesson(
        title: "Variable (var)",
        tiles: ["=", "var", "0", "score"],
        correctOrder: ["var", "score", "=", "0"],
        explanation: "var creates a variable. Its value can change over time. Use var when your value needs to be updated."
    ),
    Lesson(
        title: "String Variable",
        tiles: ["=", "var", "\"Hello\"", "greeting"],
        correctOrder: ["var", "greeting", "=", "\"Hello\""],
        explanation: "This creates a variable called greeting that holds a String, text wrapped in double quotes."
    ),
        
        //This lessons are about functions
    Lesson(
            title: "Simple Function",
            tiles: ["{", "func", "}", "greet()"],
            correctOrder: ["func", "greet()", "{", "}"],
            explanation: "func declares a function. greet() is its name. The curly braces { } hold the code that runs when you call it."
            ),
    Lesson(
        title: "Function with Return",
        tiles: ["Int", "->", "func", "score()", "{", "}"],
        correctOrder: ["func", "score()", "->", "Int","{", "}"],
        explanation: "The arrow -> means this function gives back a value. Int means that value is a whole number."
    ),
]
