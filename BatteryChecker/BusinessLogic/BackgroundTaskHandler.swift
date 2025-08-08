//
//  BackgroundTaskHandler.swift
//  BatteryChecker
//
//  Created by MaxK on 08.08.2025.
//

import UIKit

/// Helper to manage background task
final class BackgroundTaskHandler {
    
    // MARK: - Properties
    
    private var taskID: UIBackgroundTaskIdentifier = .invalid
    
    // MARK: - Public API

    /// Starts a background task
    func startTask(named name: String) {
        taskID = UIApplication.shared.beginBackgroundTask(withName: name) {
            self.endTask()
        }
    }
    
    /// Ends the background task if active
    func endTask() {
        if taskID != .invalid {
            UIApplication.shared.endBackgroundTask(taskID)
            taskID = .invalid
        }
    }
}
