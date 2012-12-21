//
//  RTMSearchResultCell.h
//  RouteTheMusic
//
//  Created by Anton Matosov on 12/21/12.
//  Copyright (c) 2012 Anton Matosov. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface RTMSearchResultCell : UITableViewCell
@property (weak, nonatomic) IBOutlet UILabel *name;
@property (weak, nonatomic) IBOutlet UILabel *distance;
@property (weak, nonatomic) IBOutlet UILabel *location;

@end
