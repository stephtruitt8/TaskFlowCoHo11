//
//  TaskFlowTests.swift
//  TaskFlowTests
//
//  Created by Andres de la Cruz on 9/30/26.
//

import XCTest
@testable import TaskFlowCoHo11

final class TaskFlowTests: XCTestCase {
    
    var viewModel: TaskListViewModel!

    override func setUpWithError() throws {
        viewModel = TaskListViewModel()
    
    }
    
    /// Demo Test: TEST - Function from ViewModel - Action or expeted result
    func test_addTask_increasesTaskCount() {
        // Arrange
        viewModel = TaskListViewModel()
        
        // Act
        viewModel.addTask(title: "Buy groceries")
        
        
        // Assert
        XCTAssertEqual(viewModel.tasks.count, 1)
        
    }
    
    ///Test #2 - Remove a Task
    func test_removeTask_removesCorrectItem() {
        // Arrange
        viewModel.addTask(title: "Task A")
        viewModel.addTask(title: "Task B")
                          
        
        // Act
        viewModel.removeTask(at: 0)
        
        // Assert
        XCTAssertEqual(viewModel.tasks.count, 1)
        XCTAssertEqual(viewModel.tasks.first?.title, "Task B")
        
    }
    
    ///Test #3 - Toggle Completion
    func test_toggleCompletion_flipsIsCompleted() {
        //Arrange?
        viewModel.addTask(title: "Task A")
        let taskId = viewModel.tasks[0].id
        XCTAssertFalse(viewModel.tasks[0].isCompleted)
        
        //Act
        viewModel.toggleCompletion(id: taskId)
        
        //Assert
        XCTAssertTrue(viewModel.tasks[0].isCompleted)
        
    }
    
    /// Test #4 - Blank Titles
    func test_addTask_withEmptyTitle_isIgnored() {
        //Arrange
        let initialCount = viewModel.tasks.count
        
        //Act
        viewModel.addTask(title: "     ")
        
        //Assert
        XCTAssertEqual(viewModel.tasks.count, initialCount, "A blank title should not create a task")
    }
    
    /// Test #5 Insertion Order
    func test_addTask_multipleTasks_maintainsInsertionOrder() {
        // Arrange
        viewModel.addTask(title: "Task A")
        viewModel.addTask(title: "Task B")
        viewModel.addTask(title: "Task C")
        
        // Act
        
        // Assert
        XCTAssertEqual(viewModel.tasks.map(\.title), ["Task A", "Task B", "Task C"])
    }
    
    /// Test #6 Toggling Twice
    func test_toggleCompletion_calledTwice_returnsToIncomplete() {
        // Arrange
        viewModel.addTask(title: "Task A")
        let taskId = viewModel.tasks[0].id
        
        XCTAssertFalse(viewModel.tasks[0].isCompleted)
        
        // Act
        viewModel.toggleCompletion(id: taskId)
        viewModel.toggleCompletion(id: taskId)
        
        // Assert
        XCTAssertFalse(viewModel.tasks[0].isCompleted)
    }
    
    /// Test #7 - Intital State
    func test_newViewModel_startsWithNoTasks() {
        // Arrange
        
        XCTAssertTrue(viewModel.tasks.isEmpty)
        // Act
        
        XCTAssertEqual(viewModel.tasks.count, 0)
        
        // Assert
    
    }
    
    /// Test #8 - Counting completed tasks
    func test_completedCount_countsOnlyCompletedTasks() {
        //Arrange
        viewModel.addTask(title: "Task A")
        viewModel.addTask(title: "Task B")
        viewModel.addTask(title: "Task C")
        
        let taskId1 = viewModel.tasks[0].id
        let taskId3 = viewModel.tasks[2].id
        
        // Act
        
        viewModel.toggleCompletion(id: taskId1)
        viewModel.toggleCompletion(id: taskId3)
        
        // Assert
        XCTAssertEqual(viewModel.completedCount, 2)
        
    }
    
    /// Test #9 -  Removing an invalid index
    func test_removeTask_withInvalidIndex_changesNothing() {
        // Arrange
        viewModel.addTask(title: "Task A")
        viewModel.addTask(title: "Task B")
        
        let initialCount = viewModel.tasks.count
        
        // Act
        
        viewModel.removeTask(at: 5)
        
        // Assert
        XCTAssertEqual(viewModel.tasks.count, initialCount)
        
    }
    
    /// Test #10 - Trimmed titles
    func test_addTask_trimsSurroundingWhiteSpace() {
        // Arrange
        let title = "   Buy Milk   "
        
        // Act
        viewModel.addTask(title: title)
        
        
        // Assert
        XCTAssertEqual(viewModel.tasks[0].title, "Buy Milk")
    }
    
    
    // MARK: Class #2 -- TDD
    
    /// Test #1 -  Default Priority
    func test_addTask_defaultPriorityIsMedium() {
        viewModel.addTask(title: "Task A")
        XCTAssertEqual(viewModel.tasks[0].priority, .medium)
    }

    /// Test #2 - High Priority
    func test_addTask_withHighPriority_storesPriority() {
    
        viewModel.addTask(title: "Task A", priority: .high)
        XCTAssertEqual(viewModel.tasks[0].priority, .high)
    }
    
    /// Test #3 - Sort Priority
    func test_tasks_forPriority_returnOnlyMatchingTasks() {
        
        viewModel.addTask(title: "Task A", priority: .low)
        viewModel.addTask(title: "Task B", priority: .high)
        viewModel.addTask(title: "Task C", priority: .high)
        
        XCTAssertEqual(viewModel.tasks(for: .high).count, 2)
        XCTAssert(viewModel.tasks(for: .high).allSatisfy { $0.priority == .high})
    }
    
    /// Test #4 - Sort Priority High -> low
    func test_taskSortedByPriority_returnsHighFirst() {
        
        viewModel.addTask(title: "Task A", priority: .low)
        viewModel.addTask(title: "Task B", priority: .medium)
        viewModel.addTask(title: "Task C", priority: .high)
        
        let sorted =  viewModel.tasksSortedByPriority
        
        XCTAssertEqual(sorted[0].priority, .high)
        XCTAssertEqual(sorted[1].priority, .medium)
        XCTAssertEqual(sorted[2].priority, .low)
        
    }
    
    /// Test #5 - Favorite by Default
    func test_addTask_defaultFavoriteFalse(){
        
        viewModel.addTask(title: "Task A")
        XCTAssertFalse(viewModel.tasks[0].isFavorite)
        
    }
    
    /// Test #6 -  Toggle Favorite
    func test_toggleFavorite_setIsFavoriteTrue() {
        viewModel.addTask(title: "Task A", priority: .medium)
        let taskId = viewModel.tasks[0].id
        
        viewModel.toggleFavorite(id: taskId)
        
        XCTAssertTrue(viewModel.tasks[0].isFavorite, "true")
    }
    
    /// Test #7 - Listing Favorites
    func test_favoriteTasks_returnsOnlyFavorites() {
        
        viewModel.addTask(title: "Task A", priority: .medium)
        viewModel.addTask(title: "Task B", priority: .medium)
        let starredID = viewModel.tasks[1].id
        
        viewModel.toggleFavorite(id: starredID)
        
        XCTAssertEqual(viewModel.favoriteTasks.count, 1)
        XCTAssertEqual(viewModel.favoriteTasks.first?.title, "Task B")
    }
    
    /// Test #8 Changing a priority
    func test_updatePriority_changesTaskPriority() {
        
        viewModel.addTask(title: "Task A", priority: .low)
        let taskId = viewModel.tasks[0].id
        
        viewModel.updatePriority(id: taskId, priority: .high)
        
        XCTAssertEqual(viewModel.tasks[0].priority, .high)
    }
    
    /// Test #9 Refactoring the sort
    func test_sortTasksByPriority_ordersTasksCorrectly() {

        // Arrange
        viewModel.addTask(title: "Task A", priority: .low)
        viewModel.addTask(title: "Task B", priority: .high)
        viewModel.addTask(title: "Task C", priority: .medium)

        // Act
        viewModel.sortTasksByPriority()

        // Assert
        XCTAssertEqual(viewModel.tasks[0].priority, .high)
        XCTAssertEqual(viewModel.tasks[1].priority, .medium)
        XCTAssertEqual(viewModel.tasks[2].priority, .low)
    }


}
