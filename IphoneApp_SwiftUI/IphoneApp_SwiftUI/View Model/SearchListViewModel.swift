//
//  GetPostViewModel.swift
//  GettingStartedAsyncAwait
//
//  Created by Kiranmai Sana on 18/01/26.
//

import Foundation
internal import Combine

@MainActor
class SearchListViewModel: ObservableObject {
    
    @Published var searchResults: [SearchViewModel] = []
    
    func populateValue(query: String) async {
        do {
            // Pass the actual query string
            let results = try await WebService().getSearch(query: query)
            
            let viewModels = results.map { SearchViewModel(getSearch: $0) }
            self.searchResults = viewModels
            
        } catch {
            print("Error fetching search results: \(error)")
        }
    }
}


struct SearchViewModel {
    let getSearch: GetSearchResult
     
    var id: Int { getSearch.place_id }
    var diaplayname: String { getSearch.display_name }
    var name: String { getSearch.name }
    var lon: String { getSearch.lon }
    var lat: String { getSearch.lat }
    
}

