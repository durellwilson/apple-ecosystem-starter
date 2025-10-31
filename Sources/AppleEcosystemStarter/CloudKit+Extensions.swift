import CloudKit

actor CloudKitService {
    private let container: CKContainer
    private let database: CKDatabase
    
    init(identifier: String = "iCloud.com.yourapp") {
        self.container = CKContainer(identifier: identifier)
        self.database = container.privateCloudDatabase
    }
    
    func save(_ record: CKRecord) async throws -> CKRecord {
        try await database.save(record)
    }
    
    func fetch(recordID: CKRecord.ID) async throws -> CKRecord {
        try await database.record(for: recordID)
    }
    
    func query(_ query: CKQuery) async throws -> [CKRecord] {
        let (results, _) = try await database.records(matching: query)
        return results.compactMap { try? $0.1.get() }
    }
}
