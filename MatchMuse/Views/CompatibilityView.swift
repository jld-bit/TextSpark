import SwiftUI

struct CompatibilityView: View {
    @EnvironmentObject private var viewModel: CompatibilityViewModel
    @State private var revealProgress: CGFloat = 0

    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [.pink.opacity(0.85), .purple.opacity(0.75), .orange.opacity(0.7)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 20) {
                        header
                        inputCard
                        resultCard
                        disclaimer
                        savedResultsSection
                    }
                    .padding(20)
                }
            }
            .navigationTitle("Match Muse")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private var header: some View {
        VStack(spacing: 8) {
            Text("Love Score Lab")
                .font(.largeTitle.weight(.heavy))
                .foregroundStyle(.white)
                .shadow(radius: 3)

            Text("Pick two names and reveal a playful compatibility score.")
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.92))
                .multilineTextAlignment(.center)
        }
    }

    private var inputCard: some View {
        VStack(spacing: 14) {
            TextField("First name", text: $viewModel.firstName)
                .textInputAutocapitalization(.words)
                .padding()
                .background(.white.opacity(0.95), in: RoundedRectangle(cornerRadius: 12))

            TextField("Second name", text: $viewModel.secondName)
                .textInputAutocapitalization(.words)
                .padding()
                .background(.white.opacity(0.95), in: RoundedRectangle(cornerRadius: 12))

            Button {
                viewModel.generate()
                revealProgress = 0
                withAnimation(.easeOut(duration: 1.1)) {
                    revealProgress = 1
                }
            } label: {
                Label("Calculate Match", systemImage: "sparkles.heart.fill")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .foregroundStyle(.white)
                    .background(
                        LinearGradient(colors: [.red, .pink], startPoint: .leading, endPoint: .trailing),
                        in: RoundedRectangle(cornerRadius: 14)
                    )
            }
            .disabled(!viewModel.canGenerate)
            .opacity(viewModel.canGenerate ? 1 : 0.5)
        }
        .padding(16)
        .background(.white.opacity(0.18), in: RoundedRectangle(cornerRadius: 18))
    }

    private var resultCard: some View {
        VStack(spacing: 12) {
            if let result = viewModel.currentResult {
                Text(result.pairTitle)
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(.white)

                ZStack {
                    Circle()
                        .stroke(.white.opacity(0.3), lineWidth: 12)
                        .frame(width: 130, height: 130)

                    Circle()
                        .trim(from: 0, to: revealProgress * CGFloat(result.score) / 100)
                        .stroke(
                            AngularGradient(colors: [.yellow, .orange, .red, .pink], center: .center),
                            style: StrokeStyle(lineWidth: 12, lineCap: .round)
                        )
                        .rotationEffect(.degrees(-90))
                        .frame(width: 130, height: 130)

                    Text("\(Int(revealProgress * CGFloat(result.score)))%")
                        .font(.system(size: 33, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                        .contentTransition(.numericText())
                }

                Text(result.message)
                    .font(.body)
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)

                HStack(spacing: 12) {
                    Button {
                        viewModel.saveCurrentResult()
                    } label: {
                        Label("Save", systemImage: "bookmark.fill")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)

                    ShareLink(item: result.shareText) {
                        Label("Share", systemImage: "square.and.arrow.up")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.bordered)
                    .tint(.white)
                }
            } else {
                Text("Your compatibility result will appear here ✨")
                    .font(.headline)
                    .foregroundStyle(.white.opacity(0.9))
                    .multilineTextAlignment(.center)
                    .padding(.vertical, 28)
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity)
        .background(.white.opacity(0.18), in: RoundedRectangle(cornerRadius: 18))
    }

    private var disclaimer: some View {
        Text(viewModel.disclaimerText)
            .font(.footnote.weight(.medium))
            .foregroundStyle(.white.opacity(0.95))
            .multilineTextAlignment(.center)
            .padding(.horizontal, 6)
    }

    private var savedResultsSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Saved Results")
                .font(.headline)
                .foregroundStyle(.white)

            if viewModel.savedResults.isEmpty {
                Text("No saved matches yet.")
                    .foregroundStyle(.white.opacity(0.9))
            } else {
                ForEach(viewModel.savedResults) { item in
                    VStack(alignment: .leading, spacing: 4) {
                        Text(item.pairTitle)
                            .font(.subheadline.weight(.semibold))
                        Text("\(item.score)% · \(item.message)")
                            .font(.footnote)
                    }
                    .foregroundStyle(.white)
                    .padding(12)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(.black.opacity(0.17), in: RoundedRectangle(cornerRadius: 12))
                    .swipeActions {
                        Button(role: .destructive) {
                            if let index = viewModel.savedResults.firstIndex(of: item) {
                                viewModel.deleteSavedResults(at: IndexSet(integer: index))
                            }
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                    }
                }
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.white.opacity(0.15), in: RoundedRectangle(cornerRadius: 18))
    }
}

#Preview {
    CompatibilityView()
        .environmentObject(CompatibilityViewModel())
}
