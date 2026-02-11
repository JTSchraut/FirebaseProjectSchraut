//
//  Professor.swift
//  FirebaseProjectSchraut
//
//  Created by JAMES SCHRAUT on 2/4/26.
//

import Foundation
import Firebase
import FirebaseCore
import FirebaseAuth
import FirebaseDatabase
import FirebaseFirestore
class Course{
    var ref = Database.database().reference()
    var difficulty = 0.0
    var name: String
    
    var teacher: String
   
    var review: String
    
    init(dict: [String : Any]) {
        name = dict["name"] as! String
        teacher = dict["teacher"] as! String
        review = dict["review"] as! String
        difficulty = dict["difficulty"] as? Double ?? -1.0
        
    }
    
    init(difficulty: Float, name: String, teacher: String, review: String) {
        self.teacher = teacher
        self.difficulty = Double(difficulty)
        self.name = name

        self.review = review
    }
    
    func update(){
      
    }
    
    func save(){
        let dict = ["name":name,  "difficulty":difficulty,  "teacher":teacher, "review": review] as [String : Any]
        ref.child("CourseReviews").childByAutoId().setValue(dict)
    }
    
}
