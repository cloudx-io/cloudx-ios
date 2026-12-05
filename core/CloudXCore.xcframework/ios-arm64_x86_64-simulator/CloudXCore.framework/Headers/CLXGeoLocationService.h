#import <Foundation/Foundation.h>

@class CLXGeoInfo;

NS_ASSUME_NONNULL_BEGIN

@interface CLXGeoLocationService : NSObject

/**
 * Returns the shared singleton instance of GeoLocationService.
 * @return The shared GeoLocationService instance.
 */
+ (instancetype)shared;

/**
 * Initializes the geo location service with a specified UserDefaults instance.
 * @param userDefaults The UserDefaults instance to use for storing and retrieving geo data.
 * @return An initialized CLXGeoLocationService instance.
 */
- (instancetype)initWithUserDefaults:(NSUserDefaults *)userDefaults;

/**
 * Sets the geo information for this session.
 * Called by SDK initialization after geo data is fetched.
 * @param geoInfo The fetched geo information
 */
- (void)setGeoInfo:(nullable CLXGeoInfo *)geoInfo;

/**
 * Gets raw geo headers from CLXGeoInfo for privacy compliance
 * @return Dictionary of raw CloudFront headers if available, nil otherwise
 * @discussion Used for determining user geography for privacy regulations (US/CA checks)
 */
- (nullable NSDictionary<NSString *, NSString *> *)geoHeaders;

/**
 * Gets processed geo data mapped to OpenRTB fields for bid requests
 * @return Dictionary of processed geo fields (city, zip, region, metro) if available, nil otherwise
 * @discussion Used for populating device.geo in bid requests
 */
- (nullable NSDictionary<NSString *, NSString *> *)processedGeoData;

/**
 * Gets the ISO-3 country code from geo headers (e.g., "USA")
 * @return Country code or nil if not available
 */
- (nullable NSString *)deviceCountry;

@end

NS_ASSUME_NONNULL_END 