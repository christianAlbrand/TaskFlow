//
//  TaskFlowTests.swift
//  TaskFlowTests
//
//  Created by Andres de la Cruz on 9/30/26.
//

import XCTest
@testable import TaskFlow

final class TaskFlowTests: XCTestCase {
    
    var viewModel: TaskListViewModel!

    override func setUpWithError() throws {
        viewModel = TaskListViewModel()
    }
    
    
    // Demo Test: Test_FunctionfromViewModel_Action or expected result
    func test_addTask_increasesTaskCount() {
        
        //Arrange
        
        //Act
        viewModel.addTask(title: "Buy groceries")
        
        //Assert
        XCTAssertEqual(viewModel.tasks.count, 1)
        
    }
    
    func test_removeTask_removesCorrectItem(){
        
        //Arrange
        viewModel.addTask(title: "task A")
        viewModel.addTask(title: "task B")
        
        // Act
        viewModel.removeTask(at: 0)
        
        // Assert
        XCTAssertEqual(viewModel.tasks.count, 1)
        XCTAssertEqual(viewModel.tasks.first?.title, "task B")
    }
    
    func test_toggleCompletion_flipsIsCompleted(){
        //Arrange
        
        viewModel.addTask(title: "task A")
        let taskId = viewModel.tasks[0].id
        XCTAssertFalse(viewModel.tasks[0].isCompleted)
        
        viewModel.toggleCompletion(id: taskId)
        
        XCTAssertTrue(viewModel.tasks[0].isCompleted)
    }
    
    func test_addTask_withEmptyTitle_isIgnored(){
        // Arrange
        let initialCount = viewModel.tasks.count
        
        // Act
        viewModel.addTask(title: "     ")
        
        // Assert
        XCTAssertEqual(viewModel.tasks.count, initialCount, "Task should not be added when title is empty")
    }
    
    func test_addTask_multipleTasks_maintainsInsertionOrder(){
        
        viewModel.addTask(title: "task A")
        viewModel.addTask(title: "task B")
        viewModel.addTask(title: "task C")
        
        XCTAssertEqual(viewModel.tasks.map(\.title), ["task A", "task B", "task C"])
    }
    
    func test_toggleCompletion_calledTwice_returnToIncomplete(){
        viewModel.addTask(title: "task A")
        
        let taskId = viewModel.tasks[0].id
        
        viewModel.toggleCompletion(id: taskId)
        viewModel.toggleCompletion(id: taskId)
        
        XCTAssertFalse(viewModel.tasks[0].isCompleted)
    }
    
    func test_newViewModel_startsWithNoTasks() {
        // Assert
        XCTAssertTrue(viewModel.tasks.isEmpty)
        XCTAssertEqual(viewModel.completedCount, 0)
    }
    
    func test_completedCount_countsOnlyCompletedTasks() {
        // Arrange
        viewModel.addTask(title: "Task A")
        viewModel.addTask(title: "Task B")
        viewModel.addTask(title: "Task C")

        // Act
        viewModel.toggleCompletion(id: viewModel.tasks[0].id)
        viewModel.toggleCompletion(id: viewModel.tasks[1].id)

        // Assert
        XCTAssertEqual(viewModel.completedCount, 2)
    }
    
    func test_removeTask_withInvalidIndex_changesNothing() {
        // Arrange
        viewModel.addTask(title: "Task A")
        viewModel.addTask(title: "Task B")
        let originalTasks = viewModel.tasks

        // Act
        viewModel.removeTask(at: 5)

        // Assert
        XCTAssertEqual(viewModel.tasks, originalTasks)
    }
    
    func test_addTask_trimsSurroundingWhitespace() {
        // Arrange
        viewModel.addTask(title: " Buy milk ")

        // Assert
        XCTAssertEqual(viewModel.tasks.count, 1)
        XCTAssertEqual(viewModel.tasks.first?.title, "Buy milk")
    }
    
    // MARK: class #2 -- TDD
    
    func test_addTask_defaultPriorityIsMedium(){
        viewModel.addTask(title: "task A")
        XCTAssertEqual(viewModel.tasks[0].priority, .medium)
    }
    
    func test_addTask_withHighPriority_storesPriority(){
        viewModel.addTask(title: "task A", priority: .high)
        XCTAssertEqual(viewModel.tasks[0].priority, .high)
    }
    
    func test_tasks_forPriority_returnsOnlyMatchingTasks(){
        viewModel.addTask(title: "task A", priority: .high)
        viewModel.addTask(title: "task B", priority: .low)
        viewModel.addTask(title: "task F", priority: .high)

        
        XCTAssertEqual(viewModel.tasks(for: .high).count, 2)
        XCTAssert(viewModel.tasks(for: .high).allSatisfy{ $0.priority == .high})
    }
    
    func test_taskSortedByPriority_returnsHighFirst(){
        viewModel.addTask(title: "task A", priority: .low)
        viewModel.addTask(title: "task B", priority: .medium)
        viewModel.addTask(title: "task C", priority: .high)
        
        let sorted = viewModel.tasksSortedByPriority
        
        XCTAssertEqual(sorted[0].priority, .high)
        XCTAssertEqual(sorted[1].priority, .medium)
        XCTAssertEqual(sorted[2].priority, .low)

    }
    
    func test_addTask_defaultFavoriteFalse(){
        viewModel.addTask(title: "task A")
        XCTAssertFalse(viewModel.tasks[0].isFavorite)
    }
    
    func test_toggleFavorite_setsIsFavoriteTrue(){
        viewModel.addTask(title: "task A")
        let taskId = viewModel.tasks[0].id
        viewModel.toggleFavorite(id: taskId)
        XCTAssertTrue(viewModel.tasks[0].isFavorite, "true")
    }
    
    func test_toggleFavoriteTwice_setsIsFavoriteFalse(){
        viewModel.addTask(title: "task A")
        let taskId = viewModel.tasks[0].id
        viewModel.toggleFavorite(id: taskId)
        viewModel.toggleFavorite(id: taskId)
        XCTAssertFalse(viewModel.tasks[0].isFavorite, "false")
    }
    
    
    func test_favoritetasks_returnsOnlyFavorites(){
        viewModel.addTask(title: "task A")
        viewModel.addTask(title: "task B")
        let storedID = viewModel.tasks[1].id
        
        viewModel.toggleFavorite(id: storedID)
        
        XCTAssertEqual(viewModel.favoriteTask.count, 1)
        XCTAssertEqual(viewModel.favoriteTask.first?.title, "task B")

    }
    
    func test_updatePriority_changesTaskPriority() {
        // Arrange
        viewModel.addTask(title: "Task A")
        let taskId = viewModel.tasks[0].id

        // Act
        viewModel.updatePriority(id: taskId, priority: .low)

        // Assert
        XCTAssertEqual(viewModel.tasks[0].priority, .low)
    }
    
    
    
    func test_loadTasks_returnStubbedTasks(){
        let viewModel = TaskListViewModel(service: StubTaskService())
        
        viewModel.loadTasks()
        
        XCTAssertEqual(viewModel.tasks.count, 3)
    }
    
    func test_loadTasks_withCustomStubbedData_returnsTheData() {
        let customTasks = [TaskItem(title: "Only one task", priority: .high)]
        let viewModel = TaskListViewModel(service: StubTaskService(stubbedTasks: customTasks))
        
        viewModel.loadTasks()
        
        XCTAssertEqual(viewModel.tasks.first?.title, "Only one task")
    }
    
    // test live mock
    func test_removeTasks_callsServiceDeleteExactlyOne() {
        let mockService = MockTaskService(tasksToReturn: [TaskItem(title: "Sample", priority: .medium)])
        let viewModel = TaskListViewModel(service: mockService)
        
        viewModel.loadTasks()
        viewModel.removeTask(at: 0)
        
        XCTAssertEqual(mockService.deleteCallCount, 1)
    }
    
    // test mock
    func test_addTask_withDueDate_scheduleReminderExacltyOnce() {
        let mockScheduler = MockNotificationScheduler()
        let viewModel = TaskListViewModel(notificationScheduler: mockScheduler)
        
        viewModel.addTask(title: "Buy milk", dueDate: Date().addingTimeInterval(3600))
        
        XCTAssertEqual(mockScheduler.scheduleCallCount, 1)
    }
    
    /// test fake
    func test_isOverdue_whenNowIsAfterDueDate_returnsFalse() {
        let due = Date(timeIntervalSince1970: 1_000_000)
        let viewModel = TaskListViewModel(clock: FakeClock(fixedNow: due.addingTimeInterval(60)))
        
        viewModel.addTask(title: "pAY RENT", dueDate: due)
        
        XCTAssertFalse(viewModel.isOverdue(viewModel.tasks[0]))
    }
    
    func test_addTask_taskWithNoDueDate_doesNotScheduleReminder() {
        let mockScheduler = MockNotificationScheduler()
        let viewModel = TaskListViewModel(notificationScheduler: mockScheduler)

        viewModel.addTask(title: "Pay bills")
        XCTAssertEqual(mockScheduler.scheduleCallCount, 0)
        
    }
}
