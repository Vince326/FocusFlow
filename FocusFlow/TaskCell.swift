//
//  TaskCell.swift
//  FocusFlow
//
//  Created by Vincent Hunter on 5/26/26.
//

import UIKit

class TaskCell: UITableViewCell {
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .semibold)
        label.textColor = .label
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let dueDateLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14, weight: .regular)
        label.textColor = .secondaryLabel
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let priorityBar: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let priorityBadge: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupViews()
        setupConstraints()
    }
    
    
    required init?(coder: NSCoder) {
    fatalError("init(coder:) has not been implemented")
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        priorityBar.backgroundColor = nil
    }
    
    //MARK: - Setup
    
    private func setupViews() {
        //Add subviews to contentView
        
        contentView.addSubview(titleLabel)
        contentView.addSubview(dueDateLabel)
        contentView.addSubview(priorityBar)
        contentView.addSubview(priorityBadge)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            
            //Priority Bar - the thin strip on the left edge
            priorityBar.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            priorityBar.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            priorityBar.topAnchor.constraint(equalTo: contentView.topAnchor),
            priorityBar.widthAnchor.constraint(equalToConstant: 4),
            
            //Title Label
            titleLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            titleLabel.leadingAnchor.constraint(equalTo: priorityBar.trailingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: priorityBadge.leadingAnchor, constant: -12),
            
            //Due date label - sits below the title
            dueDateLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 4),
            dueDateLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            dueDateLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12),
            
            //Priority Badge - pinned to the right edge
            priorityBadge.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            priorityBadge.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            priorityBadge.widthAnchor.constraint(equalToConstant: 68),
            ])
    }
    
    //MARK: - Configuration
    
    func configure(with task: Task) {
        
        //Parse the date from the server
        let isoFormatter =  ISO8601DateFormatter()
        guard let date = isoFormatter.date(from: task.dueDate) else {
            dueDateLabel.text = "No due date"
            return
        }
        //Converts the date into a readable format
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d"
        //Due date label
        dueDateLabel.text = "Due \(formatter.string(from: date))"
        //Task title
        titleLabel.text = task.title
        
        //Priority Color Bar
        priorityBar.backgroundColor = task.priority.color
        
        //Priority Badge Styling
        priorityBadge.text = task.priority.rawValue.uppercased()
        priorityBadge.font = .systemFont(ofSize: 10, weight: .bold)
        priorityBadge.textColor = task.priority.color
        priorityBadge.textAlignment = .center
        priorityBadge.layer.cornerRadius = 4
        priorityBadge.layer.borderWidth = 1
        priorityBadge.layer.borderColor = task.priority.color.cgColor
    }
}
