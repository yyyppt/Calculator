//
//  View.h
//  Calculator
//
//  Created by yyyyy on 2025/10/8.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface View : UIView

@property(nonatomic, strong)UITextField *textField;
@property(nonatomic, copy) void(^buttonTapHandler)(NSString *title);
@end

NS_ASSUME_NONNULL_END
