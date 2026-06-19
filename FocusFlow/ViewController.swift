//
//  ViewController.swift
//  FocusFlow
//
//  Created by Vincent Hunter on 5/23/26.
//

import UIKit

class ViewController: UIViewController {

    // MARK: - Properties
    
    private var tableView = UITableView()
    
    private var tasks: [Task] = [
        Task(title: "Buy Groceries", priority: .high, dueDate:"2026-06-15T00:00:00.000Z" ,userId: 0),
        Task(title: "Call Dentist", priority: .low, dueDate: "2026-06-15T00:00:00.000Z", userId: 0),
        Task(title: "Study some programming", priority: .medium, dueDate: "2026-06-15T00:00:00.000Z", userId: 0),
        Task(title: "Go to sleep at 10:30 PM", priority: .medium, dueDate: "2026-06-15T00:00:00.000Z", userId: 0)
        
    ]
    
    //MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupNavigationBar()
        setupTableView()
        updateEmptyState()
        
       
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
    
    //MARK: - Empty TableView Label
    func updateEmptyState() {
        if tasks.isEmpty {
          let emptyLabel = UILabel()
            emptyLabel.text = "No tasks yet\nTap + to add your first task"
            emptyLabel.textAlignment = .center
            emptyLabel.numberOfLines = 2
            emptyLabel.textColor = .secondaryLabel
            emptyLabel.font = .systemFont(ofSize: 16, weight: .regular)
            tableView.backgroundView = emptyLabel
        } else {
            tableView.backgroundView = nil
        }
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

//MARK: - UITableViewDelegate

extension ViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
    }
    
    //left Swipe, delete task Method
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let delete = UIContextualAction(style: .destructive, title: "Delete") { _, _, isDone in
            self.tasks.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .automatic)
            self.updateEmptyState()
            isDone(true)
        }
            return UISwipeActionsConfiguration(actions: [delete])
    }
    
    //Right Swipe, Complete Method
    func tableView(_ tableView: UITableView, leadingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let task = tasks[indexPath.row]
        
        let complete = UIContextualAction(style: .normal, title: task.isCompleted ? "Undo" : "Done") { _, _, isDone in
            self.tasks[indexPath.row].isCompleted.toggle()
            tableView.reloadRows(at: [indexPath], with: .automatic)

            isDone(true)
            
        }
        complete.backgroundColor = task.isCompleted ? .systemGray: .systemGreen
        return UISwipeActionsConfiguration(actions: [complete])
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
        updateEmptyState()
    }
}

