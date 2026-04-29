//
//  ContentView.swift
//  SwiftPuzzle
//
//  Created by Maria Carmona on 4/18/26.
// Canvas iPhone 16 pro
// This is the entry point of the app, it contains a TabView with two tabs: LeanView and ExperimentView, each one with a symbol

import SwiftUI

struct ContentView: View {
    var body: some View {
        
        //1 this creates a tab bar at the bottom with two tabs: learn and experiment
        TabView {
            LearnView()
                .tabItem { // this defines a tab looking
            Label("Learn", systemImage: "book.fill")
        }
            ExperimentView()
                .tabItem {
                    Label("Experiment", systemImage: "flask.fill")
                }
        }
    }
}

#Preview {
    ContentView()
}
