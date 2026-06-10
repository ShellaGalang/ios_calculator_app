//
//  TouristSpotCell.swift
//  CalculatorApp
//
//  Created by TRAINING 1 on 6/9/26.
//

import UIKit

class TouristSpotCell: UITableViewCell {

    @IBOutlet weak var spotImageView: UIImageView!
    @IBOutlet weak var spotName: UILabel!
    @IBOutlet weak var spotDescription: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        // Image
        imageStyle(spotImageView)
        
        // Name label
        nameStyle(spotName)
        
        // Description label
        descriptionStyle(spotDescription)
        
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    // Image styling
    func imageStyle(_ image: UIImageView) {
        image.contentMode = .scaleAspectFill
        image.clipsToBounds = true
    }
    
    // Name styling
    func nameStyle(_ label: UILabel) {
        label.font = UIFont.boldSystemFont(ofSize: 18)
        label.textAlignment = .center
        label.numberOfLines = 1
    }
    
    func descriptionStyle(_ label: UILabel) {
        label.font = UIFont.systemFont(ofSize: 13, weight: .regular)
        label.textAlignment = .center
        label.numberOfLines = 0 // allows multiple lines
        label.lineBreakMode = .byWordWrapping
    }

}
