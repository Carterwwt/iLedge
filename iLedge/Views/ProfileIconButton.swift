//
//  ProfileIconButton.swift
//  iLedge
//
//  Created by Wentao Wang on 2025-11-24.
//

import SwiftUI

struct ProfileIconButton: View {
    @Environment(\.colorScheme) var colorScheme
    
    var textColor: Color {
        AppConfig.Colors.primaryText(for: colorScheme)
    }
    
    var body: some View {
        NavigationLink(value: NavigationDestination.settings) {
            Text("WW")
                .font(AppConfig.Fonts.system(size: AppConfig.Fonts.caption, weight: AppConfig.Fonts.semibold))
                .foregroundColor(textColor)
                .contentShape(Circle())
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    ProfileIconButton()
}

