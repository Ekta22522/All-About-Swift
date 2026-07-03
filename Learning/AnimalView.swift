//
//  Animal.swift
//  PracticeSession
//
//  Created by Ekta Rai on 03/07/2026.
//

import SwiftUI


struct Animal: Identifiable {
    let id: Int
    let name: String
    let type: String
}


struct AnimalView: View {
    
    
    
    //with same identity
    let animals : [Animal] = [
        Animal(id: 2, name: "Lion", type: "Wild"),
        Animal(id: 2, name: "Dog", type: "Domestic"),
        .init(id: 2, name: "Cat", type: "Domestic"),
       
    ]

    
    
    
    
    var body: some View {
        List(animals) { animal in
            HStack {
                Text(animal.name)
                Text(animal.type)
            }
        }
        
    
    }
}

#Preview {
    AnimalView()
}
