//
//  ReviewView.swift
//  FirebaseProjectSchraut
//
//  Created by JAMES SCHRAUT on 2/5/26.
//

import SwiftUI
import FirebaseAuth
import FirebaseDatabase
import FirebaseCore
import FirebaseFirestore

struct ReviewView: View {
    var ref = Database.database().reference()
  @State var reviews : [Course] = []
    var body: some View {
        VStack{
            
            List {
                ForEach(0..<reviews.count, id: \.self){
                    reviewIndex in
                    VStack{
                        Text("Class: \(reviews[reviewIndex].name)")
                        Text("Teacher: \(reviews[reviewIndex].teacher)")
                        Text("Review: \(reviews[reviewIndex].review)")
                        Text("Difficulty \(reviews[reviewIndex].difficulty, specifier: "%.1f")")
                    }
                }
            }
        }.onAppear {
            ref.child("CourseReviews").observe(.childAdded) { snapshot in
               let snap = snapshot.value as! [String : Any]
                let tempCourse = Course(dict: snap)
                reviews.append(tempCourse)
            }
        }
    }
}

#Preview {
    ReviewView()
}
