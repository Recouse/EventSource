//
//  Copyright © 2023 Firdavs Khaydarov (Recouse). All rights reserved.
//  Licensed under the MIT License.
//

import Foundation
#if canImport(FoundationNetworking)
    import FoundationNetworking
#endif
import Testing
@testable import EventSource

struct DataTaskTests {
    private func makeDataTask() throws -> EventSource.DataTask {
        let url = try #require(URL(string: "https://example.com/events"))
        return EventSource().dataTask(for: URLRequest(url: url))
    }

    @Test func lastEventIDHeaderIsOmittedWithoutLastMessageId() throws {
        let dataTask = try makeDataTask()

        let headers = dataTask.urlSessionConfiguration.httpAdditionalHeaders

        #expect(headers?[HTTPHeaderField.lastEventID] == nil)
        #expect(headers?[HTTPHeaderField.accept] as? String == Accept.eventStream)
        #expect(headers?[HTTPHeaderField.cacheControl] as? String == CacheControl.noStore)
    }

    @Test func lastEventIDHeaderIsSentWithLastMessageId() throws {
        let dataTask = try makeDataTask()
        dataTask.lastMessageId = "42"

        let headers = dataTask.urlSessionConfiguration.httpAdditionalHeaders

        #expect(headers?[HTTPHeaderField.lastEventID] as? String == "42")
    }
}
