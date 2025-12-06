//
//  ContentView.swift
//  ListApp
//
//  Created by Intern on 05/12/25.
//

import SwiftUI

struct ContentView: View {
     let people : [Person] = [
        .init(name: "Mukesh", hobby: "Coding", hobbyImage: "display"),
        .init(name: "Manoj", hobby: "CA", hobbyImage: "book.circle"),
        .init(name: "Kowsalya", hobby: "Cooking", hobbyImage: "frying.pan"),
        .init(name: "Doss", hobby: "Paper", hobbyImage: "receipt"),
        .init(name: "Anvi", hobby: "Playing", hobbyImage: "gamecontroller")
    ]
    var body: some View {
        List{
            ForEach(people) {p1 in
                RowItem(people: p1)
                    
            }
        
            
        }
        .padding(.top , 90)
    
        
    }
}



struct Person : Identifiable {
    let id = UUID()
    let name : String
    let hobby : String
    let hobbyImage : String
}


#Preview {
    ContentView()
}
