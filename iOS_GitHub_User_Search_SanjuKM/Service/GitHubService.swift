//
//  GitHubService.swift
//  iOS_GitHub_User_Search_SanjuKM
//
//  Created by Sanju K Mohamed Sageer on 12/08/25.
//

import Foundation

final class GitHubService {
    static let shared = GitHubService()
    private init() {}
    var authToken: String?

    private let baseURL = URL(string: "https://api.github.com")!
    private let decoder: JSONDecoder = {
        let d = JSONDecoder()
        d.keyDecodingStrategy = .useDefaultKeys
        return d
    }()

    enum ServiceError: Error {
        case invalidResponse
        case serverError(status: Int)
        case decodingError
        case noData
    }

    private func makeRequest(path: String, queryItems: [URLQueryItem] = []) -> URLRequest {
        var components = URLComponents(url: baseURL.appendingPathComponent(path), resolvingAgainstBaseURL: false)!
        if !queryItems.isEmpty { components.queryItems = queryItems }
        var req = URLRequest(url: components.url!)
        req.httpMethod = "GET"
        req.setValue("application/vnd.github.v3+json", forHTTPHeaderField: "Accept")
        if let token = authToken, !token.isEmpty {
            req.setValue("token \(token)", forHTTPHeaderField: "Authorization")
        }
        return req
    }

    func searchUsers(query: String, completion: @escaping (Result<[UserSummary], Error>) -> Void) {
        let request = makeRequest(path: "search/users", queryItems: [URLQueryItem(name: "q", value: query)])
        URLSession.shared.dataTask(with: request) { data, response, error in
            if let e = error { return completion(.failure(e)) }
            guard let resp = response as? HTTPURLResponse else { return completion(.failure(ServiceError.invalidResponse)) }
            guard (200...299).contains(resp.statusCode) else { return completion(.failure(ServiceError.serverError(status: resp.statusCode))) }
            guard let data = data else { return completion(.failure(ServiceError.noData)) }
            do {
                let search = try self.decoder.decode(UserSearchResponse.self, from: data)
                completion(.success(search.items))
            } catch {
                completion(.failure(ServiceError.decodingError))
            }
        }.resume()
    }

    func fetchUser(username: String, completion: @escaping (Result<User, Error>) -> Void) {
        let request = makeRequest(path: "users/\(username)")
        URLSession.shared.dataTask(with: request) { data, response, error in
            if let e = error { return completion(.failure(e)) }
            guard let resp = response as? HTTPURLResponse else { return completion(.failure(ServiceError.invalidResponse)) }
            guard (200...299).contains(resp.statusCode) else { return completion(.failure(ServiceError.serverError(status: resp.statusCode))) }
            guard let data = data else { return completion(.failure(ServiceError.noData)) }
            do {
                let user = try self.decoder.decode(User.self, from: data)
                completion(.success(user))
            } catch {
                completion(.failure(ServiceError.decodingError))
            }
        }.resume()
    }

    func fetchRepos(owner: String, page: Int = 1, perPage: Int = 20,
                    completion: @escaping (Result<[Repo], Error>) -> Void) {
        let items = [
            URLQueryItem(name: "per_page", value: "\(perPage)"),
            URLQueryItem(name: "page", value: "\(page)")
        ]
        let request = makeRequest(path: "users/\(owner)/repos", queryItems: items)
        URLSession.shared.dataTask(with: request) { data, response, error in
            if let e = error { return completion(.failure(e)) }
            guard let resp = response as? HTTPURLResponse else { return completion(.failure(ServiceError.invalidResponse)) }
            guard (200...299).contains(resp.statusCode) else { return completion(.failure(ServiceError.serverError(status: resp.statusCode))) }
            guard let data = data else { return completion(.failure(ServiceError.noData)) }
            do {
                let repos = try self.decoder.decode([Repo].self, from: data)
                completion(.success(repos))
            } catch {
                completion(.failure(ServiceError.decodingError))
            }
        }.resume()
    }
}


