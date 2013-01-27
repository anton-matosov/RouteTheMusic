//
//  NKMapLocationButton.h
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/26/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import "CESmallButton.h"
#import "NKMapViewProtocol.h"

@interface NKMapLocationButton : CESmallButton

@property (weak, nonatomic) NSObject<NKMapViewProtocol>* mapView;

@end
