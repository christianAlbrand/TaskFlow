//
//  NotificationSchedulingProtocol.swift
//  TaskFlow
//
//  Created by Christian-SDGKU on 12/12/26.
//

import Foundation

protocol NotificationSchedulingProtocol {
    func schedulingReminder(for task: TaskItem)
}

class NotificationScheduler: NotificationSchedulingProtocol {
    func schedulingReminder(for task: TaskItem) {
        // the real user notification goes here
    }
}
