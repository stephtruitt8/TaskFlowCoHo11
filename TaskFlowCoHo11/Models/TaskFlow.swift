//
//  Models.swift
//  TaskFlowCoHo11
//
//  Created by Stephen Truitt on 12/7/26.
//

import Foundation

struct TaskItem: Identifiable, Equatable {
    var id: UUID = UUID()
    var title: String
    var isCompleted: Bool = false
}
