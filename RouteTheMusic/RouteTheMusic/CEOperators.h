//
//  CoreExtensionsOperators.h
//
//  Created by Anton Matosov on 1/18/13.
//  Copyright (c) 2013 Anton Matosov. All rights reserved.
//

#ifndef __CoreExtensionsOperators__
#define __CoreExtensionsOperators__

#include <CoreLocation/CLLocation.h>

bool operator==(const CLLocationCoordinate2D& lhs, const CLLocationCoordinate2D& rhs);

#endif /* defined(__CoreExtensionsOperators__) */
