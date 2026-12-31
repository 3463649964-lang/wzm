import Foundation

struct LaunchRequest: Codable, Hashable {
    let modeID: String
    let mapID: String
    let engineMapName: String
}

enum EngineLaunchResult: Hashable {
    case queued
    case unavailable(String)
}

protocol OfflineEngineBridge {
    func queueLaunch(_ request: LaunchRequest) -> EngineLaunchResult
}

struct StubEngineBridge: OfflineEngineBridge {
    func queueLaunch(_ request: LaunchRequest) -> EngineLaunchResult {
        .unavailable("iOS 引擎尚未接入，已保留启动请求：\(request.modeID)/\(request.engineMapName)")
    }
}

