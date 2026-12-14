//
//  TaskListViewModel.swift
//  TaskFlow
//
//  Created by Andres de la Cruz on 9/30/26.
//

import Foundation
import Combine

class TaskListViewModel: ObservableObject {
    @Published var tasks: [TaskItem] = []
    private let service: TaskServiceProtocol
    private let notificationScheduler: NotificationSchedulingProtocol
    private let clock: ClockProtocol
    
    
    init(service: TaskServiceProtocol = TaskService(),
         notificationScheduler: NotificationSchedulingProtocol = NotificationScheduler(),
         clock: ClockProtocol = SystemClock()
    ) {
        self.service = service
        self.notificationScheduler = notificationScheduler
        self.clock = clock
    }
    
    //MARK:  class #3 stubs mocks
    func loadTasks(){
        tasks = service.fetchTasks()
    }
    
    func isOverdue(_ task: TaskItem) -> Bool {
        task.isOverdue(now: clock.now())
    }
    
    /// Delete task function
    func removeTask(at index: Int) {
        guard tasks.indices.contains(index) else { return }
        let removedId = tasks[index].id
        tasks.remove(at: index)
        service.delete(id: removedId)
    }
    
    // MARK: Class #1 Functions
    /// Add task function
    func addTask(title: String, priority: Priority = .medium, dueDate: Date? = nil) {
        let trimmedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedTitle.isEmpty else { return }
        let task = TaskItem(title: trimmedTitle, priority: priority, dueDate: dueDate)
        
        tasks.append(TaskItem(title: trimmedTitle, priority: priority))
        if dueDate != nil {
            notificationScheduler.schedulingReminder(for: task)
        }
    }
    
    
    
    /// Toggle completion function
    func toggleCompletion(id: UUID) {
        guard let index = tasks.firstIndex(where: { $0.id == id }) else { return }
        tasks[index].isCompleted.toggle()
    }
    
    /// Completed count text
    var completedCount: Int {
        tasks.filter { $0.isCompleted }.count
    }
    
    // MARK: class #2 Functions
    
    func tasks(for priority: Priority) -> [TaskItem] {
        tasks.filter { $0.priority == priority}
    }
    
    var tasksSortedByPriority: [TaskItem] {
        let order: [Priority] = [.high, .medium, .low]
        
        return tasks.sorted{
            guard let i = order.firstIndex(of: $0.priority),
                   let j = order.firstIndex(of: $1.priority)
                    else { return false}
            return i < j
        }
    }
    
    func toggleFavorite(id: UUID) {
        guard let index = tasks.firstIndex(where: { $0.id == id }) else { return }
        tasks[index].isFavorite.toggle()
    }
    
    var favoriteTask: [TaskItem] {
        tasks.filter {$0.isFavorite}
    }
    
}
