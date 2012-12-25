//
//  RTMGeocodingSearchHistory.h
//  RouteTheMusic
//
//  Created by Anton Matosov on 12/21/12.
//  Copyright (c) 2012 Anton Matosov. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <UIKit/UITableView.h>


@interface RTMGeocodingSearchHistory : NSObject<UITableViewDataSource>

-(NSString*) objectAtIndex:(NSInteger) index;
-(void) addEntryToHistory:(NSString*) historyEntry;
-(void) filterHistoryByMask:(NSString*) mask;

@end
