//
//  NKMapView.h
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/20/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "NKMapViewProtocol.h"

@interface NKMapView : UIView<NKMapViewProtocol>

@property (strong, nonatomic) UIView<NKMapViewProtocol>* mapView;

@end
