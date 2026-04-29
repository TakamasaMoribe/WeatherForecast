//
//  ContentView.swift
//  WeatherForecast
//
//  Created by 森部高昌 on 2026/04/29.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        
        HStack {
            DayForecast(day: "Mon", isRainy: false,high:70,low:50)
            DayForecast(day: "Tue", isRainy: true,high:60,low:40)
        }
        
    }
}

struct DayForecast: View {
    let day: String
    let isRainy: Bool
    let high: Int
    let low: Int
    
    var iconName: String {
        if isRainy {
            return "cloud.rain.fill"
        }else {
            return "sun.max.fill"
        }
    }
    
    var iconColor: Color {
        if isRainy {
            return Color.blue
        }else {
            return Color.red
        }
    }
    
    var body: some View {
        VStack {
            Text(day)
                .font(Font.largeTitle.bold())
            Image(systemName: iconName)
                .foregroundStyle(iconColor)
                .font(.system(size: 100))
                .padding(5)
            Text("High:\(high)º")
                .fontWeight(Font.Weight.bold)
            Text("Low:\(low)º")
                .fontWeight(Font.Weight.regular)
                .foregroundStyle(Color.secondary)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
