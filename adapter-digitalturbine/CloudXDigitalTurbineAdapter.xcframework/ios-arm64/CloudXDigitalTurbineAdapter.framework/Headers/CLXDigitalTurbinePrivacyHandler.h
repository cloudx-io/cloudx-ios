//
//  CLXDigitalTurbinePrivacyHandler.h
//  CloudXDigitalTurbineAdapter
//

#import <CloudXCore/CLXAdapterPrivacyHandler.h>

NS_ASSUME_NONNULL_BEGIN

/**
 * @class CLXDigitalTurbinePrivacyHandler
 * @brief Forwards CloudX-resolved privacy state (GDPR, CCPA, IAB TC string)
 *        to the Digital Turbine SDK.
 *
 * Discovered by `CLXAdapterPrivacyForwarder` via classname convention
 * (`CLX<Network>PrivacyHandler`) and invoked whenever IAB privacy keys in
 * NSUserDefaults change or the publisher calls `CloudXCoreAPI`'s manual
 * privacy setters.
 *
 * The partner SDK auto-reads IAB TCF v2 and GPP from `NSUserDefaults`,
 * but does NOT auto-read the legacy `IABUSPrivacy_String`. CCPA must
 * therefore always be pushed explicitly. The GDPR boolean is DT's own consent
 * as resolved by the server at init, else the publisher's manual value; with
 * neither, a value this handler wrote is cleared and the SDK's own TCF read
 * becomes authoritative.
 */
@interface CLXDigitalTurbinePrivacyHandler : CLXAdapterPrivacyHandler
@end

NS_ASSUME_NONNULL_END
