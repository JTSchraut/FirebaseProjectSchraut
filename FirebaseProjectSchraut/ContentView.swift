//
//  ContentView.swift
//  FirebaseProjectSchraut
//
//  Created by JAMES SCHRAUT on 2/4/26.
//

import SwiftUI
import FirebaseCore
import FirebaseAuth
import FirebaseDatabase
import FirebaseFirestore

var ref = Database.database().reference()

struct ContentView: View {
    @State var textIN = ""
    @State var reviewIN = ""
    @State var teacherIN = ""
    @State var difficulty = 0.0
    @State var tempClass = Course(difficulty: 0,name: "test", teacher: "test",review: "test")
    var body: some View {
        NavigationStack{
            VStack {
                Text("CLC course reviews")
                    .font(.largeTitle)
                Spacer()
                TextField("Input name", text: $textIN)
                    .frame(width: 250)
                TextField("Input Teacher", text: $teacherIN)
                    .frame(width: 250)
                TextField("Input your review", text: $reviewIN)
                    .frame(width: 250)
                Slider(value: $difficulty, in: 0...10, step: 0.2)
                Text("Difficulty: \(difficulty, specifier: "%.1f")/10")
                Button{
                    tempClass = Course(difficulty: Float(difficulty), name: textIN, teacher: teacherIN, review: reviewIN)
                    tempClass.save()
                }label: {
                    ZStack{
                        Circle()
                            .frame(width: 100)
                            .foregroundStyle(.green)
                        Text("Save")
                            .foregroundStyle(.purple)
                        
                    }
                    
                }
                Spacer()
                NavigationLink("See Reviews", destination: ReviewView())
            }
            .padding()
            
        }
    }
}

#Preview {
    ContentView()
}
