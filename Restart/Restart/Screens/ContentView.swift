//
//  ContentView.swift
//  Restart
//
//  Created by Swati Gupta on 27/03/25.
//

import SwiftUI

struct ContentView: View {
    
    @AppStorage("onboarding") var isOnboardingViewActive: Bool = true //AppStorage uses the used defaults under the hood - onboarding is the unique key we use to set and get values from storage - actual prop name is isOnboardingViewActive
    
    var body: some View {
        ZStack {
            if isOnboardingViewActive {
                OnboardingView()
            } else {
                HomeView()
            }
        }
    }
}

#Preview {
    ContentView()
}
