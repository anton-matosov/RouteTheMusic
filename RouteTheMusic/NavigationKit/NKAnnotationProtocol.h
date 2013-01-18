//
//  NKAnnotation.h
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/16/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <MapKit/MKAnnotation.h>

@protocol NKAnnotationProtocol <MKAnnotation>

@end

typedef NSObject<NKAnnotationProtocol> NKAnnotation;
