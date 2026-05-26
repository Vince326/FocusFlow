//
//  ViewController.swift
//  FocusFlow
//
//  Created by Vincent Hunter on 5/23/26.
//

import UIKit

class ViewController: UIViewController, UITableViewDelegate {

    // MARK: - Properties
    
    private var tableView = UITableView()
    
    private var tasks: [Task] = [
        Task(title: "Buy Groceries", priority: .high),
        Task(title: "Call Dentist", priority: .low),
        Task(title: "Study some programming", priority: .medium),
        Task(title: "Go to sleep at 10:30 PM", priority: .medium)
        
    ]
    
    //MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupNavigationBar()
        setupTableView()
    }
    
    //MARK: - Setup
    
    private func setupNavigationBar() {
        title = "FocusFlow"
        navigationController?.navigationBar.prefersLargeTitles = true
        
        let addButton = UIBarButtonItem (
            barButtonSystemItem: .add,
            target: self,
            action: #selector(addTaskTapped)
        )
        navigationItem.rightBarButtonItem = addButton
    }
    
    private func setupTableView() {
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(TaskCell.self,
        forCellReuseIdentifier: "TaskCell")
        tableView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tableView)
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            ])
    }
    
    //MARK: - Actions
    
    @objc private func addTaskTapped() {
        let addTaskVC = AddTaskViewController()
        addTaskVC.delegate = self
        navigationController?.pushViewController(addTaskVC, animated: true)
    }
}

//MARK: - UITableViewDataSource

extension ViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "TaskCell", for: indexPath) as? TaskCell else {
            return UITableViewCell()
        }
        
        cell.configure(with: tasks[indexPath.row])
        
        return cell
    }
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return tasks.count
    }
}

//MARK: - AddTaskDelegate

extension ViewController: AddTaskDelegate {
    func didAddTask(_ task: Task) {
        tasks.append(task)
        
        //Insert a new row at the bottom with animation
        //instead of reloading the whole table
        let newIndexPath = IndexPath(row: tasks.count - 1, section: 0)
        tableView.insertRows(at: [newIndexPath], with: .automatic)
    }
}

