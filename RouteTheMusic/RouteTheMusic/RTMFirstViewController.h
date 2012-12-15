//
//  RTMFirstViewController.h
//  RouteTheMusic
//
//  Created by Anton Matosov on 12/15/12.
//  Copyright (c) 2012 Anton Matosov. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "RMMapView.h"
#import "GeocoderManager.h"

@interface RTMFirstViewController : UIViewController <GeoCoderDelegate, UISearchBarDelegate>

@property (weak, nonatomic) IBOutlet RMMapView* mapView;
@property (strong, nonatomic) GeocoderManager* geocoder;
@property (weak, nonatomic) IBOutlet UISearchBar *searchBar;

@end
