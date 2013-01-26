//
//  RTMSearchResultsTableViewController.h
//  RouteTheMusic
//
//  Created by Anton Matosov on 12/20/12.
//  Copyright (c) 2012 Anton Matosov. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "RTMSearchResultCell.h"
#import "RTMCurrentLocation.h"
#import "RTMMapViewController.h"

@interface RTMSearchResultsTableViewController : UITableViewController<UISearchDisplayDelegate, UISearchBarDelegate>

@property (weak, nonatomic) IBOutlet UISearchBar* searchBar;
@property (strong, nonatomic) RTMCurrentLocation* currentLocation;

typedef UIViewController<RTMMapDelegate> MapDelegate;
@property (weak, nonatomic) MapDelegate* delegate;

@end
