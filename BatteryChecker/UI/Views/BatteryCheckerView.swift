//
//  BatteryCheckerView.swift
//  BatteryChecker
//
//  Created by MaxK on 08.08.2025.
//

import SwiftUI

/// View that displays and controls battery monitoring
struct BatteryCheckerView: View {
    
    // MARK: - Properties
    
    @StateObject private var viewModel = BatteryCheckerViewModel()
    
    // MARK: - Body
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Battery Monitor")
                .font(.title.bold())
            
            Button {
                if !viewModel.isMonitoring {
                    viewModel.startMonitoring()
                } else {
                    viewModel.stopMonitoring()
                }
            } label: {
                Text(viewModel.isMonitoring ? "Stop Monitoring" : "Start Monitoring")
                    .padding()
                    .background(viewModel.isMonitoring ? Color.red : Color.green)
                    .cornerRadius(10)
                    .foregroundColor(.white)
            }
        }
        .padding()
    }
}

#Preview {
    BatteryCheckerView()
}
