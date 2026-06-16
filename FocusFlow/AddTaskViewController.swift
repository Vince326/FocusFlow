//
//  AddTaskViewController.swift
//  FocusFlow
//
//  Created by Vincent Hunter on 5/25/26.
//

import UIKit

//MARK: - Delegate Protocol

//The contract between the two screens
//

protocol AddTaskDelegate: AnyObject {
    func didAddTask(_ task: Task)
    
}

class AddTaskViewController: UIViewController {
    //MARK: - Properties
    
    weak var delegate: AddTaskDelegate?
    
    //MARK: - UI Elements
    
    private var titleTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Task Title..."
        textField.borderStyle = .roundedRect
        textField.font = UIFont.systemFont(ofSize: 16)
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()
    
    private let priorityLabel: UILabel = {
        let label = UILabel()
        label.text = "Priority:"
        label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let priorityControl: UISegmentedControl = {
        let control = UISegmentedControl(items: ["High", "Medium", "Low"])
        control.selectedSegmentIndex = 1
        control.translatesAutoresizingMaskIntoConstraints = false
        return control
    }()
    
    private let datePicker: UIDatePicker = {
        let picker = UIDatePicker()
        picker.datePickerMode = .date
        picker.preferredDatePickerStyle = .compact
        picker.minimumDate = Date()
        picker.translatesAutoresizingMaskIntoConstraints = false
        return picker
    }()
    
    private let dueDateLabel: UILabel = {
        let label = UILabel()
        label.text = "Due Date"
        label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    //MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad( )
        setupNavigationBar()
        setupUI()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        //Shows keyboard automatically when the app opens
        titleTextField.becomeFirstResponder()
    }
    
    //MARK: - Setup
    
    private func setupNavigationBar() {
        title = "New Task"
        view.backgroundColor = .systemBackground
        navigationItem.largeTitleDisplayMode = .never
        
        let cancelButton = UIBarButtonItem(
            barButtonSystemItem: .cancel,
            target: self,
            action: #selector(cancelTapped)
            )
        
        let saveButton = UIBarButtonItem(
            barButtonSystemItem: .save,
            target: self,
            action: #selector(saveTapped)
        )
        
        navigationItem.leftBarButtonItem = cancelButton
        navigationItem.rightBarButtonItem = saveButton
                
    }
    
    private func setupUI() {
        view.addSubview(titleTextField)
        view.addSubview(priorityLabel)
        view.addSubview(priorityControl)
        view.addSubview(dueDateLabel)
        view.addSubview(datePicker)
    
        NSLayoutConstraint.activate([
            
            //TextField sits at top with padding
            
            titleTextField.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            titleTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            titleTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            titleTextField.heightAnchor.constraint(equalToConstant: 44),
            
            //Priority Label Below TextField
            
            priorityLabel.topAnchor.constraint(equalTo: titleTextField.bottomAnchor, constant: 28),
            priorityLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            
            //Segmented Control Section below the priority label
            priorityControl.topAnchor.constraint(equalTo: priorityLabel.bottomAnchor, constant: 10),
            priorityControl.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            priorityControl.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            //Due date label below the segmented control
            dueDateLabel.topAnchor.constraint(equalTo: priorityControl.bottomAnchor, constant: 28),
            dueDateLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            
            //Date Picker that's inline with the label
            datePicker.centerYAnchor.constraint(equalTo: dueDateLabel.centerYAnchor),
            datePicker.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
        ])
    }
    
    //MARK: - Actions
    
    @objc private func cancelTapped() {
        navigationController?.popViewController(animated: true)
        
    }
    
    @objc private func saveTapped() {
        //Guard: don't save if the title is empty or it's just whitespace
        guard let title = titleTextField.text, !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            shakeTextField()
            return
        }
        
        //Map segment index  -> Priority enum
        let priority: Task.Priority
        switch priorityControl.selectedSegmentIndex {
        case 0: priority = .high
        case 1: priority = .medium
        default: priority = .low
        }
        
        let isoFormatter = ISO8601DateFormatter()
        let dueDateString = isoFormatter.string(from: datePicker.date)
        let newTask = Task(title: title, priority: priority, dueDate: dueDateString, userId: 0)
        
        //Tell the delagate a task was created
        //this then calls didAddTask on ViewController
        
        delegate?.didAddTask(newTask)
        navigationController?.popViewController(animated: true)
    }
    
    //MARK: - Helpers
    
    private func shakeTextField() {
        let shake = CAKeyframeAnimation(keyPath: "transform.translation.x")
        shake.values = [0, -8, 8, -8, 8, -4, 4, 0]
        shake.duration = 0.5
        titleTextField.layer.add(shake, forKey: "shake")
        titleTextField.layer.borderColor = UIColor.red.cgColor
        titleTextField.layer.borderWidth = 1
        titleTextField.layer.cornerRadius = 6
        
        //Reset border after a moment
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            self.titleTextField.layer.borderWidth = 0
        }
        
    }
}

