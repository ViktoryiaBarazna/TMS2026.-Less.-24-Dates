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
        CityCellModel(cityName: "Лондон", timezoneIdentifier: "Europe/London"),
        CityCellModel(cityName: "Нью-Йорк", timezoneIdentifier: "America/New_York"),
        CityCellModel(cityName: "Токио", timezoneIdentifier: "Asia/Tokyo"),
        CityCellModel(cityName: "Москва", timezoneIdentifier: "Europe/Moscow"),
        CityCellModel(cityName: "Дубай", timezoneIdentifier: "Asia/Dubai"),
        CityCellModel(cityName: "Пекин", timezoneIdentifier: "Asia/Shanghai"),
        CityCellModel(cityName: "Сидней", timezoneIdentifier: "Australia/Sydney"),
        CityCellModel(cityName: "Лос-Анджелес", timezoneIdentifier: "America/Los_Angeles"),
        CityCellModel(cityName: "Берлин", timezoneIdentifier: "Europe/Berlin"),
        CityCellModel(cityName: "Сан-Паулу", timezoneIdentifier: "America/Sao_Paulo"),
        CityCellModel(cityName: "Минск", timezoneIdentifier: "Europe/Minsk")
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
        let timezone = TimeZone(identifier: city.timezoneIdentifier)
        let offsetHours = (timezone?.secondsFromGMT() ?? 0) / 3600
        let sign = offsetHours >= 0 ? "+" : ""
        
        let message = "Смещение от UTC: \(sign)\(offsetHours) часа(о"
        
        let alert = UIAlertController(
                   title: city.cityName,
                   message: message,
                   preferredStyle: .alert
               )
               
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}


#Preview {
    CityTimesViewController()
}
