//
//  TouristSpotViewController.swift
//  CalculatorApp
//
//  Created by TRAINING 1 on 6/9/26.
//

import UIKit

class TouristSpotViewController: UITableViewController {
    
    // Load spots data
    let spots = TouristSpotsData.data
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Tourist Spots"
        // calculates each row's height automatically based on the content inside
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 300 // gives autolayout a starting guess for the row height
    }
    
    // Number of Rows
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return spots.count
    }
    
    // Configure each cell (What should each row look like)
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "TouristSpotCell", for: indexPath) as! TouristSpotCell
        
        let spot = spots[indexPath.row]
        cell.spotName.text = spot.name
        cell.spotDescription.text = spot.description
        cell.spotImageView.image = UIImage(named: spot.imageName) ?? UIImage(systemName: "photo.fill")
        
        return cell // Hands the configured cell back to the table view to display 
        
    }
}
