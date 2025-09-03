//
//  Modal.swift
//  CarTest
//
//  Created by Mohd Zuber Rehmani on 03/09/25.
//

import Foundation

struct Service: Identifiable {
    let id = UUID()
    let name: String
    let systemImage: String
    let imageName: String
}

let services: [Service] = [
    Service(name: "Annual Service", systemImage: "calendar", imageName: "car1"),
    Service(name: "AC Repair & Service", systemImage: "air.conditioner.horizontal", imageName: "car2"),
    Service(name: "Denting & Painting", systemImage: "paintbrush", imageName: "car3"),
    Service(name: "Battery Service", systemImage: "battery.100", imageName: "wheel"),
    Service(name: "Wheel Care Service", systemImage: "car.front.waves.up", imageName: "car1"),
    Service(name: "Windshield /Glass", systemImage: "rectangle.dashed", imageName: "car2"),
    Service(name: "Vehicle Inspection", systemImage: "checklist", imageName: "car3"),
    Service(name: "Road Side Assistance", systemImage: "road.lanes", imageName: "wheel"),
]

let spare: [Service] = [
    Service(name: "Wheels", systemImage: "road.lanes", imageName: "wheel"),
    Service(name: "Suspension", systemImage: "road.lanes", imageName: "wheel"),
    Service(name: "Wheels", systemImage: "road.lanes", imageName: "wheel"),
    Service(name: "Suspension", systemImage: "road.lanes", imageName: "wheel"),
    Service(name: "Wheels", systemImage: "road.lanes", imageName: "wheel"),
    Service(name: "Suspension", systemImage: "road.lanes", imageName: "wheel"),
]

struct BrandImage: Identifiable {
    let id = UUID()
    let imageName: String
}

let brandImage: [BrandImage] = [
    BrandImage(imageName: "carBrand2"),
    BrandImage(imageName: "carBrand3"),
    BrandImage(imageName: "carBrand1"),
    BrandImage(imageName: "carBrand2"),
    BrandImage(imageName: "carBrand3"),
    BrandImage(imageName: "carBrand1"),
    BrandImage(imageName: "carBrand2"),
    BrandImage(imageName: "carBrand3")
]


struct RecommendedService: Identifiable {
    let id = UUID()
    let imageName: String
    let title: String
    let details: [String]
}

let recommdendservices: [RecommendedService] = [
    RecommendedService(imageName: "service1", title: "General Services",
            details: ["Every 10kms/ 6Months", "Takes 4 Hrs", "3 Months Warranty", "Includes 9 Services"]),
    RecommendedService(imageName: "service2", title: "Water Wash",
            details: ["Every 10kms/ 6Months", "Takes 4 Hrs", "3 Months Warranty", "Includes 9 Services"]),
    RecommendedService(imageName: "service1", title: "General Services",
            details: ["Every 10kms/ 6Months", "Takes 4 Hrs", "3 Months Warranty", "Includes 9 Services"])
]


enum TabOptions {
    case home
    case service
    case spareParts
    case records
    
    var title: String {
        switch self {
        case .home:
            return "Home"
        case .service:
            return "Service"
        case .spareParts:
            return "Spare Parts"
        case .records:
            return "Records"
        }
    }
    
    var imageName: String {
        switch self {
        case .home:
            return "home"
        case .service:
            return "service"
        case .spareParts:
            return "spareParts"
        case .records:
            return "records"
        }
    }
}
