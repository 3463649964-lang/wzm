import Foundation

struct MapEntry: Identifiable, Hashable {
    let id: String
    let title: String
    let engineName: String
    let fileName: String
    let size: String
    let available: Bool
}

struct ModeEntry: Identifiable, Hashable {
    let id: String
    let title: String
    let subtitle: String
}

enum Catalog {
    static let modes = [
        ModeEntry(id: "br", title: "大逃杀", subtitle: "离线本地对局"),
        ModeEntry(id: "mp", title: "多人模式", subtitle: "本地团队竞技入口"),
        ModeEntry(id: "range", title: "射击靶场", subtitle: "离线练习场")
    ]

    static let maps = [
        MapEntry(id: "shipment", title: "Shipment", engineName: "mp_mgl_shipment_iw9", fileName: "oldmap_mp_mgl_shipment_iw9_b5032777.bin", size: "0.56 MB", available: true),
        MapEntry(id: "luxury", title: "Luxury", engineName: "mp_mgl_luxury", fileName: "oldmap_mp_mgl_luxury_726217fb.bin", size: "2.44 MB", available: true),
        MapEntry(id: "favela", title: "Bitvela / Favela", engineName: "mp_mgl_favela_alt", fileName: "oldmap_mp_mgl_favela_alt_0b8cebcd.bin", size: "1.81 MB", available: true),
        MapEntry(id: "nuketown", title: "Nuketown", engineName: "mp_mgl_nuketown", fileName: "oldmap_mp_mgl_nuketown_06ab3ed1.bin", size: "51.86 MB", available: false),
        MapEntry(id: "scrapyard", title: "Scrapyard", engineName: "mp_scrapyard_mobile", fileName: "oldmap_mp_scrapyard_mobile_aa5ebf2d.bin", size: "1.45 MB", available: false)
    ]
}

