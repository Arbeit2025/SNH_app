import SwiftUI

struct LearningView: View {
    @Environment(\.locale) private var locale

    private var isChinese: Bool { locale.language.languageCode?.identifier == "zh" }

    var body: some View {
        NavigationStack {
            List {
                Section("楽曲タイトルから学ぶ単語") {
                    ForEach(LearningData.wordCards) { card in
                        NavigationLink {
                            WordCardDetailView(card: card, isChinese: isChinese)
                        } label: {
                            HStack(spacing: 12) {
                                Text(card.word)
                                    .font(.title3.weight(.bold))
                                    .frame(minWidth: 64, alignment: .leading)
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(card.pinyin)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                    Text(isChinese ? card.meaningZh : card.meaningJa)
                                        .font(.subheadline)
                                        .lineLimit(1)
                                }
                            }
                        }
                    }
                }

                Section("ファン・公演用語集") {
                    ForEach(LearningData.glossary) { term in
                        VStack(alignment: .leading, spacing: 3) {
                            HStack(alignment: .firstTextBaseline, spacing: 8) {
                                Text(term.term)
                                    .font(.body.weight(.semibold))
                                Text(term.pinyin)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            Text(isChinese ? term.explanationZh : term.explanationJa)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        .padding(.vertical, 2)
                    }
                }

                Section {
                    NavigationLink {
                        QuizView(isChinese: isChinese)
                    } label: {
                        Label("意味当てクイズ", systemImage: "questionmark.circle.fill")
                    }
                }
            }
            .navigationTitle("学習コーナー")
        }
    }
}

struct WordCardDetailView: View {
    let card: WordCard
    let isChinese: Bool

    var body: some View {
        List {
            Section {
                VStack(spacing: 8) {
                    Text(card.word)
                        .font(.system(size: 44, weight: .bold, design: .serif))
                    Text(card.pinyin)
                        .font(.headline)
                        .foregroundStyle(.secondary)
                    Text(isChinese ? card.meaningZh : card.meaningJa)
                        .font(.body)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
                .listRowBackground(Color.clear)
            }

            Section("例文") {
                Text(card.exampleZh)
                    .font(.body)
                Text(card.exampleJa)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Section {
                LabeledContent("曲") {
                    Text(card.songTitle)
                }
            }
        }
        .navigationTitle(card.word)
        .navigationBarTitleDisplayMode(.inline)
    }
}

/// 単語カードを使った意味当てクイズ（4択・全10問）
struct QuizView: View {
    let isChinese: Bool

    @State private var questions: [WordCard] = []
    @State private var choices: [[WordCard]] = []
    @State private var index = 0
    @State private var score = 0
    @State private var selected: String? = nil
    @State private var finished = false

    private func start() {
        let all = LearningData.wordCards
        let picked = Array(all.shuffled().prefix(10))
        questions = picked
        choices = picked.map { q in
            var others = all.filter { $0.id != q.id }.shuffled().prefix(3)
            others.append(q)
            return Array(others.shuffled())
        }
        index = 0
        score = 0
        selected = nil
        finished = false
    }

    var body: some View {
        Group {
            if finished {
                VStack(spacing: 16) {
                    Text(String(localized: "結果"))
                        .font(.title2.weight(.bold))
                    Text(String(format: String(localized: "%lld問中%lld問正解"), questions.count, score))
                        .font(.headline)
                    Button("もう一度") { start() }
                        .buttonStyle(.borderedProminent)
                }
                .padding()
            } else if questions.indices.contains(index) {
                let q = questions[index]
                List {
                    Section {
                        VStack(spacing: 6) {
                            Text(q.word)
                                .font(.system(size: 36, weight: .bold, design: .serif))
                            Text(q.pinyin)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity)
                        .listRowBackground(Color.clear)
                    }
                    Section {
                        ForEach(choices[index], id: \.id) { choice in
                            Button {
                                if selected == nil {
                                    selected = choice.id
                                    if choice.id == q.id { score += 1 }
                                }
                            } label: {
                                HStack {
                                    Text(isChinese ? choice.meaningZh : choice.meaningJa)
                                        .foregroundStyle(.primary)
                                    Spacer()
                                    if let sel = selected {
                                        if choice.id == q.id {
                                            Image(systemName: "checkmark.circle.fill")
                                                .foregroundStyle(.green)
                                        } else if choice.id == sel {
                                            Image(systemName: "xmark.circle.fill")
                                                .foregroundStyle(.red)
                                        }
                                    }
                                }
                            }
                        }
                    }
                    if selected != nil {
                        Section {
                            Button("次の問題") {
                                selected = nil
                                if index + 1 >= questions.count {
                                    finished = true
                                } else {
                                    index += 1
                                }
                            }
                            .frame(maxWidth: .infinity)
                        }
                    }
                }
            } else {
                ProgressView()
            }
        }
        .navigationTitle("意味当てクイズ")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { if questions.isEmpty { start() } }
    }
}
