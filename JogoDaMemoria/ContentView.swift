//
//  ContentView.swift
//  JogoDaMemoria
//
//  Created by Diogo Maraschi on 09/03/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        HStack(){
            ForEach(0..<4) { mock in
                CardView(isFaceUp: false)
            }
        }
        .foregroundColor(Color.orange)
        .padding()
        .font(Font.largeTitle)
    }
}

struct CardView: View {
    var isFaceUp: Bool
    
    var body: some View {
        ZStack {
            if isFaceUp {
                RoundedRectangle(cornerRadius: 10.0)
                    .fill(Color.white)
                RoundedRectangle(cornerRadius: 10.0)
                    .stroke(lineWidth: 3)
                Text("👻")
            } else {
                RoundedRectangle(cornerRadius: 10.0).fill()
            }
        }
    }
}

#Preview {
    ContentView()
}
