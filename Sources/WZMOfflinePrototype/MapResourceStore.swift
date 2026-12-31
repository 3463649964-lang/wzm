import Foundation
import CryptoKit

struct MapResourceStatus: Identifiable, Hashable {
    let id: String
    let title: String
    let fileName: String
    let expectedBytes: Int
    let expectedSHA256: String
    let exists: Bool
    let sizeMatches: Bool
    let hashMatches: Bool

    var ready: Bool { exists && sizeMatches && hashMatches }
}

final class MapResourceStore {
    private let fileManager: FileManager
    private let rootURL: URL

    init(fileManager: FileManager = .default) {
        self.fileManager = fileManager
        self.rootURL = fileManager.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("WZMMaps", isDirectory: true)
    }

    func prepareDirectory() throws {
        try fileManager.createDirectory(at: rootURL, withIntermediateDirectories: true)
    }

    @discardableResult
    func installBundledCandidates() -> [String] {
        try? prepareDirectory()
        var installed: [String] = []
        for map in Catalog.maps where map.available {
            let destination = rootURL.appendingPathComponent(map.fileName)
            if fileManager.fileExists(atPath: destination.path) { continue }
            guard let source = Bundle.main.url(forResource: map.fileName, withExtension: nil, subdirectory: "WZMMaps") else { continue }
            do {
                try fileManager.copyItem(at: source, to: destination)
                installed.append(map.id)
            } catch {
                continue
            }
        }
        return installed
    }
    func status(for map: MapEntry) -> MapResourceStatus {
        let url = rootURL.appendingPathComponent(map.fileName)
        let expected = ManifestEntry.forMap(map)
        guard let attributes = try? fileManager.attributesOfItem(atPath: url.path),
              let size = attributes[.size] as? NSNumber else {
            return MapResourceStatus(id: map.id, title: map.title, fileName: map.fileName,
                                     expectedBytes: expected.bytes, expectedSHA256: expected.sha256, exists: false,
                                     sizeMatches: false, hashMatches: false)
        }
        let actualHash = sha256(url: url)
        return MapResourceStatus(id: map.id, title: map.title, fileName: map.fileName,
                                 expectedBytes: expected.bytes, expectedSHA256: expected.sha256,
                                 exists: true, sizeMatches: size.intValue == expected.bytes,
                                 hashMatches: actualHash == expected.sha256)
    }

    func allStatuses() -> [MapResourceStatus] {
        Catalog.maps.map(status(for:))
    }

    private func sha256(url: URL) -> String {
        guard let data = try? Data(contentsOf: url, options: [.mappedIfSafe]) else { return "" }
        return SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined()
    }
}

private struct ManifestEntry {
    let bytes: Int
    let sha256: String

    static func forMap(_ map: MapEntry) -> ManifestEntry {
        switch map.id {
        case "shipment": return ManifestEntry(bytes: 587316, sha256: "6634a573de4ddfda1bc6badd456de14711b0db829d2ce13066034b306ca3e65c")
        case "luxury": return ManifestEntry(bytes: 2554868, sha256: "337884317893f0afc93772a30fc5a899af7a52e5c170cee35b45e16280433c24")
        case "favela": return ManifestEntry(bytes: 1902528, sha256: "9f9b07415b42c78392c3f79cbcc4e146bc74abe9407e3643186bfa0787b926d4")
        case "nuketown": return ManifestEntry(bytes: 54383651, sha256: "b1e1efb560876097643040948a242867b54167167d032995b07ebf46079a2fe0")
        case "scrapyard": return ManifestEntry(bytes: 1516497, sha256: "0803acd6cd2eb8ff5642fab3371d885e2db5ec2f4d9959639ebca797699c3416")
        default: return ManifestEntry(bytes: 0, sha256: "")
        }
    }
}




