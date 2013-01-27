//
//  CECompareMacro.h
//  RouteTheMusic
//
//  Created by Anton Matosov on 1/27/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#import <Foundation/Foundation.h>

#define FLOAT_EQUAL(__lhs, __rhs, epsilon) (fabs((__lhs) - (__rhs)) < epsilon)
#define COORD_EQUAL(__lhs, __rhs) FLOAT_EQUAL(__lhs, __rhs, DBL_EPSILON)

