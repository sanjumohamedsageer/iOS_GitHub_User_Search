//
//  SearchViewController.swift
//  iOS_GitHub_User_Search_SanjuKM
//
//  Created by Sanju K Mohamed Sageer on 12/08/25.
//

import UIKit

final class SearchViewController: UIViewController {
    @IBOutlet weak var tableView: UITableView!
    private let viewModel = SearchViewModel()
    private let searchController = UISearchController(searchResultsController: nil)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "GitHub User Search"
        configureSearch()
        configureTableView()
        bindViewModel()
    }

    private func configureSearch() {
        navigationItem.searchController = searchController
        searchController.obscuresBackgroundDuringPresentation = false
        searchController.searchBar.delegate = self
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
        viewModel.onDataUpdated = { [weak self] in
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
        guard let query = searchController.searchBar.text, !query.isEmpty else {
            tableView.refreshControl?.endRefreshing()
            return
        }
        viewModel.search(query: query)
    }

//    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
//        if segue.identifier == "ShowProfileSegue",
//           let dest = segue.destination as? ProfileViewController,
//           let username = sender as? String {
//            dest.viewModel = ProfileViewModel(username: username)
//        }
//    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        print("DEBUG: prepare(for segue:) called with identifier = \(segue.identifier ?? "nil")")
        print("DEBUG: sender type = \(type(of: sender)) value = \(String(describing: sender))")
        
        if segue.identifier == "ShowProfileSegue",
           let dest = segue.destination as? ProfileViewController,
           let username = sender as? String {
            print("DEBUG: Creating ProfileViewModel with username = \(username)")
            dest.viewModel = ProfileViewModel(username: username)
        } else {
            print("DEBUG: Could not set viewModel — check segue identifier and sender type")
        }
    }

}

extension SearchViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { viewModel.count }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: UserTableViewCell.reuseId, for: indexPath) as! UserTableViewCell
        cell.configure(with: viewModel.user(at: indexPath.row))
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let username = viewModel.user(at: indexPath.row).login
           performSegue(withIdentifier: "ShowProfileSegue", sender: username)
    }
}

extension SearchViewController: UISearchBarDelegate {
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        guard let q = searchBar.text, !q.isEmpty else { return }
        viewModel.search(query: q)
    }

    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        if searchText.count >= 2 {
            viewModel.search(query: searchText)
        } else if searchText.isEmpty {
            tableView.reloadData()
        }
    }
}

