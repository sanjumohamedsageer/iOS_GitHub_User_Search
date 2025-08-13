//
//  ProfileViewController.swift
//  iOS_GitHub_User_Search_SanjuKM
//
//  Created by Sanju K Mohamed Sageer on 12/08/25.
//

import UIKit

final class ProfileViewController: UIViewController {
    var viewModel: ProfileViewModel!
    
    @IBOutlet weak var avatarImageView: UIImageView!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var bioLabel: UILabel!
    @IBOutlet weak var statsLabel: UILabel!
    @IBOutlet weak var tableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = viewModel.username
        configureTableView()
        bindViewModel()
        viewModel.fetchUser()
        viewModel.fetchRepos(refresh: true)
        avatarImageView.clipsToBounds = true
        avatarImageView.layer.cornerRadius = avatarImageView.frame.width / 2
    }
    private func configureTableView() {
        tableView.delegate = self
        tableView.dataSource = self
        tableView.tableFooterView = UIView()
        let rc = UIRefreshControl()
        rc.addTarget(self, action: #selector(refresh), for: .valueChanged)
        tableView.refreshControl = rc
    }
    
    private func bindViewModel() {
        viewModel.onUserUpdated = { [weak self] in
            guard let self = self, let user = self.viewModel.user else { return }
            self.avatarImageView.setImage(from: user.avatarURL, placeholder: UIImage(systemName: "person.crop.circle"))
            self.nameLabel.text = user.name ?? user.login
            self.bioLabel.text = user.bio ?? "No bio"
            self.statsLabel.text = "Followers: \(user.followers) • Repos: \(user.publicRepos)"
        }
        viewModel.onReposUpdated = { [weak self] in
            self?.tableView.refreshControl?.endRefreshing()
            self?.tableView.reloadData()
        }
        viewModel.onError = { [weak self] message in
            self?.tableView.refreshControl?.endRefreshing()
            let ac = UIAlertController(title: "Error", message: message, preferredStyle: .alert)
            ac.addAction(UIAlertAction(title: "OK", style: .default))
            self?.present(ac, animated: true)
        }
    }
    
    @objc private func refresh() {
        viewModel.fetchRepos(refresh: true)
    }
}

extension ProfileViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { viewModel.repoCount }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: RepoTableViewCell.reuseId, for: indexPath) as! RepoTableViewCell
        cell.configure(with: viewModel.repo(at: indexPath.row))
        return cell
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let offsetY = scrollView.contentOffset.y
        let contentHeight = scrollView.contentSize.height
        let height = scrollView.bounds.size.height
        if offsetY > contentHeight - height - 120 {
            viewModel.fetchRepos()
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        UIApplication.shared.open(viewModel.repo(at: indexPath.row).htmlURL)
    }
}


