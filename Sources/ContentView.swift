import SwiftUI

struct ContentView: View {
    @State private var xp: Int = 0
    @State private var completedIDs: Set<UUID> = []
    @State private var activeLesson: Lesson?

    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 0.07, green: 0.08, blue: 0.12).ignoresSafeArea()
                ScrollView {
                    VStack(spacing: 20) {
                        headerView
                        ForEach(luauCurriculum) { lesson in
                            lessonRow(lesson)
                        }
                    }
                    .padding(.bottom, 30)
                }
            }
            .fullScreenCover(item: $activeLesson) { lesson in
                WorksheetView(lesson: lesson) { earned in
                    xp += earned
                    completedIDs.insert(lesson.id)
                }
            }
        }
    }

    private var headerView: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("Luau Mastery").font(.title2.bold()).foregroundColor(.white)
                Text("Interactive Scripting").font(.subheadline).foregroundColor(.gray)
            }
            Spacer()
            HStack(spacing: 6) {
                Image(systemName: "flame.fill").foregroundColor(.orange)
                Text("\(xp) XP").font(.headline.bold()).foregroundColor(.white)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(Color.white.opacity(0.1))
            .clipShape(Capsule())
        }
        .padding(.horizontal)
        .padding(.top, 10)
    }

    private func lessonRow(_ lesson: Lesson) -> some View {
        let isDone = completedIDs.contains(lesson.id)
        return Button { activeLesson = lesson } label: {
            HStack(spacing: 16) {
                ZStack {
                    Circle()
                        .fill(isDone ? Color.green.opacity(0.2) : Color.indigo.opacity(0.25))
                        .frame(width: 54, height: 54)
                    Image(systemName: isDone ? "checkmark.circle.fill" : lesson.icon)
                        .font(.title2)
                        .foregroundColor(isDone ? .green : .indigo)
                }
                VStack(alignment: .leading, spacing: 4) {
                    Text(lesson.title).font(.headline).foregroundColor(.white)
                    Text(lesson.subtitle).font(.subheadline).foregroundColor(.gray)
                }
                Spacer()
                Image(systemName: "chevron.right").foregroundColor(.gray)
            }
            .padding()
            .background(Color(red: 0.12, green: 0.14, blue: 0.20))
            .cornerRadius(16)
        }
        .padding(.horizontal)
    }
}
