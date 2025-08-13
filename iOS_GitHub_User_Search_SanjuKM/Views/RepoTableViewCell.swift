//
//  RepoTableViewCell.swift
//  iOS_GitHub_User_Search_SanjuKM
//
//  Created by Sanju K Mohamed Sageer on 12/08/25.
//

import UIKit

final class RepoTableViewCell: UITableViewCell {
    static let reuseId = "RepoTableViewCell"
    
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var statsLabel: UILabel!
    
    func configure(with repo: Repo) {
        nameLabel.text = repo.name
        descriptionLabel.text = repo.description ?? "No description"
        statsLabel.text = "⭐️ \(repo.stargazersCount)  🍴 \(repo.forksCount)"
    }
}

