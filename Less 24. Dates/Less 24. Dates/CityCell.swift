//
//  CityCell.swift
//  Less 24. Dates
//
//  Created by Виктория Дисбаланс on 22.03.26.
//

import UIKit

class CityCell: UITableViewCell {
   
    static var reuseIdentifier: String {
        return String(describing: self)
    }
    
    // MARK: - Properties
    private var timezone: TimeZone?
    
    // MARK: - Subviews
    private let cityInfoLabel = UILabel()
    private let timeLabel = UILabel()
    
    // MARK: - Lifecycle
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupSubViews()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        cityInfoLabel.text = nil
        timeLabel.text = nil
        timezone = nil
    }
    
    // MARK: - Layout
    private func setupSubViews() {
        cityInfoLabel.font = .systemFont(ofSize: 20, weight: .medium)
        
        timeLabel.font = .monospacedDigitSystemFont(ofSize: 20, weight: .regular)
        timeLabel.textColor = .systemBlue
        timeLabel.textAlignment = .right
        
        [cityInfoLabel, timeLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            contentView.addSubview($0)
        }
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            cityInfoLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            cityInfoLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            cityInfoLabel.trailingAnchor.constraint(lessThanOrEqualTo: timeLabel.leadingAnchor, constant: -8),
            
            timeLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            timeLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            timeLabel.widthAnchor.constraint(greaterThanOrEqualToConstant: 80)
        ])
    }
    
   func configure(with model: CityCellModel) {
       cityInfoLabel.text = model.cityName
       timezone = TimeZone(identifier: model.timezoneIdentifier)
       updateTime()
    }
    
    func updateTime() {
        guard let timezone = timezone else { return }
        
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm:ss"
        formatter.timeZone = timezone

        let now = Date()
        
        timeLabel.text = formatter.string(from: now)
        
    }
}

