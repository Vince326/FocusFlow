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
    
    //MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad( )
        setupNavigationBar()
        setupUI()
    }
}

