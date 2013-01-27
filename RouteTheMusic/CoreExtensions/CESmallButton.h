//
//  CESmallButton.h
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/27/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface CESmallButton : UIButton

@property (nonatomic) UIEdgeInsets hitTestEdgeInsets;

- (void) setButtonTouchableSize:(CGSize)size;

@end
