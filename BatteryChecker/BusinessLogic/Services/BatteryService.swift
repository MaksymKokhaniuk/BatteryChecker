//
//  BatteryService.swift
//  BatteryChecker
//
//  Created by MaxK on 08.08.2025.
//

import UIKit

/// Service responsible for accessing device battery level
final class BatteryService {
    
    // MARK: - Init
    
    init() {
        UIDevice.current.isBatteryMonitoringEnabled = true
    }
    
    // MARK: - Public API

    /// Returns current battery level
    func getBatteryData() -> BatteryData {
        return BatteryData(batteryLevel: UIDevice.current.batteryLevel)
    }
}
