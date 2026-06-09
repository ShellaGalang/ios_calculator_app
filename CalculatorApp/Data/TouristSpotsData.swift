//
//  TouristSpotsData.swift
//  CalculatorApp
//
//  Created by TRAINING 1 on 6/9/26.
//

import Foundation

// Wrapper for the array
struct TouristSpotsData {
    // static access data without creating an instance
    static let data: [TouristSpot] = [
        // Array of Tourist Spots
        TouristSpot(
            name: "Chocolate Hills",
            location: "Bohol",
            description: "Over 1,200 cone-shaped hills that turn brown in summer, resembling giant chocolates.",
            imageName: "chocolate_hills"
        ),
        TouristSpot(
            name: "Mayon Volcano",
            location: "Albay",
            description: "The world's most perfect volcanic cone, standing 2,463 meters above sea level.",
            imageName: "mayon_volcano"
        ),
        TouristSpot(
            name: "Underground River",
            location: "Palawan",
            description: "A UNESCO World Heritage Site featuring an 8.2km navigable underground river.",
            imageName: "underground_river"
        ),
        TouristSpot(
            name: "Kawasan Falls",
            location: "Cebu",
            description: "A stunning multi-tiered waterfall with crystal clear turquoise water.",
            imageName: "kawasan_falls"
        ),
        TouristSpot(
            name: "Rice Terraces",
            location: "Ifugao",
            description: "Ancient 2,000-year-old rice terraces carved into the mountains by the Ifugao people.",
            imageName: "rice_terraces"
        ),
        TouristSpot(
            name: "Hinatuan Enchanted River",
            location: "Surigao del Sur",
            description: "A mysterious deep river with unusually clear blue water connected to the sea.",
            imageName: "enchanted_river"
        ),
        TouristSpot(
            name: "Pagsanjan Falls",
            location: "Laguna",
            description: "Famous waterfalls reached by shooting the rapids on a traditional wooden boat.",
            imageName: "pagsanjan_falls"
        ),
        TouristSpot(
            name: "Mt. Pinatubo Crater Lake",
            location: "Zambales",
            description: "A stunning crater lake formed after the 1991 eruption of Mt. Pinatubo.",
            imageName: "mt_pinatubo"
        ),
        TouristSpot(
            name: "Vigan Heritage City",
            location: "Ilocos Sur",
            description: "A UNESCO World Heritage city preserving Spanish colonial architecture.",
            imageName: "vigan"
        ),
        TouristSpot(
            name: "Tubbataha Reef",
            location: "Palawan",
            description: "A UNESCO World Heritage marine sanctuary and one of the best dive sites in the world.",
            imageName: "tubbataha_reef"
        )

    ]
}
