//
//  RTMMapViewController.h
//  RouteTheMusic
//
//  Created by Anton Matosov on 12/18/12.
//  Copyright (c) 2012 Anton Matosov. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "RMMapView.h"
#import "RTMMapMarker.h"
#import "RTMCurrentLocation.h"

@protocol RTMMapDelegate <NSObject>

@required
-(void) showLocationOnMap:(CLLocationCoordinate2D)location withName:(NSString*)name;

@end

@interface RTMMapViewController : UIViewController<UITabBarControllerDelegate, RTMMapDelegate>

@property (weak, nonatomic) IBOutlet RMMapView* mapView;
@property (weak, nonatomic) IBOutlet UISearchBar *searchBar;

@property (strong, nonatomic) IBOutlet RTMCurrentLocation* currentLocation;
@property (strong, nonatomic) IBOutlet RTMMapMarker* currentLocationMarker;
@property (weak, nonatomic) IBOutlet UILabel *coordinatesLabel;

@end
