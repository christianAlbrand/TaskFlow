//
//  FakeClock.swift
//  TaskFlow
//
//  Created by Christian-SDGKU on 12/12/26.
//

import Foundation
@testable import TaskFlow

struct FakeClock: ClockProtocol {
    let fixedNow: Date
    func now() -> Date {
        fixedNow
    }
}
