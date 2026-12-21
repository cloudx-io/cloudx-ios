//
//  CLXUnityAdsPrivacyHandler.h
//  CloudXUnityAdsAdapter
//
//  Created by CloudX Team.
//

#import <CloudXCore/CLXAdapterPrivacyHandler.h>
#import <CloudXCore/CLXAdapterPrivacyParams.h>

NS_ASSUME_NONNULL_BEGIN

/**
 * @class CLXUnityAdsPrivacyHandler
 * @brief Forwards resolved privacy signals to the Unity Ads SDK via UADSMetaData.
 * @discussion GDPR: forwards Unity's own consent as resolved by the server at init,
 *             else the publisher's manual consent, to gdpr.consent; with neither,
 *             nothing is written. The resolved hasUserConsent is CloudX's
 *             own TCF vendor consent and is not Unity's. CCPA: forwards the resolved
 *             doNotSell to privacy.consent.
 */
@interface CLXUnityAdsPrivacyHandler : CLXAdapterPrivacyHandler
@end

NS_ASSUME_NONNULL_END
