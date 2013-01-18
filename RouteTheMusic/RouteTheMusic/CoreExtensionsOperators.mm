//
//  CoreExtensionsOperators.cpp
//
//  Created by Anton Matosov on 1/18/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#include "CoreExtensionsOperators.h"
#include <math.h>

#define FLOAT_EQUAL(__lhs, __rhs, epsilon) (fabs((__lhs) - (__rhs)) < epsilon)

#define COORD_EQUAL(__lhs, __rhs) FLOAT_EQUAL(__lhs, __rhs, DBL_EPSILON)

bool operator==(const CLLocationCoordinate2D& lhs, const CLLocationCoordinate2D& rhs)
{
  bool areEqual = COORD_EQUAL(lhs.latitude, rhs.latitude) && COORD_EQUAL(lhs.longitude, rhs.longitude);
  
  //NSLog(@"%0.10g == %0.10g,  %0.10g == %0.10g, equal: %d", lhs.latitude, rhs.latitude, lhs.longitude, rhs.longitude, areEqual);
  
  return areEqual;
}