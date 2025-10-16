//
//  Model.h
//  Calculator
//
//  Created by yyyyy on 2025/10/8.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface Model : NSObject
double evalExpression(const char *expr);
@end

NS_ASSUME_NONNULL_END
