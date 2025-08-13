//
//  Models.swift
//  iOS_GitHub_User_Search_SanjuKM
//
//  Created by Sanju K Mohamed Sageer on 12/08/25.
//
import Foundation

struct UserSearchResponse: Codable {
    let totalCount: Int
    let incompleteResults: Bool
    let items: [UserSummary]

    enum CodingKeys: String, CodingKey {
        case totalCount = "total_count"
        case incompleteResults = "incomplete_results"
        case items
    }
}

struct UserSummary: Codable {
    let login: String
    let id: Int
    let avatarURL: URL
    let url: URL

    enum CodingKeys: String, CodingKey {
        case login, id
        case avatarURL = "avatar_url"
        case url
    }
}

struct User: Codable {
    let login: String
    let id: Int
    let avatarURL: URL
    let htmlURL: URL
    let name: String?
    let bio: String?
    let followers: Int
    let following: Int
    let publicRepos: Int

    enum CodingKeys: String, CodingKey {
        case login, id
        case avatarURL = "avatar_url"
        case htmlURL = "html_url"
        case name, bio, followers, following
        case publicRepos = "public_repos"
    }
}

struct Repo: Codable {
    let id: Int
    let name: String
    let fullName: String
    let description: String?
    let stargazersCount: Int
    let forksCount: Int
    let htmlURL: URL

    enum CodingKeys: String, CodingKey {
        case id, name
        case fullName = "full_name"
        case description
        case stargazersCount = "stargazers_count"
        case forksCount = "forks_count"
        case htmlURL = "html_url"
    }
}

