//
//  RTMConfig.h
//  RouteTheMusic
//
//  Created by Anton Matosov on 12/18/12.
//  Copyright (c) 2012 Anton Matosov. All rights reserved.
//

#import <Foundation/Foundation.h>

static NSString* apiKey = @"c58b66906d4e4e29b1fd1bb9685034cb";

enum RTMDefaults
{
  defaultZoomLevel = 15,
};

static const double uiAutohideDelayAtStartup = 5.0;
static const double uiAutohideDelay = 2.0;
static const double uiAutohideAnimationDuration = 0.2;


#define STR(aString) aString ? aString : @""

static BOOL autoGeodecodeCurrentLocation = NO;
