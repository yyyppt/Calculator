//
//  ViewController.m
//  Calculator
//
//  Created by yyyyy on 2025/10/8.
//

#import "ViewController.h"
#import "View.h"
#import "Model.h"
@interface ViewController ()
@property(nonatomic, strong)View *calcuView;
@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.calcuView = [[View alloc] initWithFrame: self.view.bounds];
    [self.view addSubview: self.calcuView];
    __weak typeof(self) weakSelf = self;
    self.calcuView.buttonTapHandler = ^(NSString *title) {
        [weakSelf handleButton:title];
    };
    
}

- (BOOL)isOperator:(NSString *)ch {
    NSArray *operators = @[@"+", @"-", @"*", @"/", @"."];
    return [operators containsObject:ch];
}

- (BOOL)lastNumberHasDot:(NSString *)text {
    NSCharacterSet *operatorSet = [NSCharacterSet characterSetWithCharactersInString:@"+-*/"];
    NSRange range = [text rangeOfCharacterFromSet:operatorSet options:NSBackwardsSearch];
    NSString *lastNumber = nil;
    if (range.location == NSNotFound) {
        lastNumber = text;
    } else {
        lastNumber = [text substringFromIndex:range.location + 1];
    }
    return [lastNumber containsString:@"."];
}

- (void)handleButton:(NSString *)title {
    NSString *text = self.calcuView.textField.text;
    if (([text isEqualToString: @"Error"] && ![title isEqualToString: @"AC"]) || ([text isEqualToString: @"除以0"] && ![title isEqualToString: @"AC"])) {
        self.calcuView.textField.text = @"";
        text = @"";
    }
    if ([title isEqualToString: @"AC"]) {
        self.calcuView.textField.text = @"0";
        return;
    }
    if ([title isEqualToString:@"="]) {
        [self calculateExpression:text];
        return;
    }
    if ([title isEqualToString: @")"]) {
        NSUInteger leftCount = [[text componentsSeparatedByString: @"("]count] - 1;
        NSUInteger rightCount = [[text componentsSeparatedByString: @")"]count] - 1;
        if (rightCount >= leftCount) {
            return;
        }
    }
    if (text.length == 0 || [text isEqualToString:@"0"]) {
        if ([title isEqualToString:@"-"]) {
            self.calcuView.textField.text = @"-";
            return;
        }
        if ([title isEqualToString:@"."]) {
            self.calcuView.textField.text = @"0.";
            return;
        }
        if ([self isOperator:title]) {
            return;
        }
        self.calcuView.textField.text = title;
        return;
    }
    NSString *lastchar = [text substringFromIndex:text.length - 1];
    if ([self isOperator:lastchar] && [self isOperator:title]) {
        if ([title isEqualToString:@"."]) {
            if (![lastchar isEqualToString:@"."] && ![self lastNumberHasDot:text]) {
                self.calcuView.textField.text = [text stringByAppendingString:title];
            }
        }
        return;
    }
    if ([title isEqualToString:@"."]) {
        if ([self lastNumberHasDot:text]) {
            return;
        }
    }
    if ([text isEqualToString:@"0"] && [@[@"+",@"-",@"*",@"/",@"."] containsObject:title]) {
        return;
    }
    if ([text isEqualToString:@"0"] && ![title isEqualToString: @"."]) {
        self.calcuView.textField.text = title;
    } else {
        self.calcuView.textField.text = [text stringByAppendingString: title];
    }
}
- (void)calculateExpression:(NSString *)expr {
    @try {
        const char *cExpr = [expr UTF8String];
        double value = evalExpression(cExpr);
        self.calcuView.textField.text = [NSString stringWithFormat:@"%g", value];
    }
    @catch (NSException *exception) {
        if ([exception.reason isEqualToString: @"除以0"]) {
            self.calcuView.textField.text = @"除以0";
        } else {
            self.calcuView.textField.text = @"Error";
        }
    }
}
/*
#pragma mark - Navigation

// In a storyboard-based application, you will often want to do a little preparation before navigation
- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {
    // Get the new view controller using [segue destinationViewController].
    // Pass the selected object to the new view controller.
}
*/

@end
