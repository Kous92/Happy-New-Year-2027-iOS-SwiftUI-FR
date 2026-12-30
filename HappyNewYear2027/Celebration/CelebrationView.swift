//
//  CelebrationView.swift
//  HappyNewYear2027
//
//  Created by Koussaïla Ben Mamar on 05/12/2026.
//

import SwiftUI
import Observation

struct CelebrationView: View {
    let viewModel = CelebrationViewModel()
    @Environment(\.dismiss) var dismiss
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    
    var body: some View {
        GeometryReader { geometry in
            let hasRegularWidth = horizontalSizeClass == .regular
            let usesLandscapeImage = geometry.size.width > geometry.size.height || hasFoldableDisplay(in: geometry)

            ZStack {
                if viewModel.checkImage() {
                    Image(usesLandscapeImage ? viewModel.image + "Landscape" : viewModel.image)
                        .resizable()
                        .ignoresSafeArea(.all)
                        .transition(.opacity)
                        .opacity(viewModel.showImage ? 1 : 0)
                        .zIndex(1)
                }

                ZStack(alignment: .topLeading) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "arrow.left")
                            .foregroundStyle(.image(Image("GoldFoil")))
                            .font(.system(size: 40, weight: .semibold))
                            .glowBorder(color: .black, lineWidth: 3)
                            .padding(10)
                    }
                    .transaction { transaction in
                        transaction.animation = nil
                    }
                    .glassEffect(.clear.interactive())
                    .padding(12)

                    if viewModel.showMainText {
                        VStack(spacing: 10) {
                            Text("happyNewYear")
                                .font(.scalableSystem(
                                    size: min(
                                        Constants.HappyNewYearAnimation.happyNewYearFontSize,
                                        geometry.size.width * (hasRegularWidth ? 0.12 : 0.15),
                                        geometry.size.height * 0.12
                                    ),
                                    weight: .semibold,
                                    textStyle: .title1
                                ))
                                .foregroundStyle(.image(Image("GoldFoil")))
                                .glowBorder(color: .black, lineWidth: 2)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 12)

                            Text("2027")
                                .font(.scalableSystem(
                                    size: min(
                                        Constants.HappyNewYearAnimation.yearFontSize,
                                        geometry.size.width * (hasRegularWidth ? 0.22 : 0.25),
                                        geometry.size.height * 0.3
                                    ),
                                    weight: .semibold,
                                    textStyle: .title1
                                ))
                                .foregroundStyle(.image(Image("GoldFoil")))
                                .glowBorder(color: .black, lineWidth: 2)
                        }
                        .accessibilityElement(children: .combine)
                        .accessibilityLabel(String(localized: "happyNewYear") + " 2026")
                        .frame(maxWidth: geometry.size.width * 0.9)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    }

                    if viewModel.showSecondText {
                        VStack {
                            Spacer()
                            Text(LocalizedStringKey(viewModel.newYearMessage))
                                .font(.scalableSystem(
                                    size: min(
                                        Constants.HappyNewYearAnimation.messageFontSize,
                                        geometry.size.width * (hasRegularWidth ? 0.07 : 0.09),
                                        geometry.size.height * 0.1
                                    ),
                                    weight: .semibold,
                                    textStyle: .title3
                                ))
                                .foregroundStyle(.image(Image("GoldFoil")))
                                .glowBorder(color: .black, lineWidth: 2)
                                .transition(.opacity)
                                .opacity(viewModel.showSecondText ? 1 : 0)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 12)
                            Spacer().frame(height: geometry.size.height * Constants.HappyNewYearAnimation.messageBottomPaddingFraction)
                        }
                        .accessibilityLabel(Text(LocalizedStringKey(viewModel.newYearMessage)))
                        .frame(maxWidth: geometry.size.width * 0.9)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    }
                }
                .frame(width: geometry.size.width, height: geometry.size.height, alignment: .topLeading)
                .zIndex(2)
            }
        }
        .task {
            await viewModel.initData()
            
            withAnimation(Animation.easeInOut(duration: 2)) {
                viewModel.triggerAction(action: .showImage)
            }
            
            Task {
                try await Task.sleep(nanoseconds: 1 * 1_000_000_000)
                
                withAnimation(Animation.easeInOut(duration: 2)) {
                    viewModel.triggerAction(action: .showMainText)
                }
            }
            
            Task {
                try await Task.sleep(nanoseconds: 2 * 1_000_000_000)
                
                withAnimation(Animation.easeInOut(duration: 2)) {
                    viewModel.triggerAction(action: .showSecondText)
                }
            }
        }
        .onReceive(viewModel.timer) { _ in
            viewModel.seconds += 1
            if viewModel.seconds % 8 == 0 {
                switchImageAnimation()
            }
        }.background(.black)
    }
    
    private func hasFoldableDisplay(in geometry: GeometryProxy) -> Bool {
        if #available(iOS 27.1, *) {
            return !geometry.reservedRegions(
                kind: .division,
                options: .includeInactive
            ).isEmpty
        }

        return false
    }

    private func switchImageAnimation() {
        // 1) Effet de fondu de 1 seconde
        withAnimation(Animation.easeInOut(duration: 1)) {
            viewModel.update(action: .transition)
        }
        
        // 2) Apparition de l'image suivante 2 secondes après
        Task {
            try await Task.sleep(nanoseconds: 1 * 1_000_000_000)
            
            withAnimation(Animation.easeInOut(duration: 2)) {
                viewModel.update(action: .showImage)
            }
        }
        
        // 3) Apparition du message secondaire 2 secondes après
        Task {
            try await Task.sleep(nanoseconds: 2 * 1_000_000_000)
            
            withAnimation(Animation.easeInOut(duration: 2)) {
                viewModel.update(action: .showSecondText)
            }
        }
    }
}

#Preview("Celebration (English)") {
    CelebrationView()
        .preferredColorScheme(.dark)
        .environment(\.locale, Locale(identifier: "en"))
}

#Preview("Celebration (Français)") {
    CelebrationView()
        .preferredColorScheme(.dark)
        .environment(\.locale, Locale(identifier: "fr"))
}

#Preview("Celebration (Kabyle)") {
    CelebrationView()
        .preferredColorScheme(.dark)
        .environment(\.locale, Locale(identifier: "kab-DZ"))
}
