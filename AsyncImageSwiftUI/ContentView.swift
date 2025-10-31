//
//  ContentView.swift
//  AsyncImageSwiftUI
//
//  Created by Barış Ekin Aslan on 4.10.2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        
        NavigationView {
            
            VStack {
                
                AsyncImage(url: URL(string: "https://upload.wikimedia.org/wikipedia/commons/c/cc/ESC_large_ISS022_ISS022-E-11387-edit_01.JPG")!) { image in
                    image.resizable().frame(width: 300, height: 300, alignment: .center)
                } placeholder: {
                    ProgressView()
                }

                
                List(superHeroArray) { superhero in
                    Text(superhero.name)
                        .font(.title)
                        .foregroundColor(.blue)
                }.navigationTitle(Text("Superhero Book"))
            }
        }
    }
}

#Preview {
    ContentView()
}
