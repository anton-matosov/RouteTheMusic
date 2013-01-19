//
//  UIImage+AllDevices.m
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/9/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import "UIImage+AllDevices.h"

@implementation UIImage (AllDevices)


+ (UIImage*)imageNamedForDevice:(NSString*)name
{
  if ([self is5thGenPhone])
  {
    return [self loadImageForDevice:[self fixupNameToDeviceSpecific:name]];
  }
  
  return [UIImage imageNamed: name];
}

+ (BOOL) is5thGenPhone
{
  static BOOL result;
  
  static dispatch_once_t onceToken;
  dispatch_once(&onceToken, ^{
    result = (UI_USER_INTERFACE_IDIOM() == UIUserInterfaceIdiomPhone) && (([UIScreen mainScreen].bounds.size.height * [UIScreen mainScreen].scale) >= 1136.0f);
  });
  
  return result;
}

+ (NSString*) fixupNameToDeviceSpecific:(NSString*)name
{
  //Check if is there a path extension or not
  if (name.pathExtension.length)
  {
    name = [name stringByReplacingOccurrencesOfString: [NSString stringWithFormat:@".%@", name.pathExtension]
                                           withString: [NSString stringWithFormat:@"-568h@2x.%@", name.pathExtension ] ];
    
  }
  else
  {
    name = [name stringByAppendingString:@"-568h@2x"];
  }
  
  return name;
}

+ (UIImage*) loadImageForDevice:(NSString*)name
{
  //load the image e.g from disk or cache
  UIImage *image = [UIImage imageNamed: name ];
  if (image)
  {
    //strange Bug in iOS, the image name have a "@2x" but the scale isn't 2.0f
    return [UIImage imageWithCGImage: image.CGImage scale:2.0f orientation:image.imageOrientation];
  }
  
  return image;
}

@end
