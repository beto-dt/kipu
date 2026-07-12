//
//  ContentView.swift
//  Kipu
//
//  Created by Alberto De La Torre on 11/7/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack {
            Color.kipuBg.ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 24) {
                
                //Header
                VStack(alignment: .leading, spacing: 2) {
                    Text("Kipu")
                        .font(.kipuTitle)
                        .foregroundStyle(Color.kipuInk)
                    Text("tu dinero, anulado")
                        .font(.kipuLabel)
                        .foregroundStyle(Color.kipuInkSoft)
                }
                
                //Total balance
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("Balance Total")
                        .font(.kipuLabel)
                        .foregroundStyle(Color.kipuInkSoft)
                    Text("$4.285.50")
                        .font(.kipuAmount(40))
                        .foregroundStyle(Color.kipuInk)
                        .contentTransition(.numericText())
                }
                
                // Placeholder account card
                
                RoundedRectangle(cornerRadius: 22)
                    .fill(
                LinearGradient(
                    colors: [Color(hex: 0x2A2F5C),Color(hex: 0x181B33)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                   )
                )
                    .overlay(
                            RoundedRectangle(cornerRadius: 22)
                                .strokeBorder(Color.kipuLine, lineWidth: 1)
                    )
                    .overlay(alignment: .topLeading){
                        VStack(alignment: .leading, spacing: 6){
                            Text("Cuenta principal")
                                .font(.kipuLabel)
                                .foregroundStyle(Color.kipuInkSoft)
                            Text("$3.120.00")
                                .font(.kipuAmount(24))
                                .foregroundStyle(Color.kipuInk)
                        }
                        .padding(20)
                    }
                    .overlay(alignment: .bottomTrailing){
                        Text("•••• 4821")
                            .font(.kipuLabel)
                            .foregroundStyle(Color.kipuGold)
                            .padding(20)
                    }
                    .frame(height: 170)
                
                Spacer()
            }
            .padding(24)
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    ContentView()
}
