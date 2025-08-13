//
//  UserTableViewCell.swift
//  iOS_GitHub_User_Search_SanjuKM
//
//  Created by Sanju K Mohamed Sageer on 12/08/25.
//

import UIKit

final class UserTableViewCell: UITableViewCell {
    static let reuseId = "UserTableViewCell"
    
    @IBOutlet weak var avatarImageView: UIImageView!
    @IBOutlet weak var usernameLabel: UILabel!
    @IBOutlet weak var idLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        avatarImageView.clipsToBounds = true
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        avatarImageView.layer.cornerRadius = avatarImageView.frame.width / 2
    }
    
    func configure(with user: UserSummary) {
        usernameLabel.text = user.login
        idLabel.text = "ID: \(user.id)"
        avatarImageView.setImage(from: user.avatarURL, placeholder: UIImage(systemName: "person.crop.circle"))
    }
}
