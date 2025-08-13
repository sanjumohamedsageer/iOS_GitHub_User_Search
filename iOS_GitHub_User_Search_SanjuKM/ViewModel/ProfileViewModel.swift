    //
//  ProfileViewModel.swift
//  iOS_GitHub_User_Search_SanjuKM
//
//  Created by Sanju K Mohamed Sageer on 12/08/25.
//

import Foundation

final class ProfileViewModel {
    var username: String
    private(set) var user: User?
    private(set) var repos: [Repo] = []
    var onUserUpdated: (() -> Void)?
    var onReposUpdated: (() -> Void)?
    var onError: ((String) -> Void)?

    private var currentPage = 1
    private var isLoading = false
    private var reachedEnd = false

    init(username: String) {
        self.username = username
    }

    func fetchUser() {
        GitHubService.shared.fetchUser(username: username) { [weak self] result in
            switch result {
            case .success(let user):
                self?.user = user
                DispatchQueue.main.async { self?.onUserUpdated?() }
            case .failure(let error):
                DispatchQueue.main.async { self?.onError?(error.localizedDescription) }
            }
        }
    }

    func fetchRepos(refresh: Bool = false) {
        guard !isLoading && !reachedEnd else { return }
        isLoading = true
        if refresh {
            currentPage = 1
            reachedEnd = false
        }
        GitHubService.shared.fetchRepos(owner: username, page: currentPage) { [weak self] result in
            self?.isLoading = false
            switch result {
            case .success(let newRepos):
                if newRepos.isEmpty { self?.reachedEnd = true }
                if refresh {
                    self?.repos = newRepos
                } else {
                    self?.repos.append(contentsOf: newRepos)
                }
                self?.currentPage += 1
                DispatchQueue.main.async { self?.onReposUpdated?() }
            case .failure(let error):
                DispatchQueue.main.async { self?.onError?(error.localizedDescription) }
            }
        }
    }

    func repo(at index: Int) -> Repo {
        return repos[index]
    }

    var repoCount: Int { repos.count }
}


