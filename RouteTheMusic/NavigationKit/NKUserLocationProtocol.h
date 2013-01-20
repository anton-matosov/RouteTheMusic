//
//  NKUserLocationProtocol.h
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/20/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "NKAnnotationProtocol.h"

//Clone of the MKUserLocation
@protocol NKUserLocationProtocol <NKAnnotationProtocol>

// Returns YES if the user's location is being updated.
@property (readonly, nonatomic, getter=isUpdating) BOOL updating;

// Returns nil if the owning MKMapView's showsUserLocation is NO or the user's location has yet to be determined.
@property (readonly, retain, nonatomic) CLLocation *location;

// Returns nil if not in MKUserTrackingModeFollowWithHeading
@property (readonly, nonatomic, retain) CLHeading *heading;

// The title to be displayed for the user location annotation.
@property (nonatomic, copy) NSString *title;

// The subtitle to be displayed for the user location annotation.
@property (nonatomic, copy) NSString *subtitle;

@end