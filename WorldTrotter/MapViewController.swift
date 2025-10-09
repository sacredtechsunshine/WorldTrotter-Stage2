//
//  MapViewController.swift
//  WorldTrotter
//
//  Created by April on 9/11/25.
//

import UIKit
<<<<<<< HEAD

class MapViewController:UIViewController
{
=======
import MapKit

class MapViewController:UIViewController
{
    var mapView: MKMapView!
        override func loadView(){
            // Create a map view
            mapView = MKMapView()
            // Set it as *the* view of this view controller
            view = mapView
            
            //segmented constraints
            let segmentedControl
                        = UISegmentedControl(items: ["Standard", "Hybrid", "Satellite"])
                segmentedControl.backgroundColor
                        = UIColor.white.withAlphaComponent(0.5)
                segmentedControl.selectedSegmentIndex = 0
            
                segmentedControl.addTarget(self,
                                       action: #selector(mapTypeChanged(_:)),
                                       for: .valueChanged)
                segmentedControl.translatesAutoresizingMaskIntoConstraints = false
                view.addSubview(segmentedControl)
            
            //define constraints
            let topConstraint
                    = segmentedControl.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor,
                        constant: 8)
            
            let margins = view.layoutMarginsGuide
            let leadingConstraint
                    = segmentedControl.leadingAnchor.constraint(equalTo: margins.leadingAnchor)
            let trailingConstraint
                    = segmentedControl.trailingAnchor.constraint(equalTo: margins.trailingAnchor)
            
            //activate contraints
            topConstraint.isActive = true
            leadingConstraint.isActive = true
            trailingConstraint.isActive = true
        }
>>>>>>> abf468a (Stage2 baseline (includes Chapter 5 & 6 class updates))
    
    override func viewDidLoad() {
        super.viewDidLoad()
        print("MapViewController loaded its view.")
    }
<<<<<<< HEAD
=======
    
    //case function for segmented controls
    @objc func mapTypeChanged(_ segControl: UISegmentedControl) {
        switch segControl.selectedSegmentIndex {
        case 0:
            mapView.mapType = .standard
        case 1:
            mapView.mapType = .hybrid
        case 2:
            mapView.mapType = .satellite
        default:
            break
        }
    }
>>>>>>> abf468a (Stage2 baseline (includes Chapter 5 & 6 class updates))
}

