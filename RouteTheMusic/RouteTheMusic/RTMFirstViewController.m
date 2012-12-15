//
//  RTMFirstViewController.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 12/15/12.
//  Copyright (c) 2012 Anton Matosov. All rights reserved.
//

#import "RTMFirstViewController.h"
#import "RMCloudMadeMapSource.h"
#import "RMMarkerManager.h"

@interface RTMFirstViewController ()

@end

@implementation RTMFirstViewController

@synthesize mapView = _mapView;

-(void)viewDidLoad
{
  [super viewDidLoad];
  [RMMapView class];
	
  NSLog(@"View did load");
	// init CloudMade tilesourse
	id cmTilesource = [[RMCloudMadeMapSource alloc]
                     initWithAccessKey:@"c58b66906d4e4e29b1fd1bb9685034cb"
                     styleNumber:1];
	
	// have to initialize the RMMapContents object explicitly if we want it to use a particular tilesource
	id content = [[RMMapContents alloc] initWithView:self.mapView tilesource: cmTilesource];
	(void)content;
  
	//Set Map For Some initial location (by Default Sydney, Australia - RouteMe author's place)
	CLLocationCoordinate2D initLocation;
	// somewhere in London...
	// Web PermLink: http://maps.cloudmade.com/?lat=51.51383&lng=-0.127523&zoom=16&styleId=1&opened_tab=0
	initLocation.longitude = -0.127523;
	initLocation.latitude  = 51.51383;
	
	// point map to location and set apropriate zoom
	[self.mapView moveToLatLong: initLocation];
	[self.mapView.contents setZoom: 15];
  
  [self addMarkerAt:initLocation];
}

-(void) addMarkerAt:(CLLocationCoordinate2D) markerPosition
{
  UIImage *blueMarkerImage = [UIImage imageNamed:@"marker-blue.png"];
  RMMarker *newMarker = [[RMMarker alloc] initWithUIImage:blueMarkerImage anchorPoint:CGPointMake(.5, 1.)];
  [self.mapView.contents.markerManager addMarker:newMarker AtLatLong:markerPosition];
}

- (void)didReceiveMemoryWarning
{
	// Releases the view if it doesn't have a superview.
  [super didReceiveMemoryWarning];
	
  [self.mapView didReceiveMemoryWarning];
}

@end
