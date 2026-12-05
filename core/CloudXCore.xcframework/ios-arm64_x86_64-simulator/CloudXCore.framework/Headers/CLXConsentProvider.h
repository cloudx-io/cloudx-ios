/*
 * Copyright (c) 2024 CloudX. All rights reserved.
 */

/**
 * @file CLXConsentProvider.h
 * @brief GPP (Global Privacy Platform) provider service
 * @details Handles reading, parsing, and decoding GPP consent strings according to IAB specifications
 */

#import <Foundation/Foundation.h>
#import <CloudXCore/CLXPrivacyConsent.h>

@class CLXErrorReporter;

NS_ASSUME_NONNULL_BEGIN

/**
 * @brief IAB GPP UserDefaults keys
 * @discussion Standard IAB keys for GPP framework integration
 */
extern NSString * const kIABGPP_GppString;
extern NSString * const kIABGPP_GppSID;

/**
 * @brief Posted on the default notification center when the publisher (or an
 *        IAB CMP) updates GPP consent through this provider's setters
 *        (-setGppString: / -setGppSid:). This provider exposes no TCF setter, so
 *        TCF- or defaults-driven consent changes do NOT post this notification.
 *        Observers that must drop consent-stale state — e.g. the per-ad-unit
 *        fill inventory (CXD-3096), which must not hand off a fill whose
 *        targeting was computed under the prior consent regime — flush on
 *        this notification. Posted on the main queue.
 */
FOUNDATION_EXPORT NSString * const CLXPrivacyConsentDidChangeNotification;

/**
 * @class CLXConsentProvider
 * @brief Service for GPP consent string parsing and management
 * @discussion Provides GPP framework integration with support for US-CA and US-National sections
 */
@interface CLXConsentProvider : NSObject

/**
 * @brief Shared instance of the GPP provider
 * @return The singleton instance
 */
+ (instancetype)sharedInstance;

/**
 * @brief Initializes GPP provider with dependency injection
 * @param errorReporter Optional error reporter for exception tracking
 * @param userDefaults The UserDefaults instance to use for reading and storing consent data
 * @return An initialized CLXConsentProvider instance
 */
- (instancetype)initWithErrorReporter:(nullable CLXErrorReporter *)errorReporter
                         userDefaults:(NSUserDefaults *)userDefaults;

/**
 * @brief Gets the GPP consent string from UserDefaults
 * @return The GPP string if available, nil otherwise
 * @discussion Reads from standard IAB key IABGPP_HDR_GppString
 */
- (nullable NSString *)gppString;

/**
 * @brief Gets the GPP section IDs from UserDefaults
 * @return Array of section IDs if available, nil otherwise
 * @discussion Parses IABGPP_GppSID with support for flexible delimiters (_ and ,)
 */
- (nullable NSArray<NSNumber *> *)gppSid;

/**
 * @brief Sets the GPP consent string for privacy compliance
 * @param gppString The GPP string to store
 * @discussion Stores to standard IAB UserDefaults key
 */
- (void)setGppString:(nullable NSString *)gppString;

/**
 * @brief Sets the GPP section IDs for privacy compliance
 * @param gppSid Array of section IDs to store
 * @discussion Stores to standard IAB UserDefaults key with underscore delimiter
 */
- (void)setGppSid:(nullable NSArray<NSNumber *> *)gppSid;

#pragma mark - TCF (GDPR) Methods

/**
 * @brief Gets the TCF consent string from UserDefaults
 * @return The TCF string if available, nil otherwise
 * @discussion Reads from standard IAB key IABTCF_TCString
 */
- (nullable NSString *)tcString;

/**
 * @brief Gets the GDPR applies flag from UserDefaults
 * @return @YES if GDPR applies, @NO if not, nil if unknown
 * @discussion Reads from standard IAB key IABTCF_gdprApplies (integer: 0 or 1)
 */
- (nullable NSNumber *)gdprApplies;

@end

NS_ASSUME_NONNULL_END
