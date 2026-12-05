/*
 * Copyright (c) 2026 CloudX. All rights reserved.
 */

#import <Foundation/Foundation.h>
#import <CloudXCore/CLXExport.h>

NS_ASSUME_NONNULL_BEGIN
@class CLXError;

/// Final outcome for a configured entry. A loaded entry may still lose selection or expire.
typedef NS_ENUM(NSInteger, CLXAdLoadState) {
    CLXAdLoadStateNotAttempted = 0,
    CLXAdLoadStateLoaded = 1,
    CLXAdLoadStateFailedToLoad = 2,
};

CLX_PUBLIC
@interface CLXMediatorResponseInfo : NSObject
/// Canonical mediator identifier, as reported on the delivered ad.
@property (nonatomic, copy, readonly) NSString *mediatorName;
/// Ad unit ID within the mediator.
@property (nonatomic, copy, readonly, nullable) NSString *mediatorAdUnitId;
/// Zero-based parallel group. Nil identifies the separate post-bid entry.
@property (nonatomic, readonly, nullable) NSNumber *groupIndex;
/// Outcome for this entry.
@property (nonatomic, readonly) CLXAdLoadState loadState;
/// Milliseconds spent on this attempt. Nil for a skipped entry.
@property (nonatomic, readonly, nullable) NSNumber *latencyMillis;
/// The attempt failure, including a timeout when one occurred.
@property (nonatomic, readonly, nullable) CLXError *error;
/// Network that supplied the fill within this mediator.
@property (nonatomic, copy, readonly, nullable) NSString *networkName;
/// USD per impression at load time. Nil when unavailable.
@property (nonatomic, readonly, nullable) NSNumber *revenue;
/// Precision of `revenue`, using the values documented on `CLXAd.revenuePrecision`. Nil when unavailable.
@property (nonatomic, copy, readonly, nullable) NSString *revenuePrecision;
/// Additional metadata. Currently empty.
@property (nonatomic, copy, readonly) NSDictionary<NSString *, id> *extras;
- (instancetype)init NS_UNAVAILABLE;
+ (instancetype)new NS_UNAVAILABLE;
@end

CLX_PUBLIC
@interface CLXLoadInfo : NSObject
/// All configured entries in plan order, including skipped entries and post-bid.
@property (nonatomic, copy, readonly) NSArray<CLXMediatorResponseInfo *> *mediatorResponses;
/// The entry that supplied the delivered ad, or nil when delivery failed.
@property (nonatomic, readonly, nullable) CLXMediatorResponseInfo *selectedResponse;
- (instancetype)init NS_UNAVAILABLE;
+ (instancetype)new NS_UNAVAILABLE;
@end
NS_ASSUME_NONNULL_END
