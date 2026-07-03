import SwiftUI
import Foundation

struct Animal: Identifiable {
    let id: Int
    let name: String
    let type: String
}


//with same identity
let animals : [Animal] = [
    Animal(id: 2, name: "Dog", type: "Domestic"),
    .init(id: 2, name: "Cat", type: "Domestic"),
    Animal(id: 2, name: "Lion", type: "Wild"),
]



List(animals) { animal in
    HStack {
        Text(animal.name)
        Text(animal.type)
    }
}



//with different identity
let animals2 : [Animal] = [
    Animal(id: 2, name: "Dog", type: "Domestic"),
    .init(id: 2, name: "Cat", type: "Domestic"),
    Animal(id: 2, name: "Lion", type: "Wild"),
]


List(animals2) { animal in
    HStack {
        Text(animal.name)
        Text(animal.type)
    }
}


func welcome(name: String?) {

    if let name = name {

        print("Welcome \(name)")

    }

}




welcome(name: nil)
