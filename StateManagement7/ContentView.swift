//
//  ContentView.swift
//  StateManagement7
//
//  Created by Bartosz Pabian on 21/08/2025.
//

import SwiftUI

@Observable
class Counter {
    var value: Int = 0
}

struct FirstView: View {
    @Environment(Counter.self) private var counter
    
    var body: some View {
        VStack {
            Text("FirstView: \(counter.value)")
            Button("Increment") {
                counter.value += 1
            }
        }
    }
}

struct SecondView: View {
    @Environment(Counter.self) private var counter
    
    var body: some View {
        VStack {
            Text("SecondView: \(counter.value)")
            Button("Increment") {
                counter.value += 1
            }
        }
    }
}

struct ContentView: View {
    var counter = Counter()
    
    var body: some View {
        TabView {
            FirstView()
                .tabItem { Label("First", systemImage: "1.circle") }
                    
            SecondView()
                .tabItem { Label("Second", systemImage: "2.circle") }
        }
        .environment(counter)
    }
}

#Preview {
    ContentView()
}
