//
//  Task.swift
//  FocusFlow
//
//  Created by Vincent Hunter on 5/23/26.
//

import Foundation
import UIKit

struct Task {
    let id: UUID
    var title: String
    var priority: Priority
    var dueDate: Date
    var isCompleted: Bool
    
    init(title: String, priority: Priority, dueDate: Date = Date()) {
        self.id = UUID()
        self.title = title
        self.priority = priority
        self.dueDate = dueDate
        self.isCompleted = false
        
    }
    
    enum Priority: String {
        case low = "Low"
        case medium = "Medium"
        case high = "High"
        
        var color: UIColor {
            switch self {
            case .low: return .systemBlue
            case .medium: return .systemOrange
            case .high: return .systemRed
            }
        }
    }
    
}
