//
//  Notes.swift
//  StampCat
//
//  Created by Anthony Stanners on 04/04/2023.
//


// https://holyswift.app/how-to-solve-observable-object-problem/

import Foundation
import SwiftUI

// MARK: My idea

func MVVM2(){
    struct TheApp: App {
        
        @StateObject private var model = TheModel()
        
        var body: some Scene {
            WindowGroup {
                TheView()
            }
        }
    }
    
    struct TheView: View {
        var body: some View {
            Text("")
        }
    }
    
    class TheModel: ObservableObject {
        @Published var v: Int=0
        init(){
            
        }
        
    }
}


// MARK: MVVM
func MVVM() {
    struct TheApp: App {
        private let vm = TheViewModel()
        var body: some Scene {
            WindowGroup {
                TheView(viewModel: vm)
            }
        }
    }
    
    class TheViewModel: ObservableObject {
        @Published private var model: TheModel = TheViewModel.createTheModel()
        private static func createTheModel()->TheModel {
            return TheModel()
        }
    }
    
    struct TheView: View {
        @ObservedObject var viewModel: TheViewModel
        var body: some View {
            Text("")
        }
    }
    
    struct TheModel {
    }
}

// MARK: MV - This idea does not work
func MV1() {
    struct TheApp: App {
        // Does not work - cannot @Publish from within a struct
        /*@Published*/ private var model = TheModel()
        var body: some Scene {
            WindowGroup {
                TheView(model: model)
            }
        }
    }
    
    struct TheView: View {
        @ObservedObject var model: TheModel
        var body: some View {
            Text("")
        }
    }
    
    class TheModel: ObservableObject {
    }
}

// MARK: MV Architecture per Azam

func MK2(){
    struct TheApp: App {
        @StateObject private var model: TheModel
        
        init() {
            _model = StateObject(wrappedValue: TheModel())
        }
        
        var body: some Scene {
            WindowGroup{
                TheView().environmentObject( model )
            }
        }
    }
    
    struct TheView: View {
        @EnvironmentObject private var model: TheModel
        var body: some View {
            Text("")
                .task {
                    await model.CreateModel()
                }
        }
    }
    
    @MainActor class TheModel: ObservableObject {
        func CreateModel() async {
            // Create model here
        }
    }
}

// MARK: MV pr Apple(?)

func MV3() {
    
    struct TheApp: App {
        @StateObject private var model = Model()
        var body: some Scene{
            WindowGroup {
                TheView().environmentObject(model)
            }
        }
    }
    
    struct TheView: View{
        @EnvironmentObject private var model: Model
        @State private var products: [Product] = []
        
        var body: some View {
            VStack{
                // Product List
            }
            .task {
                products = await Product.all
            }
        }
    }
    
    class Model: ObservableObject{
        @Published var order: Int = 0   
        // lots of published vars
    }
    
    struct Product {
        static var all: [Product] { get async {
            // Populate model from somewhere
            return [] }}
    }
}

// MARK: Factory

struct StampSourcesDBx {
    var name: String
}

protocol StampSourcesDBxFactory {
    func createStampSourcesDBx() -> StampSourcesDBx
}

class MyObjectFactoryx: StampSourcesDBxFactory {
    func createStampSourcesDBx() -> StampSourcesDBx {
        return StampSourcesDBx(name: "My Object")
    }
}

let myStampSourcesDBx = MyObjectFactoryx().createStampSourcesDBx()
