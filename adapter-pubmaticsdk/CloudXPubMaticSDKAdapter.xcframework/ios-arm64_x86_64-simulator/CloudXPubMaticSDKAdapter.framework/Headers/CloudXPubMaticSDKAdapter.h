#import <Foundation/Foundation.h>
#import "CloudXPubMaticSDKAdapterVersion.h"

NS_ASSUME_NONNULL_BEGIN
/** @brief Retains adapter discovery classes when linking a static framework. */
FOUNDATION_EXPORT void CloudXPubMaticSDKAdapterRegister(void);
/** @brief Runtime registration anchor for the SDK adapter. */
@interface CloudXPubMaticSDKAdapter : NSObject
@end
NS_ASSUME_NONNULL_END
