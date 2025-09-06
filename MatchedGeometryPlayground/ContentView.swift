//
//  ContentView.swift
//  MatchedGeometryPlayground
//
//  Created by ladans on 18/08/25.
//

import SwiftUI

struct ContentView: View {
    @State private var isSelected = false
    @Namespace private var namespace
    
    var body: some View {
        ZStack {
            VStack {
                Text("Top")
                    .font(.largeTitle)
                    .padding(20)
                    .background {
                        if isSelected {
                            Capsule().fill(.teal.gradient)
                                .matchedGeometryEffect(id: "ID", in: namespace)
                        }
                    }
                
                Spacer()
                
                Text("Bottom")
                    .font(.largeTitle)
                    .padding(20)
                    .background {
                        if !isSelected {
                            Capsule().fill(.teal.gradient)
                                .matchedGeometryEffect(id: "ID", in: namespace)
                        }
                    }
            }
            .padding()
            
            Button {
                withAnimation(.bouncy) {
                    isSelected.toggle()
                }
            } label: {
                Text("Touch me!")
                    .font(.title3)
                    .padding(10)
            }
            .buttonStyle(.glassProminent)
            .tint(.purple)
        }
    }
}

#Preview {
    ContentView()
}
