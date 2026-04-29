//
//  StackDemoView.swift
//  SwiftPuzzle
//
//  Created by Maria Carmona on 4/21/26.
// this is my third reusable subview that receives two pieces of information from ExperimentView: which first Stack was selected on the picker and which second Stack was selected on the second picker which has a toggle, its optional. and renders the preset visual based on those outputs.

import SwiftUI

struct StackDemoView: View {
    
    //1 we have the two constants that will hold the first and second stack
    let firstStack: String
    let secondStack: String?
    
    var body: some View {
        VStack(spacing: 16) { //this organizes the visual, the code and the explanation vertically
            
    // I MARK: Visual demo: this Group shows the preset visual based on the selected stack and combinations
            Group { //group is like a transparent container, used here to apply the shared modifiers
                
                if secondStack == nil { //single mode: the user only picked one stack so we show that stack picker alone
                    singleDemoView
                } else {
                    combinedDemoView //combined mode that shows the two pickers, and now we show a second stack nested onto the first stack
                }
            }
                .frame(height: 150) // All demos get fixed height so all look consistent
                .frame(maxWidth: .infinity)//stretches the demo area to fill the full width of the screen
                .padding()
                .background(Color(.systemGray6))//light gray background
                .clipShape(RoundedRectangle(cornerRadius: 12))
            
    //MARK: Code preview: this shows the actual swift code the user would pick to create the layout, this connects the visual to the real code so the user learns both
            Text(codePreview)
                .font(.system(.subheadline, design: .monospaced)) //monospaces makes the text look like code text
                .lineLimit(nil) //Allows the text to wrap to as many lines as needed
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)//aligns it to the left just like code lines
                .background(Color.black.opacity(0.05))
                .clipShape(RoundedRectangle(cornerRadius: 8))
            
    //MARK: Explanation: this is the plain english description of what the selected layout does
            Text(explanation)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)//centers text so it reads better on all screen sizes
        }
    }
    
    //II MARK:  Single Stack Demo: this is a computed property that returns the visual when only one stack is selected. This computed property calculates its value every time it is accessed so when firstStack changes, this automatically returns the right visual
    var singleDemoView: some View {
        Group {
            if firstStack == "HStack" { //HStacks arranges things horizontally side by side.
                //This makes the two rectangles sit next to each other
                HStack(spacing: 12) {
                    Rectangle().fill(.blue).frame(width: 60, height: 60)
                    Rectangle().fill(.orange).frame(width: 60, height: 60)
                }
            } else if firstStack == "VStack" { //VStacks would arrange views vertically from top to bottom.
                //This makes two rectangles sit on top of eachother
                VStack(spacing: 12) {
                    Rectangle().fill(.blue).frame(width: 60, height: 60)
                    Rectangle().fill(.orange).frame(width: 60, height: 60)
                }
            } else {
                ZStack { //ZStacks are for laying views on top of each other by depth.
                    //each rectangle is smaller than the one below it to make it visible.
                    Rectangle().fill(.blue).frame(width: 120, height: 120) //bottom
                    Rectangle().fill(.orange).frame(width: 80, height: 80) //middle
                    Rectangle().fill(.green).frame(width: 40, height: 40) //top
                }
            }
        }
    }
    //III MARK: Combined Stack Demo: this property shows a visual for when two nested stacks are selected. The second stack is NESTED inside the first to recreate real SwiftUI code.
    // here we are checking both first and secondstack together to know which combination to show
    var combinedDemoView: some View {
        Group {
            
            //Here the HStack is outside and VStack is nested
            if firstStack == "HStack" && secondStack == "VStack" {
                HStack(spacing: 12) {
                    Rectangle().fill(.blue).frame(width: 60, height:60) // Left item on the HStack, single blue box.
                    VStack(spacing: 6) { //Right item in the HStack, a VStack with two orange boxes stacked
                        Rectangle().fill(.orange).frame(width: 60, height: 27) //top
                        Rectangle().fill(.orange).frame(width: 60, height: 27) //bottom
                    }
                }
                //This is for when the HStack is on the outside and the ZStack is nested inside it
            } else if firstStack == "HStack"
                        && secondStack == "ZStack" {
                HStack(spacing: 12) {
                    Rectangle().fill(.blue).frame(width: 60, height: 60) //Left item in the HStack, a single blue box.
                    ZStack { //right item in the HStack: a ZStack with two layered boxed
                        Rectangle().fill(.orange).frame(width: 60, height: 60) //bottom
                        Rectangle().fill(.green).frame(width: 35, height: 35) //top
                    }
                }
                //VStack on the outside, HStack nested
            } else if firstStack == "VStack" && secondStack == "HStack" {
                VStack(spacing: 8) {
                    Rectangle().fill(.blue)
                        .frame(width: 120, height: 40) // top item in the vstack, single blue box.
                    HStack(spacing: 8) { //Bottom item in the VStack, an HStack with two orange boxes side by side
                        Rectangle().fill(.orange).frame(width: 56, height: 40) //left box
                        Rectangle().fill(.orange).frame(width: 56, height: 40) //right box
                    }
                }
                //VStack on the outside, ZStack nested
            } else if firstStack == "VStack" && secondStack == "ZStack" {
                VStack(spacing:8) {
                    Rectangle().fill(.blue).frame(width: 120, height: 50) //top item in the vstack, a blue box
                    ZStack { //Bottom item in the VStack, a ZStack with two layered boxes
                        Rectangle().fill(.orange).frame(width: 120, height: 50) //Bottom
                        Rectangle().fill(.green).frame(width: 60, height: 30) // top
                    }
                }
                //ZStack on the outside, HStack nested inside it as the top layer. This is like a painting with two sticky notes on top
            } else if firstStack == "ZStack" && secondStack == "HStack" {
                ZStack {
                    Rectangle().fill(.blue).frame(width: 140, height: 100) // bottom layer of the ZStack, a large blue box
                    HStack(spacing: 8) { //top layer of the Zstack, an HStack with two boxes side by side (horizontally)
                        Rectangle().fill(.orange).frame(width: 40, height: 40) //left
                        Rectangle().fill(.green).frame(width: 40, height: 40) //right
                    }
                }
            } else {
                //ZStack outside, VStack nested inside it as the top layer. this is also like a painting on the wall with two sticky notes but stacked on top
                ZStack {
                    Rectangle().fill(.blue).frame(width: 140, height: 100) //bottom layer of the ZStack, a large blue box
                    VStack(spacing: 8) { // top layer of the ZStack, the Vstack with two boxes stacked
                        Rectangle().fill(.orange).frame(width: 40, height: 30) //top
                        Rectangle().fill(.green).frame(width: 40, height: 30) //bottom
                    }
                }
            }
        }
    }
    // IV MARK: Code preview: this computed property builds the code string shown to the user. We are using string interpolation "\()" to insert the selected Stack names directly into the code preview text
    var codePreview: String {
        if let second = secondStack {
                
                 // Combined mode — shows both stacks in one readable line
                 return "\(firstStack) { \(second) { ... } }"
             }
             // Single mode — shows just the selected stack
             return "\(firstStack) { ... }"
            
         }
    // V MARK: Explanation: this computed property returns a description easy to understand. Single Mode descriptions explain one Stack. Combine Mode explains the nesting
    var explanation: String {
        if let second = secondStack {
            //Combine Mode explanation that describes what nesting the two Stacks does
            return "A \(firstStack) containing a \(second) inside it. This is called nesting, placing one layout insinde another."
        }
        //Single Mode explanations, one per Stack type
        if firstStack == "HStack" {
            return "HStack arranges views side by side horizontally, like words in a sentence."
        } else if firstStack == "VStack" {
            return "VStack arranges views vertically from top to bottom, like a list."
        } else {
            return "ZStack layers views on top of each other, like a stack of pancakes."
        }
    }
}

#Preview {
    VStack {
        StackDemoView(firstStack: "HStack", secondStack: nil)
        StackDemoView(firstStack:"Vstack", secondStack: "ZStack")
    }
    .padding()
}
