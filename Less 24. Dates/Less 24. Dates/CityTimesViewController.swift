//
//  CityTimesViewController.swift
//  Less 24. Dates
//
//  Created by Виктория Дисбаланс on 22.03.26.
//

import UIKit

class CityTimesViewController: UIViewController {
    
    // MARK: - Properties
    let cities: [CityCellModel] = [
        CityCellModel(cityName: "Лондон", timezoneOffset: 0),
        CityCellModel(cityName: "Нью-Йорк", timezoneOffset: -5),
        CityCellModel(cityName: "Токио", timezoneOffset: 9),
        CityCellModel(cityName: "Москва", timezoneOffset: 3),
        CityCellModel(cityName: "Дубай", timezoneOffset: 4),
        CityCellModel(cityName: "Пекин", timezoneOffset: 8),
        CityCellModel(cityName: "Сидней", timezoneOffset: 11),
        CityCellModel(cityName: "Лос-Анджелес", timezoneOffset: -8),
        CityCellModel(cityName: "Берлин", timezoneOffset: 1),
        CityCellModel(cityName: "Сан-Паулу", timezoneOffset: -3),
        CityCellModel(cityName: "Минск", timezoneOffset: 3)
    ]
    
    private var timer: Timer?
    
    // MARK: - Subviews
    let tableView = UITableView()
    
    
    // MARK: - Lifecycles
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViewProperties()
        setupSubViews()
        setupConstraints()
        startTimer()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        timer?.invalidate()
        timer = nil
    }
    
    // MARK: - Layout
    private func setupViewProperties() {
        view.backgroundColor = .systemBackground
        title = "Мировое время"
    }
    
    private func setupSubViews() {
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(CityCell.self, forCellReuseIdentifier: CityCell.reuseIdentifier)
        
        view.addSubview(tableView)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
        tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
        tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
        tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
        tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
    }
    
    // MARK: - Actions
    
    private func startTimer() {
        timer = Timer.scheduledTimer(
            timeInterval: 1.0,
            target: self,
            selector: #selector(updateVisibleCells),
            userInfo: nil,
            repeats: true)
    }
    
    @objc private func updateVisibleCells() {
        for cell in tableView.visibleCells {
            guard let cityCell = cell as? CityCell else { continue }
            cityCell.updateTime()
        }
    }
}


// MARK: - Extensions

extension CityTimesViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return cities.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: CityCell.reuseIdentifier,
            for: indexPath
        ) as? CityCell else {
            return UITableViewCell()
        }
        cell.configure(with: cities[indexPath.row])
        return cell
    }
}


extension CityTimesViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 50
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
                
                let city = cities[indexPath.row]
                let alert = UIAlertController(
                    title: city.cityName,
                    message: "Часовой пояс: UTC\(city.timezoneOffset >= 0 ? "+" : "")\(city.timezoneOffset)",
                    preferredStyle: .alert
                )
        
                alert.addAction(UIAlertAction(title: "OK", style: .default))
                present(alert, animated: true)
    }
}


#Preview {
    CityTimesViewController()
}
