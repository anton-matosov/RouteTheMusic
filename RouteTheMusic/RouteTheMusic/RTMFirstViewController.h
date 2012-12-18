//
//  RTMFirstViewController.h
//  RouteTheMusic
//
//  Created by Anton Matosov on 12/15/12.
//  Copyright (c) 2012 Anton Matosov. All rights reserved.
//

#import <UIKit/UIKit.h>
#include <CoreLocation/CoreLocation.h>
#import "RMMapView.h"
#import "CMRoutingManager.h"
#import "GeocoderManager.h"

@interface RTMFirstViewController
  : UIViewController <
      GeoCoderDelegate
    , CMRoutingManagerDelegate
    , UISearchBarDelegate
    , CLLocationManagerDelegate
  >

@property (weak, nonatomic) IBOutlet RMMapView* mapView;
@property (weak, nonatomic) IBOutlet UISearchBar *searchBar;

@property (strong, nonatomic) GeocoderManager* geocoder;
@property (strong, nonatomic) CMRoutingManager* routingManager;
@property (strong, nonatomic) CLLocationManager* locationManager;
@property (strong, nonatomic) RMMarker* currentLocation;

@end
