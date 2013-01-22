//
//  RTMMapViewController.h
//  RouteTheMusic
//
//  Created by Anton Matosov on 12/18/12.
//  Copyright (c) 2012 Anton Matosov. All rights reserved.
//

#import <UIKit/UIKit.h>
#import <MapKit/MKMapView.h>
#import "NKMapView.h"
#import "RTMMapMarker.h"
#import "RTMCurrentLocation.h"
#import "RTMMapDelegate.h"

@interface RTMMapViewController : UIViewController<UITabBarControllerDelegate, RTMMapDelegate>

@property (weak, nonatomic) IBOutlet NKMapView* mapView;
@property (weak, nonatomic) IBOutlet UISearchBar *searchBar;

@property (strong, nonatomic) IBOutlet RTMCurrentLocation* currentLocation;
@property (weak, nonatomic) IBOutlet UITextView *debugPanelText;

@end
