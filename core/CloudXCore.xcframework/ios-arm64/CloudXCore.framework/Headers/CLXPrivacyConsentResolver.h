/*
 * Copyright (c) 2024 CloudX. All rights reserved.
 */

/**
 * @file CLXPrivacyConsentResolver.h
 * @brief Shared IAB consent resolution used by both CLXPrivacyService and CLXAdapterPrivacyForwarder.
 * @details Returns nil when no relevant IAB data is available, allowing callers to fall back
 *          to manual flags or defaults as appropriate.
 */

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

/**
 * @class CLXPrivacyConsentResolver
 * @brief Stateless utility that resolves privacy consent from IAB signals only
 */
@interface CLXPrivacyConsentResolver : NSObject

/**
 * @brief Resolves do-not-sell from the legacy US Privacy string (IABUSPrivacy_String).
 * @param userDefaults The user defaults to read IABUSPrivacy_String from
 * @return @YES if opted out, @NO if not, nil if no legacy string available
 * @discussion Format: "1[Notice][OptOutSale][LSPA]" — character at index 2 is sale opt-out.
 */
+ (nullable NSNumber *)resolveIabUsPrivacyDoNotSell:(NSUserDefaults *)userDefaults;

@end

NS_ASSUME_NONNULL_END
