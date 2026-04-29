//
//  ExperimentView.swift
//  SwiftPuzzle
//
//  Created by Maria Carmona on 4/19/26.
//This has two pickers, so the user can choose a first and second, and a toggle that makes a second Stack optional. a button that triggers the demo and a StackDemoView that shows the result

import SwiftUI

struct ExperimentView: View {
    
    //This holds the three Stack options the user can pick from
    let stackOptions: [String] = ["HStack", "VStack", "ZStack"]
    
    //This tracks which Stack the user selected in the first picker. Starts at index 0 that is "HStack"
    @State private var firstIndex: Int = 0
    
    //This tracks which Stack the user selected in the second picker. It starts at index 1 which is "VStack" so its different from the first.
    @State private var secondIndex: Int = 1
    
    //Tracks whether the user has turned on combined mode with the toggle. False = single mode (one picker), true = combine mode (two pickers)
    @State private var isCombined: Bool = false
    
    //Tracks whether the user has tapped the Try It button. False = no demo shown yet, true = show StackDemoView
    @State private var hasTriedIt: Bool = false
    
    
    
    var body: some View {
        
        //Navigation stack that allows navigation between screens inside the tab
        NavigationStack {
            VStack(spacing: 20) { //Stacks all sections vertically
                
                //MARK: Instructions: Easy to understand intro text so the user knows what to do
                Text("Pick a layout ans see how it looks in a real SwifUI app!")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                
                //MARK: Toggle: This toggle allows to switch between single and combined mode
                Toggle("Combine two layouts", isOn: $isCombined)
                    .onChange(of: isCombined) { // resets the demo when the user switches modes
                        hasTriedIt = false //hides the demo so stale results dont show
                    }
                //MARK: First picker: this is always visible, the user picks at least one Stack
                VStack(alignment: .leading, spacing: 8) {
                    
                    //label changes based on wheter combined mode is on
                    Text(isCombined ? "Outer layout:" : "Select a layout:")
                        .font(.headline)
                    
                    //picker bound to firstIndex
                    Picker("First layout", selection: $firstIndex) {
                        ForEach(0..<stackOptions.count, id: \.self) { index in
                            Text(stackOptions[index]) // Shows each stack option
                                .tag(index) //tag connects each option to its index value
                        }
                    }
                    .pickerStyle(.segmented) //This style shows all optiona as a button row
                    .onChange(of: firstIndex) { //REsets the demo when the user changes their pick
                        hasTriedIt = false
                    }
                }
                .padding()
                .background(Color(.systemGray6)) // Light gray background groups the picker visually
                .clipShape(RoundedRectangle(cornerRadius:10))
                
                //MARK: Second picker: this is only visible when isCombined is true, so the user turned on Combined Mode. This is using .opacity with if/else to show or hide this second picker
                if isCombined {
                    VStack(alignment: .leading, spacing: 8) {
                        
                        Text("Inner layout:") //Label for the second picker
                            .font(.headline)
                        
                        //Picker bound to secondIndex
                        Picker("Second layout", selection: $secondIndex) {
                            ForEach(0..<stackOptions.count, id: \.self) { index in
                                Text(stackOptions[index]) //Shows each stack option
                                    .tag(index)
                            }
                        }
                        .pickerStyle(.segmented)// Matching the style of the first picker
                        .onChange(of: secondIndex) { //Resets the demo when the user changes their pick
                            hasTriedIt = false
                        }
                        
                        //MARK: Validation: This warns the user if they picked the same stack twice in combined mode.
                        if firstIndex == secondIndex {
                            Text("Pick two different layouts to see how they nest together!")
                                .font(.caption)
                                .foregroundStyle(.orange)
                        }
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
                
                //MARK: Try It button: this triggers the demo by setting hasTriedIt to true. this is disabled if combined mode is on and the user picked the same stack twice.
                Button("Try It!") {
                    hasTriedIt = true //shows the StackDemoView below
                }
                .buttonStyle(.borderedProminent)
                .disabled(isCombined && firstIndex == secondIndex) //This is an  invalid combination, disabling the button
                
                //MARK: Demo result: only shown after the user taps Try It. This passes the selected stacks to the StackDemoView which handles the visuals
                if hasTriedIt {
                    
                    //We pass secondStack as nill in single mode, and as the actual stack name in combined mode
                    StackDemoView(
                        firstStack: stackOptions[firstIndex], //this convers the index to the Stack Name by the index assigned to it in the @STATE var
                        secondStack: isCombined ? stackOptions[secondIndex] : nil //nil if single mode
                    )
                }
                Spacer() //pushes all content to the top of the screen
            }
            .padding() //padding around the entire VStack
        }
        .navigationTitle("Experiment") //Title shown at the top of the screen
    }
}
    #Preview {
        ExperimentView()
    }
