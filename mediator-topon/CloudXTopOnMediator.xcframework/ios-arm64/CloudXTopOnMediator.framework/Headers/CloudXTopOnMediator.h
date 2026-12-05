#import <Foundation/Foundation.h>
#import "CLXTopOnMediatorVersion.h"

NS_ASSUME_NONNULL_BEGIN

/** @brief Retains the mediator classes for runtime discovery when statically linked. */
__attribute__((visibility("default"))) void CloudXTopOnMediatorRegister(void);

/** @brief Registers the TopOn mediation module when it is loaded. */
@interface CloudXTopOnMediator : NSObject
@end

NS_ASSUME_NONNULL_END
