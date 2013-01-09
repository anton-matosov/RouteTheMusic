//
//  UIImage+AllDevices.h
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/9/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface UIImage (AllDevices)

+ (UIImage*)imageNamedForDevice:(NSString*)name;

@end
