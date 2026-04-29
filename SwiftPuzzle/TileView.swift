//
//  TileView.swift
//  SwiftPuzzle
//
//  Created by Maria Carmona on 4/19/26.
// this TileView is my second reusable view and displays a single styled tile button. this view is used in two places in PuzzleView which is why it is own struct: once for the available tiles in orange and once for the placed tiles in blue. 

import SwiftUI

struct TileView: View {
    
    let label: String //this is the text shown on the tile
    let color: Color //tile color: blue for placed and orange for available
    
    var body: some View {
        Text(label) //displays the tile's text
            .font(.system(.body, design: .monospaced)) //monospaced font makes it look like real code
            .padding(.horizontal, 12) // gives it horizontal room
            .padding(.vertical, 8) //gives it vertical room
            .background (color.opacity(0.2)) //lightly tinted background
            .foregroundStyle(color) //Text matches the tile color
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(color, lineWidth: 1)//thin border matching tile color
            )
    }
}

#Preview {
    HStack {
        TileView(label: "let", color: .blue)
        TileView(label: "name", color: .orange)
    }
}
