//
//  SearchViewModel.swift
//  iOS_GitHub_User_Search_SanjuKM
//
//  Created by Sanju K Mohamed Sageer on 12/08/25.
//

import Foundation

final class SearchViewModel {
    private(set) var users: [UserSummary] = []
    var onDataUpdated: (() -> Void)?
    var onError: ((String) -> Void)?
    private var searchTask: DispatchWorkItem?

    func search(query: String) {
        searchTask?.cancel()
        let task = DispatchWorkItem { [weak self] in
            GitHubService.shared.searchUsers(query: query) { result in
                switch result {
                case .success(let items):
                    self?.users = items
                    DispatchQueue.main.async { self?.onDataUpdated?() }
                case .failure(let error):
                    DispatchQueue.main.async { self?.onError?(error.localizedDescription) }
                }
            }
        }
        searchTask = task
        DispatchQueue.global().asyncAfter(deadline: .now() + 0.35, execute: task)
    }

    func user(at index: Int) -> UserSummary {
        return users[index]
    }

    var count: Int { users.count }
}

