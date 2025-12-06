//
//  RowItem.swift
//  ListApp
//
//  Created by Intern on 05/12/25.
//

import SwiftUI

struct RowItem : View {
    let people : Person
    var body: some View{
        HStack{
            VStack(alignment : .leading , spacing : 6) {
                Text(people.name)
                    .foregroundColor(.white)
                    .font(.title2)
                    .fontWeight(.heavy)
                    
       
                Text(people.hobby)
                    .foregroundColor(.orange)
                    .font(.title3)
                    .fontWeight(.semibold)
                    
                
            }
            Spacer()
            
            Image(systemName: people.hobbyImage)
                .foregroundColor(.white)
                .padding(12)
                .imageScale(.large)
                .background(Circle().fill(.gray))
                
            
            
            
            
        }
        .padding()
        .background(Color.black.opacity(0.8))
        .cornerRadius(15)
    }
}

struct RowItem_Previews : PreviewProvider{
    static var previews: some View {
        RowItem(
            people : .init(
                name: "Mukesh",
                hobby: "Coding",
                hobbyImage: "display"
            )
            
        ).padding()
    }
}
