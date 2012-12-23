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

@interface RTMSearchResultsTableViewController : UITableViewController<UISearchDisplayDelegate, UISearchBarDelegate>
//NSObject<UITableViewDataSource, UITableViewDelegate, UISearchBarDelegate, UISearchDisplayDelegate>

@property (weak, nonatomic) RTMCurrentLocation* currentLocation;

@end
