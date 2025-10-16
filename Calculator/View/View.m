//
//  View.m
//  Calculator
//
//  Created by yyyyy on 2025/10/8.
//

#import "View.h"
#import <Masonry/Masonry.h>

@implementation View
-(instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame: frame];
    self.backgroundColor = [UIColor blackColor];
    if (self) {
        UITextField *displaytext = [[UITextField alloc] init];
        displaytext.textAlignment = NSTextAlignmentRight;
        displaytext.font = [UIFont systemFontOfSize: 50 weight: UIFontWeightMedium];
        displaytext.textColor = [UIColor whiteColor];
        displaytext.text = @"0";
        displaytext.adjustsFontSizeToFitWidth = YES;
        displaytext.layer.cornerRadius = 10;
        displaytext.layer.masksToBounds = YES;
        displaytext.enabled = NO;
        [self addSubview: displaytext];
        self.textField = displaytext;
        
        
        [displaytext mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self).offset(20);
            make.right.equalTo(self).offset(-20);
            make.top.equalTo(self).offset(240);
            make.height.equalTo(@100);
        }];
        [self setupButtons];
    }
    return self;
}
- (void)setupButtons {
    NSArray *ary = @[@"AC", @"(", @")", @"/",
                     @"7", @"8", @"9", @"*",
                     @"4", @"5", @"6", @"-",
                     @"1", @"2", @"3", @"+",
                     @"0", @".", @"="];
    
    UIView *preView = nil;
    for (int i = 0; i < ary.count; i++) {
        UIButton *button = [UIButton buttonWithType:UIButtonTypeRoundedRect];
        [self addSubview:button];
        
        [button setTitle:ary[i] forState:UIControlStateNormal];
        [button setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
        button.titleLabel.font = [UIFont systemFontOfSize:37];
        button.tag = 100 + i;
        
        if (i == 0) {
            [button mas_makeConstraints:^(MASConstraintMaker *make) {
                make.left.equalTo(self).offset(20);
                make.top.equalTo(self.textField.mas_bottom).offset(10);
                make.size.equalTo(@80);
            }];
        } else if (i % 4 == 0 && i != 16) {
            [button mas_makeConstraints:^(MASConstraintMaker *make) {
                make.left.equalTo(self).offset(20);
                make.top.equalTo(preView.mas_bottom).offset(10);
                make.size.equalTo(@80);
            }];
        } else if (i == 16) {
            [button mas_makeConstraints:^(MASConstraintMaker *make) {
                make.left.equalTo(self).offset(20);
                make.top.equalTo(preView.mas_bottom).offset(10);
                make.width.equalTo(@170);
                make.height.equalTo(@80);
            }];
        } else {
            [button mas_makeConstraints:^(MASConstraintMaker *make) {
                make.left.equalTo(preView.mas_right).offset(10);
                make.top.equalTo(preView);
                make.size.equalTo(@80);
            }];
        }
        [button addTarget: self action: @selector(buttonTapped:) forControlEvents: UIControlEventTouchUpInside];
        button.layer.cornerRadius = 40;
        button.layer.masksToBounds = YES;
        preView = button;
    }
    

    for (UIView *subview in self.subviews) {
        if ([subview isKindOfClass:[UIButton class]]) {
            if (subview.tag < 103) {
                subview.backgroundColor = UIColor.lightGrayColor;
            } else if (subview.tag == 103 || subview.tag == 107 || subview.tag == 111 || subview.tag == 115 || subview.tag == 118) {
                subview.backgroundColor = UIColor.orangeColor;
            } else {
                subview.backgroundColor = UIColor.darkGrayColor;
            }
        }
    }
}
- (void)buttonTapped:(UIButton *)sender {
    if (self.buttonTapHandler) {
        self.buttonTapHandler(sender.currentTitle);
    }
}
/*
// Only override drawRect: if you perform custom drawing.
// An empty implementation adversely affects performance during animation.
- (void)drawRect:(CGRect)rect {
    // Drawing code
}
*/

@end
