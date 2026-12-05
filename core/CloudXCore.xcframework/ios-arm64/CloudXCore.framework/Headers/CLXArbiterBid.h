#import <Foundation/Foundation.h>
#import <CloudXCore/CLXExport.h>
#import <CloudXCore/CLXArbiterPlatform.h>
#import <CloudXCore/CLXArbiterPrecision.h>

NS_ASSUME_NONNULL_BEGIN

@class CLXAd;

/**
 * Bid candidate submitted for arbiter.
 *
 * Supported V0 bid inputs expose revenue data for SDK-side fallback selection.
 * The fallback path normalizes supported bid types to per-impression USD before comparing:
 * CloudX and LevelPlay revenue are already per-impression USD; PubMatic price is USD eCPM / CPM;
 * AdMob and Google Ad Manager use the publisher-supplied manual price, else the last realized
 * eCPM for that ad unit.
 * The request payload still preserves each platform's native field names so the backend can apply
 * platform-specific interpretation.
 */
CLX_PUBLIC
@interface CLXArbiterBid : NSObject

/**
 * Locally unique bid identifier.
 */
@property (nonatomic, copy, readonly) NSString *bidId;

/**
 * Platform that produced this bid.
 */
@property (nonatomic, strong, readonly) CLXArbiterPlatform *platform;

/**
 * Concrete platform name for this bid.
 *
 * Built-in bid types mirror platform.name. Custom bids use CLXArbiterPlatform.custom
 * for routing and carry the originating mediation platform here.
 */
@property (nonatomic, copy, readonly) NSString *platformName;

/**
 * @brief Multiplier used to compare this bid with other candidates in arbitration and local fallback.
 * The original price and reported revenue are preserved. Values range from 0.01 to 5.00 in
 * increments of 0.01. The default is 1.00. Invalid values also use 1.00.
 */
@property (nonatomic, readonly) double pricingCoefficient;

/**
 * Optional platform-specific metadata.
 */
@property (nonatomic, copy, readonly) NSDictionary<NSString *, NSString *> *extras;

/**
 * Creates a CloudX bid candidate from a loaded CloudX ad.
 *
 * Uses CLXAd.revenue as the CloudX per-impression USD comparison value.
 * The SDK does not validate bid authenticity client-side. Production arbiter execution
 * validates CloudX bid data server-side.
 */
+ (instancetype)cloudXBidWithAd:(CLXAd *)ad NS_SWIFT_NAME(cloudX(ad:));

/**
 * @brief Creates a CloudX bid with an explicit comparison multiplier.
 * @param ad Loaded CloudX ad.
 * @param pricingCoefficient Comparison multiplier in hundredths from 0.01 to 5.00. Invalid values use 1.00.
 * @return The bid candidate for arbitration.
 */
+ (instancetype)cloudXBidWithAd:(CLXAd *)ad pricingCoefficient:(double)pricingCoefficient
    NS_SWIFT_NAME(cloudX(ad:pricingCoefficient:));

/**
 * Creates a LevelPlay bid candidate.
 *
 * @param networkName LevelPlay's winning ad network name.
 * @param revenue LevelPlay-reported per-impression USD revenue.
 * @param precision LevelPlay precision value.
 * @param extras Optional platform metadata. Null/blank keys and non-string values are
 * dropped before storage.
 */
+ (instancetype)levelPlayBidWithNetworkName:(NSString *)networkName
                                    revenue:(double)revenue
                                  precision:(NSString *)precision
                                     extras:(nullable NSDictionary<NSString *, NSString *> *)extras
    NS_SWIFT_NAME(levelPlay(networkName:revenue:precision:extras:));

/**
 * @brief Creates a LevelPlay bid with an explicit comparison multiplier.
 * @param networkName Winning ad network name.
 * @param revenue LevelPlay revenue in USD per impression.
 * @param precision Revenue precision reported by the platform.
 * @param pricingCoefficient Comparison multiplier in hundredths from 0.01 to 5.00. Invalid values use 1.00.
 * @param extras Optional platform metadata.
 * @return The bid candidate for arbitration.
 */
+ (instancetype)levelPlayBidWithNetworkName:(NSString *)networkName
                                    revenue:(double)revenue
                                  precision:(NSString *)precision
                         pricingCoefficient:(double)pricingCoefficient
                                     extras:(nullable NSDictionary<NSString *, NSString *> *)extras
    NS_SWIFT_NAME(levelPlay(networkName:revenue:precision:pricingCoefficient:extras:));

/**
 * Creates a LevelPlay bid candidate with no extras.
 */
+ (instancetype)levelPlayBidWithNetworkName:(NSString *)networkName
                                    revenue:(double)revenue
                                  precision:(NSString *)precision
    NS_SWIFT_NAME(levelPlay(networkName:revenue:precision:));

/**
 * Creates a PubMatic bid candidate.
 *
 * @param price PubMatic OpenWrap USD eCPM / CPM value from POBBid.price.
 * SDK fallback divides this value by 1,000 for per-impression comparison.
 * @param partnerName Partner name reported by the source SDK, when available.
 * @param extras Optional platform metadata. Null/blank keys and non-string values are
 * dropped before storage.
 */
+ (instancetype)pubMaticBidWithPrice:(double)price
                         partnerName:(nullable NSString *)partnerName
                              extras:(nullable NSDictionary<NSString *, NSString *> *)extras
    NS_SWIFT_NAME(pubMatic(price:partnerName:extras:));

/**
 * @brief Creates a PubMatic bid with an explicit comparison multiplier.
 * @param price PubMatic price in USD per thousand impressions.
 * @param partnerName Partner reported by PubMatic, if available.
 * @param pricingCoefficient Comparison multiplier in hundredths from 0.01 to 5.00. Invalid values use 1.00.
 * @param extras Optional platform metadata.
 * @return The bid candidate for arbitration.
 */
+ (instancetype)pubMaticBidWithPrice:(double)price
                         partnerName:(nullable NSString *)partnerName
                  pricingCoefficient:(double)pricingCoefficient
                              extras:(nullable NSDictionary<NSString *, NSString *> *)extras
    NS_SWIFT_NAME(pubMatic(price:partnerName:pricingCoefficient:extras:));

/**
 * Creates a PubMatic bid candidate with no partner name or extras.
 */
+ (instancetype)pubMaticBidWithPrice:(double)price
    NS_SWIFT_NAME(pubMatic(price:));

/**
 * Creates an AdMob bid candidate.
 *
 * No price is required: CloudX prices the bid from revenue previously reported for this
 * ad unit through reportRevenueData.
 *
 * @param adUnitId AdMob ad unit id the bid would fill.
 * @param networkName Winning ad network within AdMob, when available. Defaults to "admob".
 * @param manualRevenuePerImpressionUSD Publisher-supplied per-impression USD revenue. This is
 * not a CPM. Used only when greater than 0 and at most $1 per impression; otherwise the bid
 * uses its realized or estimated price.
 * @param extras Optional platform metadata. Null/blank keys and non-string values are
 * dropped before storage.
 */
+ (instancetype)adMobBidWithAdUnitId:(NSString *)adUnitId
                         networkName:(nullable NSString *)networkName
       manualRevenuePerImpressionUSD:(nullable NSNumber *)manualRevenuePerImpressionUSD
                              extras:(nullable NSDictionary<NSString *, NSString *> *)extras
    NS_SWIFT_NAME(adMob(adUnitId:networkName:manualRevenuePerImpressionUSD:extras:));

/**
 * @brief Creates an AdMob bid with an explicit comparison multiplier.
 * @param adUnitId Ad unit ID that the bid would fill.
 * @param networkName Winning ad network name.
 * @param manualRevenuePerImpressionUSD Optional publisher price in USD per impression.
 * @param pricingCoefficient Comparison multiplier in hundredths from 0.01 to 5.00. Invalid values use 1.00.
 * @param extras Optional platform metadata.
 * @return The bid candidate for arbitration.
 */
+ (instancetype)adMobBidWithAdUnitId:(NSString *)adUnitId
                         networkName:(nullable NSString *)networkName
       manualRevenuePerImpressionUSD:(nullable NSNumber *)manualRevenuePerImpressionUSD
                  pricingCoefficient:(double)pricingCoefficient
                              extras:(nullable NSDictionary<NSString *, NSString *> *)extras
    NS_SWIFT_NAME(adMob(adUnitId:networkName:manualRevenuePerImpressionUSD:pricingCoefficient:extras:));

/**
 * Creates an AdMob bid candidate priced from previously reported revenue for this ad unit.
 */
+ (instancetype)adMobBidWithAdUnitId:(NSString *)adUnitId
    NS_SWIFT_NAME(adMob(adUnitId:));

/**
 * @brief Creates a Google Ad Manager bid candidate.
 *
 * No price is required: CloudX prices the bid from revenue previously reported for this
 * ad unit through reportRevenueData.
 *
 * @param adUnitId Google Ad Manager ad unit id the bid would fill.
 * @param networkName Winning ad network within Google Ad Manager, when available. Defaults to "gam".
 * @param manualRevenuePerImpressionUSD Publisher-supplied per-impression USD revenue. This is
 * not a CPM. Used only when greater than 0 and at most $1 per impression; otherwise the bid
 * uses its realized or estimated price.
 * @param extras Optional platform metadata. Null/blank keys and non-string values are
 * dropped before storage.
 * @return A Google Ad Manager bid candidate.
 */
+ (instancetype)gamBidWithAdUnitId:(NSString *)adUnitId
                       networkName:(nullable NSString *)networkName
     manualRevenuePerImpressionUSD:(nullable NSNumber *)manualRevenuePerImpressionUSD
                            extras:(nullable NSDictionary<NSString *, NSString *> *)extras
    NS_SWIFT_NAME(gam(adUnitId:networkName:manualRevenuePerImpressionUSD:extras:));

/**
 * @brief Creates a Google Ad Manager bid with an explicit comparison multiplier.
 * @param adUnitId Ad unit ID that the bid would fill.
 * @param networkName Winning ad network name.
 * @param manualRevenuePerImpressionUSD Optional publisher price in USD per impression.
 * @param pricingCoefficient Comparison multiplier in hundredths from 0.01 to 5.00. Invalid values use 1.00.
 * @param extras Optional platform metadata.
 * @return The bid candidate for arbitration.
 */
+ (instancetype)gamBidWithAdUnitId:(NSString *)adUnitId
                       networkName:(nullable NSString *)networkName
     manualRevenuePerImpressionUSD:(nullable NSNumber *)manualRevenuePerImpressionUSD
                pricingCoefficient:(double)pricingCoefficient
                            extras:(nullable NSDictionary<NSString *, NSString *> *)extras
    NS_SWIFT_NAME(gam(adUnitId:networkName:manualRevenuePerImpressionUSD:pricingCoefficient:extras:));

/**
 * @brief Creates a Google Ad Manager bid candidate priced from previously reported revenue
 * for this ad unit.
 * @param adUnitId Google Ad Manager ad unit id the bid would fill.
 * @return A Google Ad Manager bid candidate with no manual price, default network name and no extras.
 */
+ (instancetype)gamBidWithAdUnitId:(NSString *)adUnitId
    NS_SWIFT_NAME(gam(adUnitId:));

/**
 * Creates a bid candidate from any mediation platform not covered by a dedicated factory.
 *
 * The bid's platform is CLXArbiterPlatform.custom. The originating mediator is
 * carried separately in platformName.
 *
 * @param platformName Originating mediator, e.g. "CUSTOM_MEDIATOR".
 * @param networkName Winning demand source within the platform. Pass "" if absent.
 * @param revenuePerImpressionUSD Platform-reported revenue for this single impression,
 * in USD. This is not a CPM.
 * @param precision Revenue precision reported by the platform.
 * @param extras Optional platform metadata. Null/blank keys and non-string values are
 * dropped before storage.
 */
+ (instancetype)customBidWithPlatformName:(NSString *)platformName
                              networkName:(NSString *)networkName
                  revenuePerImpressionUSD:(double)revenuePerImpressionUSD
                                precision:(CLXArbiterPrecision *)precision
                                    extras:(nullable NSDictionary<NSString *, NSString *> *)extras
    NS_SWIFT_NAME(custom(platformName:networkName:revenuePerImpressionUSD:precision:extras:));

/**
 * @brief Creates a custom bid with an explicit comparison multiplier.
 * @param platformName Name of the mediation platform.
 * @param networkName Winning ad network name.
 * @param revenuePerImpressionUSD Platform revenue in USD per impression.
 * @param precision Revenue precision reported by the platform.
 * @param pricingCoefficient Comparison multiplier in hundredths from 0.01 to 5.00. Invalid values use 1.00.
 * @param extras Optional platform metadata.
 * @return The bid candidate for arbitration.
 */
+ (instancetype)customBidWithPlatformName:(NSString *)platformName
                              networkName:(NSString *)networkName
                  revenuePerImpressionUSD:(double)revenuePerImpressionUSD
                                precision:(CLXArbiterPrecision *)precision
                        pricingCoefficient:(double)pricingCoefficient
                                    extras:(nullable NSDictionary<NSString *, NSString *> *)extras
    NS_SWIFT_NAME(custom(platformName:networkName:revenuePerImpressionUSD:precision:pricingCoefficient:extras:));

/**
 * Creates a custom bid candidate with no extras.
 */
+ (instancetype)customBidWithPlatformName:(NSString *)platformName
                              networkName:(NSString *)networkName
                  revenuePerImpressionUSD:(double)revenuePerImpressionUSD
                                precision:(CLXArbiterPrecision *)precision
    NS_SWIFT_NAME(custom(platformName:networkName:revenuePerImpressionUSD:precision:));

- (instancetype)init NS_UNAVAILABLE;
+ (instancetype)new NS_UNAVAILABLE;

@end

NS_ASSUME_NONNULL_END
