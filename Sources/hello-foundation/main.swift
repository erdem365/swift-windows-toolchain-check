import Foundation

struct Sample: Codable { let name: String; let values: [Double]; let path: String }

var failures = 0
func check(_ label: String, _ ok: Bool, _ detail: String = "") {
    print("\(ok ? "PASS" : "FAIL") \(label)\(detail.isEmpty ? "" : " | \(detail)")")
    if !ok { failures += 1 }
}

// FileManager: create, write, read, enumerate, remove (Unicode name)
let fm = FileManager.default
let dir = fm.temporaryDirectory.appendingPathComponent("swift-check-\(UUID().uuidString)")
do {
    try fm.createDirectory(at: dir, withIntermediateDirectories: true)
    let file = dir.appendingPathComponent("Çağrı İş ğ.txt")
    try Data("line1\nline2\n".utf8).write(to: file)
    let back = try String(contentsOf: file, encoding: .utf8)
    check("filemanager.write-read", back == "line1\nline2\n")
    let items = try fm.contentsOfDirectory(atPath: dir.path)
    check("filemanager.enumerate", items == ["Çağrı İş ğ.txt"], items.joined(separator: ","))
    try fm.removeItem(at: dir)
    check("filemanager.remove", !fm.fileExists(atPath: dir.path))
} catch {
    check("filemanager", false, "\(error)")
}

// JSONEncoder: sorted keys, slashes, floats
let enc = JSONEncoder()
enc.outputFormatting = [.sortedKeys, .withoutEscapingSlashes]
if let data = try? enc.encode(Sample(name: "a/b", values: [0.1, 1.5, 3], path: "x/y")),
   let json = String(data: data, encoding: .utf8) {
    check("json.encode", json == #"{"name":"a/b","path":"x/y","values":[0.1,1.5,3]}"#, json)
} else {
    check("json.encode", false)
}

// ISO8601 and Date
let fmt = ISO8601DateFormatter()
let date = fmt.date(from: "2026-01-02T03:04:05Z")
check("iso8601.roundtrip", date.map { fmt.string(from: $0) } == "2026-01-02T03:04:05Z")

// ProcessInfo and UUID
check("processinfo.pid", ProcessInfo.processInfo.processIdentifier > 0)
check("uuid", UUID().uuidString.count == 36)

print("SUMMARY failures=\(failures)")
exit(failures == 0 ? 0 : 1)
