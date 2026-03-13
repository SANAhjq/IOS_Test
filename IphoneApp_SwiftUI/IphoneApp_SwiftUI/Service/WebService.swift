//
//  WebService.swift
//  IphoneApp_SwiftUI
//
//  Created by Kiranmai Sana on 18/01/26.
//


//
//  WebService.swift
//  GettingStartedAsyncAwait
//
//  Created by Kiranmai Sana on 18/01/26.
//

import Foundation
class WebService{
//     func getSearch() async throws -> [GetSearchResult]? {
    func getSearch(query: String) async throws -> [GetSearchResult] {
        
        guard let url = URL(string: "https://nominatim.openstreetmap.org/search?q=\(query)&polygon_geojson=1&format=jsonv2") else {
            fatalError("Url is incorrect!")
        }
        var request = URLRequest(url: url, cachePolicy: .useProtocolCachePolicy, timeoutInterval: 60)
        request.httpMethod = "GET"
       let (data, response) = try await URLSession.shared.data(for: request)
        // Basic error handling for HTTP status code
                guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
                    throw URLError(.badServerResponse) // Or a more specific error
                }
        let decoder = JSONDecoder()
        return try  decoder.decode([GetSearchResult].self, from: data)
    }
}
