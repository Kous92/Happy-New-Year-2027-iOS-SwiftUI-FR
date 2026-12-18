//
//  CountdownView.swift
//  HappyNewYear2027
//
//  Created by Koussaïla Ben Mamar on 05/12/2026.
//

import SwiftUI
import Combine

struct CountdownView: View {
    @Bindable var viewModel = CountdownViewModel()
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    
    var body: some View {
        GeometryReader { geometry in
            let hasRegularWidth = horizontalSizeClass == .regular
            let useLandscapeBackground = geometry.size.width > geometry.size.height || hasRegularWidth
            let countdownFontSize = min(
                geometry.size.width * (hasRegularWidth ? 0.32 : 0.42),
                geometry.size.height * 0.32,
                Constants.Countdown.countdownFontSize
            )

            ZStack {
                Image(useLandscapeBackground ? "HappyNewYearGoldLandscape" : "HappyNewYearGold")
                    .resizable()
                    .ignoresSafeArea()

                Text("\(viewModel.countdownSeconds)")
                    .font(.system(size: countdownFontSize, weight: .medium))
                    .foregroundStyle(.image(Image("GoldFoil")))
                    .glowBorder(color: .black, lineWidth: 2)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .hide(isHidden: !viewModel.countdownEnabled)
                    .onReceive(viewModel.timer) { _ in
                        Task {
                            await viewModel.updateCountdown()
                        }
                    }
                    .accessibilityLabel("\(viewModel.countdownSeconds)")
            }
            .overlay(alignment: .bottom) {
                Button {
                    viewModel.setCountdown()

                    withAnimation {
                        viewModel.countdownEnabled.toggle()
                    }

                    viewModel.timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
                } label: {
                    GoldenButton()
                }
                .frame(maxWidth: geometry.size.width * (hasRegularWidth ? 0.5 : 0.72))
                .padding(.bottom, max(12, geometry.size.height * Constants.Countdown.buttonBottomPaddingFraction))
                .hide(isHidden: viewModel.hideButton)
            }
            .fullScreenCover(isPresented: $viewModel.showSecondScreen) {
                withAnimation {
                    CelebrationView()
                }
            }
        }
        .background(.black)
        .task {
            await viewModel.fetchData()
        }
    }
}

#Preview("Countdown (English)") {
    CountdownView()
        .preferredColorScheme(.dark)
        .environment(\.locale, Locale(identifier: "en"))
}

#Preview("Countdown (Français)") {
    CountdownView()
        .preferredColorScheme(.dark)
        .environment(\.locale, Locale(identifier: "fr"))
}

#Preview("Countdown (Kabyle)") {
    CountdownView()
        .preferredColorScheme(.dark)
        .environment(\.locale, Locale(identifier: "kab-DZ"))
}
