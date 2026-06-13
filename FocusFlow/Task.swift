//
//  Task.swift
//  FocusFlow
//
//  Created by Vincent Hunter on 5/23/26.
//

import Foundation
import UIKit

struct Task: Codable {
    let id: Int?
    var title: String
    var priority: Priority
    var dueDate: String
    var isCompleted: Bool
    var userId: Int
    var createdAt: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case userId = "user_id"
        case priority
        case dueDate = "due_date"
        case isCompleted = "is_completed"
        case createdAt = "created_at"
        
    }
    
    init(title: String, priority: Priority, dueDate: String, userId: Int) {
        self.id = nil
        self.title = title
        self.priority = priority
        self.dueDate = dueDate
        self.isCompleted = false
        self.userId = userId
        self.createdAt = nil
        
    }
    
    enum Priority: String, Codable {
        case low = "low"
        case medium = "medium"
        case high = "high"
        
        var color: UIColor {
            switch self {
            case .low: return .systemBlue
            case .medium: return .systemOrange
            case .high: return .systemRed
            }
        }
    }
    
}
