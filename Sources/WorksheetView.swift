import SwiftUI

struct WorksheetView: View {
    let lesson: Lesson
    let onComplete: (Int) -> Void
    @Environment(\.dismiss) private var dismiss
    @State private var index = 0
    @State private var picked: [String] = []
    @State private var status = 0
    @State private var showHint = false

    var step: WorksheetStep { lesson.steps[index] }

    var body: some View {
        ZStack {
            Color(red: 0.07, green: 0.08, blue: 0.12).ignoresSafeArea()
            VStack(spacing: 16) {
                topBar
                ScrollView {
                    VStack(alignment: .leading, spacing: 14) {
                        conceptBox
                        Text(step.prompt).font(.headline).foregroundColor(.white)
                        if showHint {
                            Text("Hint: \(step.hint)")
                                .font(.footnote).foregroundColor(.yellow)
                        }
                        editorBox
                        bankBox
                    }
                    .padding(.horizontal)
                }
                bottomBar
            }
        }
    }

    private var topBar: some View {
        HStack(spacing: 14) {
            Button { dismiss() } label: {
                Image(systemName: "xmark").foregroundColor(.gray)
            }
            ProgressView(value: Double(index + (status == 1 ? 1 : 0)), total: Double(lesson.steps.count))
                .tint(.green)
            Button { showHint.toggle() } label: {
                Image(systemName: "lightbulb.fill").foregroundColor(.yellow)
            }
        }
        .padding(.horizontal).padding(.top, 8)
    }

    private var conceptBox: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(step.conceptTitle.uppercased()).font(.caption.bold()).foregroundColor(.indigo)
            Text(step.explanation).font(.body).foregroundColor(.white.opacity(0.9))
        }
        .padding().frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(red: 0.12, green: 0.14, blue: 0.20)).cornerRadius(14)
    }

    private var editorBox: some View {
        VStack(alignment: .leading, spacing: 8) {
            if !step.codePrefix.isEmpty {
                Text(step.codePrefix).font(.system(.callout, design: .monospaced)).foregroundColor(.gray)
            }
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 6) {
                    if picked.isEmpty {
                        Text("Tap blocks below...").font(.system(.callout, design: .monospaced)).foregroundColor(.indigo)
                    } else {
                        ForEach(Array(picked.enumerated()), id: \.offset) { idx, tok in
                            Button {
                                if status != 1 { picked.remove(at: idx); status = 0 }
                            } label: {
                                Text(tok).font(.system(.callout, design: .monospaced).bold())
                                    .padding(.horizontal, 10).padding(.vertical, 6)
                                    .background(Color.indigo).foregroundColor(.white).cornerRadius(8)
                            }
                        }
                    }
                }
            }
            .frame(minHeight: 38).padding(8)
            .background(Color.black.opacity(0.45)).cornerRadius(10)
            if !step.codeSuffix.isEmpty {
                Text(step.codeSuffix).font(.system(.callout, design: .monospaced)).foregroundColor(.gray)
            }
        }
        .padding().background(Color(red: 0.10, green: 0.11, blue: 0.16)).cornerRadius(14)
    }

    private var bankBox: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 95))], spacing: 10) {
            ForEach(step.tokenBank, id: \.self) { tok in
                let used = picked.filter { $0 == tok }.count >= step.tokenBank.filter { $0 == tok }.count
                Button {
                    if !used && status != 1 { picked.append(tok); status = 0 }
                } label: {
                    Text(tok).font(.system(.callout, design: .monospaced).bold())
                        .frame(maxWidth: .infinity).padding(.vertical, 10)
                        .background(used ? Color.white.opacity(0.05) : Color(red: 0.18, green: 0.21, blue: 0.29))
                        .foregroundColor(used ? .clear : .white).cornerRadius(10)
                }
                .disabled(used)
            }
        }
    }

    private var bottomBar: some View {
        VStack(spacing: 10) {
            if status == 1 {
                Text("Correct!").font(.headline).foregroundColor(.green)
            } else if status == 2 {
                Text("Not quite—tap a block above to remove it.").font(.subheadline).foregroundColor(.red)
            }
            Button {
                if status == 1 {
                    if index < lesson.steps.count - 1 {
                        index += 1; picked = []; status = 0; showHint = false
                    } else {
                        onComplete(50); dismiss()
                    }
                } else {
                    status = (picked == step.correctSequence) ? 1 : 2
                }
            } label: {
                Text(status == 1 ? (index == lesson.steps.count - 1 ? "Finish (+50 XP)" : "Continue") : "Check Answer")
                    .font(.headline.bold()).frame(maxWidth: .infinity).padding(.vertical, 16)
                    .background(picked.isEmpty ? Color.gray.opacity(0.3) : (status == 1 ? .green : .indigo))
                    .foregroundColor(.white).cornerRadius(14)
            }
            .disabled(picked.isEmpty)
        }
        .padding().background(Color(red: 0.10, green: 0.11, blue: 0.16))
    }
}
