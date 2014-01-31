//
//  RTMGeocodingSearchHistory.h
//  RouteTheMusic
//
//  Created by Anton Matosov on 12/21/12.
//  Copyright (c) 2012 Anton Matosov. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <UIKit/UITableView.h>


@interface CEStringListTableDataSource : NSObject<UITableViewDataSource>

-(NSString*) stringAtIndex:(NSInteger) index;
-(void) addString:(NSString*) historyEntry;
-(void) filterListByMask:(NSString*) mask;

@end
