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
    var difficulty = 0
    var name: String
    var subject: String
    //days of hw per week 0-5
    var homeworkFrequency = 0
    
    init(difficulty: Int = 0, name: String, subject: String, homeworkFrequency: Int = 0) {
      
        self.difficulty = difficulty
        self.name = name
        self.subject = subject
        self.homeworkFrequency = homeworkFrequency
    }
    
    func update(){
      print(  "\(ref.child("test").accessibilityElementCount())")
    }
    
}
