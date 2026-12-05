import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var store: GameStore
    @State private var newTitle = ""

    var body: some View {
        TabView {
            NavigationStack {
                VStack(spacing: 18) {
                    Image(systemName: "棋盘")
                        .font(.system(size: 54))
                        .foregroundStyle(.blue)
                    Text("棋灵助手")
                        .font(.largeTitle.bold())
                    Text("iOS 云端构建基础版")
                        .foregroundStyle(.secondary)
                    Text("当前版本提供基础页面与本地棋谱列表。棋盘识别、棋子识别和 AI 引擎尚未接入。")
                        .multilineTextAlignment(.center)
                        .padding()
                }
                .navigationTitle("首页")
            }
            .tabItem { Label("首页", systemImage: "house") }

            NavigationStack {
                VStack(spacing: 12) {
                    Text("识别功能待接入")
                        .font(.title3.bold())
                    Text("后续版本将加入图片导入、棋盘定位和棋子识别。")
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                }
                .padding()
                .navigationTitle("棋盘识别")
            }
            .tabItem { Label("识别", systemImage: "viewfinder") }

            NavigationStack {
                VStack(spacing: 12) {
                    Text("AI 分析功能待接入")
                        .font(.title3.bold())
                    Text("当前尚未集成象棋规则引擎或 AI 模型。")
                        .foregroundStyle(.secondary)
                }
                .padding()
                .navigationTitle("AI 分析")
            }
            .tabItem { Label("AI分析", systemImage: "brain") }

            NavigationStack {
                List {
                    Section {
                        TextField("输入棋谱名称", text: $newTitle)
                        Button("添加棋谱") {
                            let title = newTitle.trimmingCharacters(in: .whitespacesAndNewlines)
                            guard !title.isEmpty else { return }
                            store.addGame(title: title)
                            newTitle = ""
                        }
                    }
                    Section("已保存棋谱") {
                        if store.games.isEmpty {
                            Text("暂时没有棋谱")
                                .foregroundStyle(.secondary)
                        } else {
                            ForEach(store.games) { game in
                                VStack(alignment: .leading) {
                                    Text(game.title)
                                    Text(game.date.formatted(date: .numeric, time: .shortened))
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                            }
                            .onDelete(perform: store.delete)
                        }
                    }
                }
                .navigationTitle("棋谱")
            }
            .tabItem { Label("棋谱", systemImage: "list.bullet") }

            NavigationStack {
                List {
                    LabeledContent("版本", value: "0.1.0")
                    LabeledContent("最低系统", value: "iOS 17")
                    Text("本工程目前用于验证云端构建流程，不代表完整功能已实现。")
                        .foregroundStyle(.secondary)
                }
                .navigationTitle("设置")
            }
            .tabItem { Label("设置", systemImage: "gear") }
        }
    }
}
