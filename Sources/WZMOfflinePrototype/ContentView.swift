import SwiftUI

@main
struct WZMOfflinePrototypeApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @State private var selectedMode = Catalog.modes[1]
    @State private var selectedMap = Catalog.maps[0]
    @State private var showMaps = false
    @State private var showResourceCheck = false
    @State private var started = false
    @State private var launchMessage = ""

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color.black, Color(red: 0.08, green: 0.11, blue: 0.13)], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("WZM OFFLINE")
                                .font(.system(size: 30, weight: .heavy, design: .rounded))
                            Text("iOS prototype")
                                .foregroundStyle(.secondary)
                        }
                        Spacer()
                        Image(systemName: "iphone.gen3")
                            .font(.system(size: 28))
                            .foregroundStyle(.green)
                    }

                    modeSection
                    mapSection
                    actionSection

                    if started {
                        Text("已建立离线启动请求")
                            .font(.headline)
                            .foregroundStyle(.green)
                        Text("模式：\(selectedMode.title)  ·  地图：\(selectedMap.title)")
                            .foregroundStyle(.secondary)
                        if !launchMessage.isEmpty {
                            Text(launchMessage)
                                .font(.footnote)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .padding(20)
            }
        }
        .preferredColorScheme(.dark)
        .sheet(isPresented: $showMaps) {
            MapPicker(selectedMap: $selectedMap)
        }
        .sheet(isPresented: $showResourceCheck) {
            ResourceCheckView()
        }
    }

    private var modeSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("模式").font(.title2.bold())
            ForEach(Catalog.modes) { mode in
                Button {
                    selectedMode = mode
                } label: {
                    HStack {
                        Image(systemName: selectedMode.id == mode.id ? "checkmark.circle.fill" : "circle")
                        VStack(alignment: .leading) {
                            Text(mode.title).font(.headline)
                            Text(mode.subtitle).font(.caption).foregroundStyle(.secondary)
                        }
                        Spacer()
                    }
                    .padding(14)
                    .background(selectedMode.id == mode.id ? Color.green.opacity(0.22) : Color.white.opacity(0.08))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .buttonStyle(.plain)
            }
        }
    }

    private var mapSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("地图").font(.title2.bold())
            Button { showMaps = true } label: {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(selectedMap.title).font(.headline)
                        Text(selectedMap.engineName).font(.caption.monospaced()).foregroundStyle(.secondary)
                    }
                    Spacer()
                    Image(systemName: "chevron.right")
                }
                .padding(14)
                .background(Color.white.opacity(0.08))
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .buttonStyle(.plain)
        }
    }

    private var actionSection: some View {
        VStack(spacing: 12) {
            Button {
                let request = LaunchRequest(modeID: selectedMode.id, mapID: selectedMap.id, engineMapName: selectedMap.engineName)
                let result = StubEngineBridge().queueLaunch(request)
                switch result {
                case .queued:
                    launchMessage = "已排队"
                case .unavailable(let message):
                    launchMessage = message
                }
                started = true
            } label: {
                Label("启动离线对局", systemImage: "play.fill")
                    .frame(maxWidth: .infinity)
                    .padding(15)
                    .background(Color.green)
                    .foregroundStyle(.black)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .font(.headline)
            }
            Button { showResourceCheck = true } label: {
                Label("检查地图资源", systemImage: "externaldrive.badge.checkmark")
                    .frame(maxWidth: .infinity)
                    .padding(13)
                    .background(Color.white.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .buttonStyle(.plain)
        }
    }
}

private struct MapPicker: View {
    @Binding var selectedMap: MapEntry
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List(Catalog.maps) { map in
                Button {
                    selectedMap = map
                    dismiss()
                } label: {
                    HStack {
                        VStack(alignment: .leading) {
                            Text(map.title).foregroundStyle(.primary)
                            Text("\(map.size) · \(map.fileName)")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        Spacer()
                        if map.available {
                            Image(systemName: selectedMap.id == map.id ? "checkmark.circle.fill" : "circle")
                                .foregroundStyle(.green)
                        } else {
                            Text("待适配").font(.caption).foregroundStyle(.orange)
                        }
                    }
                }
            }
            .navigationTitle("选择地图")
            .toolbar { ToolbarItem(placement: .cancellationAction) { Button("关闭") { dismiss() } } }
        }
    }
}

private struct ResourceCheckView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var statuses: [MapResourceStatus] = []

    var body: some View {
        NavigationStack {
            List {
                Section("地图文件") {
                    ForEach(statuses) { status in
                        HStack {
                            Image(systemName: status.ready ? "checkmark.circle.fill" : "exclamationmark.triangle.fill")
                                .foregroundStyle(status.ready ? .green : .orange)
                            VStack(alignment: .leading, spacing: 2) {
                                Text(status.title)
                                Text(status.fileName)
                                    .font(.caption.monospaced())
                                    .foregroundStyle(.secondary)
                            }
                            Spacer()
                            Text(status.ready ? "就绪" : "缺失或未校验")
                                .font(.caption)
                                .foregroundStyle(status.ready ? .green : .orange)
                        }
                    }
                }
                Section("路径") {
                    Text("Library/Application Support/WZMMaps")
                        .font(.caption.monospaced())
                    Text("把地图文件放入该目录后重新打开此页。文件必须通过大小和 SHA-256 校验。")
                        .foregroundStyle(.secondary)
                }
                Section("引擎") {
                    Label("iOS 引擎尚未接入", systemImage: "exclamationmark.triangle.fill")
                        .foregroundStyle(.orange)
                    Text("资源通过校验后仍需要 iOS 原生引擎或重建运行时才能进入实际对局。")
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("资源检查")
            .toolbar { ToolbarItem(placement: .confirmationAction) { Button("完成") { dismiss() } } }
            .onAppear {
                let store = MapResourceStore()
                _ = store.installBundledCandidates()
                statuses = store.allStatuses()
            }
        }
    }
}



