//
//  BatteryCheckerViewModel.swift
//  BatteryChecker
//
//  Created by MaxK on 08.08.2025.
//

import Foundation

/// ViewModel managing battery monitoring and data sending
class BatteryCheckerViewModel: ObservableObject {
    
    
    // MARK: - Services
    private let batteryService: BatteryService
    private let networkService: NetworkService
    private let backgroundTaskHandler: BackgroundTaskHandler
    
    // MARK: - Properties
    
    private var timer: Timer?
    
    @Published var isMonitoring = false
    
    // MARK: - Init
    
    init(
        batteryService: BatteryService = BatteryService(),
        networkService: NetworkService = NetworkService(),
        backgroundTaskHandler: BackgroundTaskHandler = BackgroundTaskHandler()
    ) {
        self.batteryService = batteryService
        self.networkService = networkService
        self.backgroundTaskHandler = backgroundTaskHandler
    }
    
    // MARK: - Public API

    /// Starts battery monitoring and background task
    func startMonitoring() {
        guard !isMonitoring else { return }
        
        backgroundTaskHandler.startTask(named: "BatteryChecker")
        isMonitoring = true
        
        timer = Timer.scheduledTimer(withTimeInterval: 3, repeats: true) { [weak self] _ in
            self?.collectAndSendData()
        }
        
        collectAndSendData()
    }
    
    /// Stops battery monitoring and background task
    func stopMonitoring() {
        timer?.invalidate()
        timer = nil
        isMonitoring = false
        backgroundTaskHandler.endTask()
    }
    
    /// Fetches and sends current battery data
    private func collectAndSendData() {
        let data = batteryService.getBatteryData()
        networkService.sendBatteryData(data) { success in
            print("Data sended: \(success), level: \(data.batteryLevel)")
        }
    }
}
