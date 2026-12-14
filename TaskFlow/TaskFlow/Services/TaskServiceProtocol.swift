//
//  TaskServiceProtocol.swift
//  TaskFlow
//
//  Created by Christian-SDGKU on 12/12/26.
//

import Foundation

protocol TaskServiceProtocol {
    func fetchTasks() -> [TaskItem]
    func delete(id: UUID)
}

class TaskService: TaskServiceProtocol {
    func fetchTasks() -> [TaskItem] { [] }
    func delete(id: UUID) {
        
    }
}

class StubTaskService: TaskServiceProtocol {
    private let stubbedTasks: [TaskItem]
    init(stubbedTasks: [TaskItem] = [
        TaskItem(title: "task A", priority: .medium),
        TaskItem(title: "task B", priority: .medium),
        TaskItem(title: "task C", priority: .medium)

    ]) { self.stubbedTasks = stubbedTasks }
    
    func fetchTasks() -> [TaskItem] {
        stubbedTasks
    }
    
    func delete(id: UUID){
        
    }
}
