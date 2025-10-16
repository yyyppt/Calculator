//
//  Model.m
//  Calculator
//
//  Created by yyyyy on 2025/10/8.
//

#import "Model.h"
#import <Foundation/Foundation.h>
#import <string.h>
#import <stdlib.h>

@implementation Model

typedef struct Stack {
    char stack[100];
    int top;
} Stack;
int EmptyStack(Stack* stack) {
    return stack->top == -1;
}
int fullStack(Stack* stack) {
    return stack->top == 99;
}
void pushStack(Stack* stack, char a) {
    if (!fullStack(stack)) {
        stack->stack[++stack->top] = a;
    }
}
char getTopStack(Stack* stack) {
    return EmptyStack(stack) ? -1 : stack->stack[stack->top];
}
char popStack(Stack* stack) {
    if (EmptyStack(stack)) {
        return -1;
    } else {
        char val = stack->stack[stack->top];
        stack->top--;
        return val;
    }
}
int isDigit(char a) {
    return a >= '0' && a <= '9';
}

char** inToPostfix(Stack* stack, char* s, int* num1) {
    int length = (int)strlen(s);
    char** output = (char**)malloc(sizeof(char*) * 30);
    for (int i = 0; i < 30; i++) {
        output[i] = (char*)malloc(sizeof(char) * 10);
    }
    int num = 0, tail = 0;
    for (int i = 0; i < length; i++) {
        if (s[i] == '(') {
            pushStack(stack, s[i]);
        } else if (s[i] == ')') {
            if (tail > 0) {
                output[num][tail] = '\0';
                num++;
                tail = 0;
            }
            while (!EmptyStack(stack) && getTopStack(stack) != '(') {
                output[num][0] = popStack(stack);
                output[num][1] = '\0';
                num++;
            }
            popStack(stack);
        } else if (isDigit(s[i]) || s[i] == '.') {
            output[num][tail++] = s[i];
        } else if (s[i] == '+' || s[i] == '-') {
            if (s[i] == '-' && (i == 0 || (!isDigit(s[i - 1]) && s[i - 1] != ')'))) {
                if (i + 1 < length && s[i + 1] == '(') {
                    strcpy(output[num++], "0");
                    pushStack(stack, '-');
                } else {
                    output[num][tail++] = s[i];
                    while (i + 1 < length && (isDigit(s[i + 1]) || s[i + 1] == '.')) {
                        output[num][tail++] = s[++i];
                    }
                    output[num][tail] = '\0';
                    num++;
                    tail = 0;
                }
            } else {
                if (tail > 0) {
                    output[num][tail] = '\0';
                    num++;
                    tail = 0;
                }
                while (!EmptyStack(stack) &&
                       (getTopStack(stack) == '*' || getTopStack(stack) == '/' ||
                        getTopStack(stack) == '+' || getTopStack(stack) == '-')) {
                    output[num][0] = popStack(stack);
                    output[num][1] = '\0';
                    num++;
                }
                pushStack(stack, s[i]);
            }
        } else if (s[i] == '*' || s[i] == '/') {
            if (tail > 0) {
                output[num][tail] = '\0';
                num++;
                tail = 0;
            }
            while (!EmptyStack(stack) && (getTopStack(stack) == '*' || getTopStack(stack) == '/')) {
                output[num][0] = popStack(stack);
                output[num][1] = '\0';
                num++;
            }
            pushStack(stack, s[i]);
        }
    }
    if (tail > 0) {
        output[num][tail] = '\0';
        num++;
    }
    while (!EmptyStack(stack)) {
        output[num][0] = popStack(stack);
        output[num][1] = '\0';
        num++;
    }
    *num1 = num;
    return output;
}
int isNumber(char* token) {
    return strlen(token) > 1 || (token[0] >= '0' && token[0] <= '9');
}
double changeToMath(char* token) {
    double x = 0, decdouble = 1.0;
    int index = -1, flag = 1;
    if (token[0] == '-') {
        flag = -1;
    }
    for (int i = 0; i < strlen(token); i++) {
        if (token[i] == '-') {
            continue;
        }
        if (token[i] == '.') {
            index = i;
        } else {
            if (index == -1) {
                x = x * 10 + (token[i] - '0');
            } else {
                decdouble *= 0.1;
                x += (token[i] - '0') * decdouble;
            }
        }
    }
    return x * flag;
}
double evalRPN (char** tokens, int tokenSize) {
    double stack[100];
    int top = 0;
    for (int i = 0; i < tokenSize; i++) {
        if (tokens[i] == NULL) {
            continue;
        }
        if (strlen(tokens[i]) == 0) {
            continue;
        }
        if (isNumber(tokens[i])) {
            stack[top++] = changeToMath(tokens[i]);
        } else {
            if (top < 2) {
                @throw [NSException exceptionWithName: @"Error" reason: nil userInfo:nil];
            }
            double b = stack[--top];
            double a = stack[--top];
            switch (tokens[i][0]) {
                case '+':
                    stack[top++] = a + b;
                    break;
                case '-':
                    stack[top++] = a - b;
                    break;
                case '*':
                    stack[top++] = a * b;
                    break;
                case '/':
                    if (b == 0) {
                        @throw [NSException exceptionWithName:@"Error" reason: @"除以0" userInfo:nil];
                    }
                    stack[top++] = a / b;
                    break;
                default:
                    break;
            }
        }
    }
    return stack[top - 1];
}

double evalExpression(const char *expr) {
    if (expr == NULL || strlen(expr) == 0) {
        @throw [NSException exceptionWithName: @"Error" reason: nil userInfo: nil];
    }
    int count = 0;
    for (int i = 0; expr[i] != '\0'; i++) {
        if (expr[i] == '(') {
            count++;
        } else if (expr[i] == ')') {
            count--;
        }
        if (count < 0) {
            @throw [NSException exceptionWithName: @"Error" reason: nil userInfo:nil];
        }
    }
    if (count != 0) {
        @throw [NSException exceptionWithName: @"Error" reason: nil userInfo: nil];
    }
    for (int i = 0; expr[i + 1] != '\0'; i++) {
        if (expr[i] == '(' && expr[i + 1] == ')') {
            @throw [NSException exceptionWithName:@"Error" reason: nil userInfo:nil];
        }
    }
    for (int i = 0; expr[i] != '\0'; i++) {
        if ((expr[i] >= '0' && expr[i] <= '9') && expr[i + 1] == '(') {
            @throw [NSException exceptionWithName:@"Error" reason: nil userInfo:nil];
        }
    }
    for (int i = 0; expr[i + 1] != '\0'; i++) {
        if (expr[i] == '(') {
            char next = expr[i + 1];
            if (next == '*' || next == '/' || next == '+') {
                @throw [NSException exceptionWithName:@"Error" reason: nil userInfo:nil];
            }
        }
    }
    
    Stack stack;
    stack.top = -1;
    int num1;
    char** tokens = inToPostfix(&stack, (char *)expr, &num1);
    double result = evalRPN(tokens, num1);
    if (num1 == 0) {
        @throw [NSException exceptionWithName: @"Error" reason: nil userInfo:nil];
    }
    if (isnan(result)) {
        @throw [NSException exceptionWithName: @"Error" reason: nil userInfo:nil];
    }
    int opCount = 0;
    for (int i = 0; i < num1; i++) {
        if (isNumber(tokens[i])) {
            opCount++;
        } else {
            if (opCount < 2) {
                @throw [NSException exceptionWithName:@"Error" reason:nil userInfo:nil];
            }
            opCount--;
        }
    }
    if (opCount != 1) {
        @throw [NSException exceptionWithName:@"Error" reason:@"Error" userInfo:nil];
    }
    return result;
}
@end
