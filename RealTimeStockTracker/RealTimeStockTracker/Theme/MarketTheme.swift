//
//  MarketTheme.swift
//  RealTimeStockTracker
//
//  Created by Fazil P on 05/04/2026.



import SwiftUI

enum MarketTheme {
    static let surface = Color(hex: 0x020617)
    static let surfaceContainer = Color(hex: 0x0f172a)
    static let surfaceContainerHigh = Color(hex: 0x1e293b)
    static let surfaceContainerHighest = Color(hex: 0x334155)
    static let primary = Color(hex: 0x3b82f6)
    static let primaryContainer = Color(hex: 0x2563eb)
    static let onSurface = Color(hex: 0xf8fafc)
    static let onSurfaceVariant = Color(hex: 0x94a3b8)
    static let outline = Color(hex: 0x334155)
    static let secondary = Color(hex: 0x22c55e)
    static let secondaryContainer = Color(hex: 0x064e3b)
    static let tertiary = Color(hex: 0xf43f5e)
    static let topBarBackground = Color(hex: 0x020617).opacity(0.92)
}

extension Color {
    init(hex: UInt32, alpha: Double = 1) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: alpha
        )
    }
}

struct GlassCard: ViewModifier {
    var cornerRadius: CGFloat = 16

    func body(content: Content) -> some View {
        content
            .background {
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(MarketTheme.surfaceContainer.opacity(0.6))
                    .background {
                        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                            .fill(.ultraThinMaterial)
                    }
            }
            .overlay {
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(MarketTheme.outline.opacity(0.45), lineWidth: 0.5)
            }
    }
}

extension View {
    func glassCard(cornerRadius: CGFloat = 16) -> some View {
        modifier(GlassCard(cornerRadius: cornerRadius))
    }
}
