# CloudX iOS SDK Changelog

All notable changes to the CloudX iOS SDK will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## Digital Turbine adapter 8.5.3.0 - 2026-12-22

Install: Swift Package Manager, `https://github.com/cloudx-io/cloudx-ios-swift-package-adapter-digitalturbine` at `8050300.0.0`. CocoaPods stays on 8.5.1.1, because CocoaPods trunk no longer accepts new versions.

### Changed

- **Digital Turbine SDK 8.5.3** — Updates to Digital Turbine SDK 8.5.3. The SDK pin is exact, so an app that pins Digital Turbine SDK 8.5.1 through another integration cannot install this version alongside it. `CloudXCore >= 3.5.0` is unchanged.

---

## Mintegral adapter 8.2.0.0 - 2026-12-21

Install: Swift Package Manager, `https://github.com/cloudx-io/cloudx-ios-swift-package-adapter-mintegral` at `8020000.0.0`. CocoaPods stays on 8.1.7.1, because CocoaPods trunk no longer accepts new versions.

### Changed

- **Mintegral SDK 8.2.0** — Updates to Mintegral SDK 8.2.0, which no longer crashes when started from two places at once. The SDK pin is exact. `CloudXCore >= 3.5.0` is unchanged.

## Vungle adapter 7.8.1.0 - 2026-12-21

Install: Swift Package Manager, `https://github.com/cloudx-io/cloudx-ios-swift-package-adapter-vungle` at `7080100.0.0`. CocoaPods stays on 7.7.8.0, because CocoaPods trunk no longer accepts new versions.

### Changed

- **Vungle SDK 7.8.1** — Updates to Vungle SDK 7.8.1. The SDK pin is exact, so an app that pins Vungle SDK 7.7.8 through another integration cannot install this version alongside it. `CloudXCore >= 3.5.0` is unchanged.

## Pangle adapter 8.5.0.5.0 - 2026-12-21

Install: Swift Package Manager, `https://github.com/cloudx-io/cloudx-ios-swift-package-adapter-pangle` at `8050005.0.0`. CocoaPods stays on 8.3.0.9.0, because CocoaPods trunk no longer accepts new versions.

### Changed

- **Pangle SDK 8.5.0.5** — Updates to Pangle SDK 8.5.0.5. The SDK pin is exact, so an app that pins Pangle SDK 8.3.0.9 through another integration cannot install this version alongside it. `CloudXCore >= 3.5.0` is unchanged.

## Unity Ads adapter 4.22.0.0 - 2026-12-21

Install: Swift Package Manager, `https://github.com/cloudx-io/cloudx-ios-swift-package-adapter-unityads` at `4220000.0.0`. CocoaPods stays on 4.21.0.0, because CocoaPods trunk no longer accepts new versions.

### Changed

- **Unity Ads SDK 4.22.0** — Updates to Unity Ads SDK 4.22.0. The SDK pin is exact, so an app that pins Unity Ads SDK 4.21.0 through another integration cannot install this version alongside it. `CloudXCore >= 3.5.0` is unchanged.

### Fixed

- **GDPR consent for Unity Ads** — Unity Ads now gets the consent from your consent management platform, or the one you set with `setHasUserConsent:`. Before, EU users could reach Unity Ads as "no consent" when your CMP did not list CloudX.

---

## InMobi adapter 11.6.0.0 - 2026-12-16

Install: Swift Package Manager, `https://github.com/cloudx-io/cloudx-ios-swift-package-adapter-inmobi` at `11060000.0.0`. CocoaPods stays on 11.5.0.0, because CocoaPods trunk no longer accepts new versions.

### Changed

- **InMobi SDK 11.6.0** — Updates to InMobi SDK 11.6.0. The SDK pin is exact, so an app that pins another InMobi SDK version through another integration cannot install this version alongside it. `CloudXCore >= 3.5.0` is unchanged.

---

## PubMatic SDK adapter 5.5.0.0 - 2026-12-10

Install: Swift Package Manager, `https://github.com/cloudx-io/cloudx-ios-swift-package-adapter-pubmaticsdk` at `5050000.0.0`. This module has no CocoaPods release, because CocoaPods trunk no longer accepts new versions.

### Added

- **PubMatic OpenWrap SDK adapter** — The first `CloudXPubMaticSDKAdapter` release, with PubMatic OpenWrap SDK 5.5.0 for banner, MREC, interstitial and rewarded ads. Requires `CloudXCore >= 3.14.0`.

---

## LevelPlay mediator 9.7.0.0.0 - 2026-12-07

Install: Swift Package Manager, `https://github.com/cloudx-io/cloudx-ios-swift-package-mediator-levelplay` at `9070000.0.0`. This module has no CocoaPods release, because CocoaPods trunk no longer accepts new versions.

Compatibility-line release for apps pinned to LevelPlay SDK 9.7.0. New integrations should use the 9.8.0.x line.

### Added

- **Compatibility-line release for LevelPlay SDK 9.7.0** — The 9.8.0.0.0 mediator rebuilt against LevelPlay SDK 9.7.0, with the same ad format support and no source change. Requires `CloudXCore >= 3.14.0` and Xcode 26 or later.

---

## LevelPlay mediator 9.6.1.0.0 - 2026-12-07

Install: Swift Package Manager, `https://github.com/cloudx-io/cloudx-ios-swift-package-mediator-levelplay` at `9060100.0.0`. This module has no CocoaPods release, because CocoaPods trunk no longer accepts new versions.

Compatibility-line release for apps pinned to LevelPlay SDK 9.6.1. New integrations should use the 9.8.0.x line.

### Added

- **Compatibility-line release for LevelPlay SDK 9.6.1** — The 9.8.0.0.0 mediator rebuilt against LevelPlay SDK 9.6.1, with the same ad format support and no source change. Requires `CloudXCore >= 3.14.0` and Xcode 26 or later.

---

## AdMob mediator 13.13.0.0 - 2026-12-07

Install: Swift Package Manager, `https://github.com/cloudx-io/cloudx-ios-swift-package-mediator-admob` at `13130000.0.0`. This module has no CocoaPods release, because CocoaPods trunk no longer accepts new versions.

### Added

- **AdMob in the Orchestrator** — The first iOS AdMob mediator release, with Google Mobile Ads SDK 13.13.0. Requires `CloudXCore >= 3.14.0`.

---

## LevelPlay mediator 9.8.0.0.0 - 2026-12-04

Install: Swift Package Manager, `https://github.com/cloudx-io/cloudx-ios-swift-package-mediator-levelplay` at `9080000.0.0`. This module has no CocoaPods release, because CocoaPods trunk no longer accepts new versions.

### Added

- **LevelPlay in the Orchestrator** — The first iOS LevelPlay mediator release, with LevelPlay SDK 9.8.0.0. Requires `CloudXCore >= 3.14.0` and Xcode 26 or later.

---

## TopOn mediator 6.5.94.0 - 2026-12-04

Install: Swift Package Manager, `https://github.com/cloudx-io/cloudx-ios-swift-package-mediator-topon` at `6059400.0.0`. This module has no CocoaPods release, because CocoaPods trunk no longer accepts new versions.

### Added

- **TopOn in the Orchestrator** — The first iOS TopOn mediator release, with TopOn SDK 6.5.94. Requires `CloudXCore >= 3.14.0`.

---

## [3.14.0] - 2026-12-04

3.14.0 is the stable release of the shared SDK core introduced in 3.14.0-beta.1. It includes every change in that beta, plus the changes below.

Install: Swift Package Manager, `https://github.com/cloudx-io/cloudx-ios-swift-package-core` at `3.14.0`. CocoaPods stays on 3.13.0, because CocoaPods trunk no longer accepts new versions.

### Breaking Changes

- **Privacy helper methods removed** — The consent-decoding and geo helper methods on `CLXPrivacyService`, `CLXConsentProvider`, `CLXPrivacyConsentResolver` and `CLXGeoLocationService` are removed. The SDK still reads IAB TCF, GPP and US Privacy values for you.

### Added

- **Orchestrator load details** — `loadInfo` on `CLXAd` and `CLXError` lists each mediator's response for an Orchestrator load in plan order, and marks the one that delivered the ad.
- **AdMob in the Orchestrator** — An Orchestrator load plan can include the AdMob mediator. Set an estimated USD CPM for arbitration with the `googleEstimatedEcpm` load extra.
- **Pricing coefficients** — Orchestrator plans and `CLXArbiterBid` factories accept a `pricingCoefficient` from 0.01 to 5.00, default 1.00. Arbitration compares weighted eCPM; revenue reporting uses the original price.
- **Orchestrator ad units** — `CLXAdUnitConfiguration.isOrchestratorEnabled` tells you whether an ad unit has an Orchestrator load plan.

### Changed

- **Mediation Debugger** — The ad unit screen shows only the settings the server lists. Refresh settings move to their own REFRESH section.
- **Manual revenue overrides** — Overrides on AdMob and GAM `CLXArbiterBid` factories must be above zero and at most $1 per impression. An out-of-range value falls back to the realized or estimated price.
- **Custom mediator updates** — `CLXInterstitialMediator` and `CLXRewardedMediator` can report updated loaded-ad info with `mediatorDidChangeInterstitialAdInfo:extras:` and `mediatorDidChangeRewardedAdInfo:extras:`.
- **Render-failure reporting** — `recordBidderRenderFailureForBidder:errorCode:latencyMs:format:` on `CLXSessionMetricsTracker` is deprecated. Use `reportRenderFailureForBidder:errorCode:wireCode:latencyMs:format:`.

### Fixed

- **Taps on HTML ads** — Taps on HTML ads that handle the touch themselves, such as web video players, now count as clicks. Before, some of these taps were refused.
- **Full-screen orientation** — SDK-rendered full-screen ads keep your app's orientation lock. Oversized HTML ads scale down to fit the screen.
- **Banner refresh after a cached ad** — A banner that shows a cached ad resumes auto-refresh.
- **Preloaded interstitials** — A preloaded interstitial from a network that also serves app-open ads now shows. Before, `show()` could fail with error 608.
- **GDPR consent** — A stale initialization attempt can no longer overwrite the server's consent answer from the current attempt.
- **Ad-quality creative ID** — `CLXAdQualityRequest.networkCreativeId` now carries the creative ID. Before, it carried the campaign ID.
- **Loads during ad-quality checks** — A load you make while an ad-quality check replaces an ad now gets a callback. A native adapter error during the check ends the load, so a retry can start.

---

## AppHarbr connector 1.39.0.0 - 2026-12-04

Install: Swift Package Manager, `https://github.com/cloudx-io/cloudx-ios-swift-package-connector-appharbr` at `1390000.0.0`. CocoaPods stays on 1.38.3.0, because CocoaPods trunk no longer accepts new versions.

### Changed

- **AppHarbr SDK 1.39.0** — Requires `AppHarbrSDK >= 1.39.0` (was 1.38.3). `CloudXCore >= 3.11.0` is unchanged.

### Fixed

- **Mintegral native ads** — AppHarbr analyzes Mintegral native ads with Mintegral adapter 8.1.7.2 or newer. Before, they were shown unanalyzed.
- **Creative ID** — AppHarbr receives the creative ID of the winning bid. Before, it received the campaign ID.

---

## Mintegral adapter 8.1.7.2 - 2026-12-04

Install: Swift Package Manager, `https://github.com/cloudx-io/cloudx-ios-swift-package-adapter-mintegral` at `8010702.0.0`. CocoaPods stays on 8.1.7.1, because CocoaPods trunk no longer accepts new versions.

### Fixed

- **Ad-quality analysis of native ads** — With AppHarbr connector 1.39.0.0 or newer, AppHarbr analyzes Mintegral native ads. Before, they were shown unanalyzed. `CloudXCore >= 3.5.0` is unchanged.

---

## Digital Turbine adapter 8.5.1.2 - 2026-12-04

Install: Swift Package Manager, `https://github.com/cloudx-io/cloudx-ios-swift-package-adapter-digitalturbine` at `8050102.0.0`. CocoaPods stays on 8.5.1.1, because CocoaPods trunk no longer accepts new versions.

### Fixed

- **Native ads** — Digital Turbine native, native banner and native MREC ads now load and show. Adapter releases from 8.4.6.0 did not include native support. `CloudXCore >= 3.5.0` is unchanged.

### Removed

- **`CLXDigitalTurbineNativeCompat.h`** — This header and its `CLX_DT_NATIVE_AVAILABLE` macro are removed. They were a build switch, not integration API, and `CloudXDigitalTurbineAdapter.h` never imported them.

---

## BIGO Ads adapter 6.2.0.0 - 2026-12-01

Install: `pod 'CloudXBigoAdapter', '~> 6.2.0.0'`

### Added

- **Swift Package Manager** — Add `https://github.com/cloudx-io/cloudx-ios-swift-package-adapter-bigo.git` at version `6020000.0.0`. It installs CloudX Core and BIGO's Swift package.

### Changed

- **BigoADS 6.2.0** — Certified with BigoADS 6.2.0. `CloudXCore >= 3.9.0` is unchanged.

### Fixed

- **App Store upload** — The framework now reports a version App Store validation accepts.

---

## Digital Turbine adapter 8.5.1.1 - 2026-12-01

Install: `pod 'CloudXDigitalTurbineAdapter', '~> 8.5.1.1'`

### Fixed

- **Initialization alongside another mediation SDK** — Initialization now completes when another mediation SDK starts Digital Turbine at the same time. Digital Turbine traffic is always reported as CloudX mediation.
- **GDPR consent** — Digital Turbine now receives the consent from your CMP, or the consent you set with `setHasUserConsent:`.
- **Ad expiry** — An ad that Digital Turbine expires before you show it is now reported as expired right away. `CloudXCore >= 3.5.0` is unchanged.

---

## Digital Turbine adapter 8.4.10.2 - 2026-12-01

### Fixed

- **Compatibility line (Digital Turbine SDK 8.4.10)**: Install `pod 'CloudXDigitalTurbineAdapter', '8.4.10.2'`; requires `CloudXCore >= 3.5.0`. Initialization now completes when another mediation SDK starts Digital Turbine at the same time.

---

## Digital Turbine adapter 8.4.8.1 - 2026-12-01

### Fixed

- **Compatibility line (Digital Turbine SDK 8.4.8)**: Install `pod 'CloudXDigitalTurbineAdapter', '8.4.8.1'`; requires `CloudXCore >= 3.5.0`. Initialization now completes when another mediation SDK starts Digital Turbine at the same time.

---

## Digital Turbine adapter 8.4.7.1 - 2026-12-01

### Fixed

- **Compatibility line (Digital Turbine SDK 8.4.7)**: Install `pod 'CloudXDigitalTurbineAdapter', '8.4.7.1'`; requires `CloudXCore >= 3.5.0`. Initialization now completes when another mediation SDK starts Digital Turbine at the same time.

---

## Digital Turbine adapter 8.4.6.1 - 2026-12-01

### Fixed

- **Compatibility line (Digital Turbine SDK 8.4.6)**: Install `pod 'CloudXDigitalTurbineAdapter', '8.4.6.1'`; requires `CloudXCore >= 3.5.0`. Initialization now completes when another mediation SDK starts Digital Turbine at the same time.

---

## BidMachine adapter 4.0.0.1 - 2026-12-01

Install: `pod 'CloudXBidMachineAdapter', '~> 4.0.0.1'`

### Changed

- Requires CloudXCore 3.12.0 or newer. Older cores can send a BidMachine bid token collected for another ad format.

---

## BidMachine adapter 3.8.2.1 - 2026-12-01

### Changed

- **Compatibility line (BidMachine SDK 3.8.2)**: Install `pod 'CloudXBidMachineAdapter', '3.8.2.1'`; requires `CloudXCore >= 3.12.0`. Older cores can send a bid token collected for another ad format.

---

## BidMachine adapter 4.0.0.0 - 2026-11-25

Install: `pod 'CloudXBidMachineAdapter', '~> 4.0.0.0'`

### Changed

- **BidMachine SDK 4.0.0**: Certified with BidMachine SDK 4.0.0, which requires iOS 15.0. `CloudXCore >= 3.11.0` is unchanged.
- **Do-not-sell**: `setDoNotSell:@YES` now sets BidMachine's `nonPersonalized` flag, because SDK 4.0 removed its US Privacy setter. BidMachine still reads the US Privacy and GPP strings your consent management platform stores.
- **AppHarbr**: AppHarbr 1.38.3 does not yet analyze BidMachine SDK 4.0 ads, so they show unscreened. If you rely on AppHarbr screening for BidMachine, stay on adapter 3.8.2.0.

---

## Moloco adapter 4.13.0.0 - 2026-11-24

Install: `pod 'CloudXMolocoAdapter', '~> 4.13.0.0'`

### Changed

- **Certified with Moloco SDK 4.13.0** — Updates MolocoSDKiOS from 4.11.1 to 4.13.0. Native image ads now show Moloco's media view, which includes Moloco's ad badge. `CloudXCore >= 3.5.0` is unchanged.
- **Custom native layouts** — For Moloco ads, `mainImage` is now `nil`. Show the ad's `mediaView` instead, and keep its bottom-left corner clear for Moloco's badge.

---

## Magnite adapter 1.0.6.0 - 2026-11-20

Install: `pod 'CloudXMagniteAdapterV2', '~> 1.0.6.0'`

### Added

- **Swift Package Manager** — Add `https://github.com/cloudx-io/cloudx-ios-swift-package-adapter-magnite.git` at version `1000600.0.0`. It installs CloudX Core and Magnite's Swift package.

### Changed

- **MagniteSDK 1.0.6** — Certified with MagniteSDK 1.0.6. `CloudXCore >= 3.9.0` is unchanged.

### Fixed

- **CMP opt-outs reach Magnite** — A do-not-sell signal from your consent management platform (GPP or US Privacy string) is now forwarded to Magnite. Before, only the value set with `setDoNotSell:` was.

---

## [3.14.0-beta.1] - 2026-11-20

**Beta: shared SDK core.** This release runs ad requests and ad management on a new SDK core, written in Rust and shared by Android and iOS. It standardizes behavior across the SDKs, reduces the latency of SDK operations, and lowers the memory overhead of requesting and managing ads. This first release has been tested in production in a limited capacity, so talk to your CloudX account manager before integrating it.

Beta pre-release. Adopt it by pinning this exact version; it is not picked up by version ranges such as `~> 3.13`. Available through CocoaPods only; Swift Package Manager is not supported for this beta.

Install: `pod 'CloudXCore', '3.14.0-beta.1'`

### Added

- **Ad unit list after initialization** — `CLXSdkConfiguration.adUnitConfigurations` maps each CloudX ad unit ID in the session's configuration to a `CLXAdUnitConfiguration`. Before, the map was empty.

### Changed

- **Impressions count on render** — CloudX-rendered banners, MRECs and native ads count the impression once one pixel is on screen, full-screen ads when shown, and video once it starts playing on screen. Viewability is still measured but no longer delays the impression.

- **`CLXErrorCodeLoadRejectedTooManyConcurrentLoads` is now 305** — The value was 306. The name is unchanged, so only code that compares the raw number must change.

- **Ad-quality blocks report `CLXErrorCodeAdQualityBlocked` (307)** — The error is in `CLXErrorDomain`, with the gate's `CLXAdQualityError` as the underlying error. Before, you got the `CLXAdQualityError` itself.

- **VAST load failures report `CLXErrorCodeAdapterInternalError` (600)** — The original VAST error is the underlying error. Before, some failures surfaced as unrelated codes such as `CLXErrorCodeAdNotReady` (400).

- **`show()` while the ad is showing fails with `CLXErrorCodeAdAlreadyShowing` (401)** instead of `CLXErrorCodeAdNotReady` (400), on interstitial, rewarded and app-open ads.

- **`load()` and `show()` after `destroy()` are ignored** — The SDK logs the call and sends no callback. Before, the delegate got a load or display failure.

- **SDK core failure** — If the SDK core cannot start, loads and full-screen `show()` fail with `CLXErrorCodeInternalError` (0) and the message "SDK core unavailable".

- **Hard-deadline full-screen ads** — An interstitial, rewarded or app-open ad whose bid sets a hard deadline is never shown past it. `show()` then fails with `CLXErrorCodeAdapterAdExpired` (616), and `isReady` stays true while a replacement loads. Other ads are unchanged.

- **Unshown full-screen ads are reused** — An interstitial, rewarded or app-open ad that you destroy before `show()` is kept. The next ad on the same ad unit can load it without a new auction.

### Fixed

- **Blank ads from empty bids** — A bid with no ad markup is now refused instead of rendering a blank ad.

- **Malformed bids** — A bid that lacks required CloudX data is now skipped on its own. Before, it failed the whole bid response, so valid bids in the same response were lost.

- **App-open display failures** — `didFailToDisplayAd:error:` on app-open ads now reports the ad that failed, as interstitial and rewarded do.

---

## [3.13.0] - 2026-11-11

Install: `pod 'CloudXCore', '~> 3.13'`

### Added

- **Mediation Debugger bidder picker** — On a test device, pick one bidder in the Mediation Debugger and every CloudX load uses only that bidder until you reset it to "All bidders" or restart the app.

- **Adapters get each network's own GDPR consent** — `CLXAdapterPrivacyParams` adds `networkHasUserConsent`, the consent CloudX resolves from your CMP for that network. Custom adapters should use it instead of `hasUserConsent` when they set a network SDK's GDPR consent.

- **Fallback to the next bid** — When the winning network rejects or times out on a load, the SDK now tries the next-ranked bid in the same load instead of failing it.

### Changed

- **Full-screen `isReady` stays true until show** — Interstitial, rewarded and app-open ads report ready until shown or destroyed. If the network dropped the ad, `show()` now fails with `CLXErrorCodeAdapterAdNotReady` (608) instead of `CLXErrorCodeAdNotReady` (400).

- **`show()` before initialization fails with `CLXErrorCodeNotInitialized` (200)** instead of `CLXErrorCodeAdNotReady` (400) on interstitial, rewarded and app-open ads.

- **Full-screen impressions count when the ad is viewable** — CloudX-rendered full-screen ads count the impression once 50% of the ad is visible for one second, or two seconds of video play. A hidden or backgrounded ad no longer counts.

- **Expired full-screen ads stay showable** — An expired interstitial, rewarded or app-open ad that the network still reports ready can still be shown while its replacement loads. Replacements no longer load while the app is in the background.

- **Full-screen ads the network dropped in the background are replaced** — When enabled for an ad unit (`CLXSDKConfigAdUnit.foregroundPartnerCheckEnabled`, off by default), an interstitial, rewarded or app-open ad the network dropped while the app was in the background reloads on return.

- **Refreshed full-screen video controls** — Video ads use a circular countdown and an icon Skip button. Interstitial video without its own skip time offers Skip after five seconds.

### Deprecated

- **`CLXMetricsTypeRendererVideoBuffering` and `CLXMetricsTypeRendererLongBuffering`** — The SDK never reported these values. They will be removed in a future release.

### Fixed

- **Crash fixes** — Fixed a crash when a network returned an unusual load error (3.11.0 and 3.12.0), a crash in the SDK's background timer, and a crash in the SDK's crash reporter on very large reports.

- **Launch and exit watchdog terminations** — `initialize` on the main thread no longer waits on the keychain, and destroying ads while the app exits does less work on the main thread.

- **`didHideAd` fires after the ad has fully closed**, so showing the next ad from `didHideAd` works.

- **Video ads** — Taps on inline MREC video open the click-through, video the device cannot play falls back to another file at load, and time on the App Store sheet no longer counts as watch time.

- **Full-screen callbacks** — A full-screen display failure sends exactly one failure callback, and rewarded HTML ads keep an earned reward when the ad is torn down.

---

## AppHarbr connector 1.38.3.0 - 2026-11-10

Install: `pod 'CloudXAppHarbrConnector', '~> 1.38.3.0'`

### Added

- **First public AppHarbr connector release** — Runs AppHarbr ad-quality protection on CloudX ads, and ads AppHarbr blocks are not shown. Requires `CloudXCore >= 3.11.0` and your existing AppHarbr integration (`AppHarbrSDK >= 1.38.3`).

---

## BidMachine adapter 3.8.2.0 - 2026-10-28

Install: `pod 'CloudXBidMachineAdapter', '~> 3.8.2.0'`

### Added

- **First public BidMachine adapter release (beta)** — Supports Banner, MREC, Interstitial, and Rewarded with BidMachine SDK 3.8.2. Requires `CloudXCore >= 3.11.0`.

---

## Mintegral adapter 8.1.7.1 - 2026-10-28

Install: `pod 'CloudXMintegralAdapter', '~> 8.1.7.1'`

### Fixed

- **Native ads load** — Native, native banner and native MREC load through Mintegral's Custom Rendering bidding API. Before, every native load failed with error 21030102.

### Changed

- **Map Custom Rendering placements** — Auto Rendering (Native Advanced) placements no longer load. Manual installs use the `BidNativeAd` subspec instead of `BidNativeAdvancedAd`.

- **`CLXMintegralNative` uses Custom Rendering** — The adapter's native classes now wrap Mintegral's Custom Rendering API. Apps that use the adapter through CloudX need no code change.

---

## [3.12.0] - 2026-10-27

Install: `pod 'CloudXCore', '~> 3.12'`

### Added

- **Expired full-screen ads reload automatically** — Interstitial, rewarded and app-open ads that pass their expiry now load a replacement. Set the new `expirationDelegate` (`CLXAdExpirationDelegate`) to be told when the replacement is ready.

### Changed

- **Initialization retries on network errors** — A temporary network failure no longer fails initialization; the SDK keeps retrying and completes when it reaches CloudX. The completion still runs once, with an error only for permanent failures such as an invalid app key.

- **Initialization completion runs on the main queue.**

- **Load before initialize fails** — A load made before `initializeWithConfiguration:completion:` was ever called now fails at once with `CLXErrorCodeNotInitialized`. Call `initialize` first.

- **Privacy manifest declares the device ID as used for tracking** — CloudXCore's privacy manifest now marks the device ID (the IDFA, read only after ATT consent) as used for tracking. Review your App Store privacy label.

### Fixed

- **An auction with no bid reports `CLXErrorCodeNoFill` (302)** instead of `CLXErrorCodeInvalidResponse` (105).

- **Banners and MRECs no longer refresh while the app is in the background.** A refresh that comes due resumes when the app returns.

- **MobileFuse native ads load** with the MobileFuse adapter installed.

### Removed

- **`-[CLXSettings getIFA]` is removed.** The SDK reads the IDFA itself after ATT consent. Read the IDFA from `ASIdentifierManager` if your app needs it.

- **`CLXNetworkAdObjectProviding`** — This adapter-facing protocol is removed. No CloudX adapter uses it, and apps need no change.

---

## Verve adapter 3.9.3.0 - 2026-10-26

Install: `pod 'CloudXVerveAdapter', '~> 3.9.3.0'`

### Changed

- **HyBid SDK 3.9.3** — Updates to HyBid SDK 3.9.3, which fixes two crashes and VAST end-card click tracking. The SDK pin is exact, so an app that pins HyBid 3.9.0 through another integration cannot install this version alongside it. `CloudXCore >= 3.5.0` is unchanged.

---

## MobileFuse adapter 1.13.0.0 - 2026-10-26

Install: `pod 'CloudXMobileFuseAdapter', '~> 1.13.0.0'`

### Changed

- **MobileFuse SDK 1.13.0** — Updates to MobileFuse SDK 1.13.0. Requires iOS 15.0 or later (was 13.0), matching MobileFuse SDK 1.13.0. The SDK pin is exact. `CloudXCore >= 3.5.0` is unchanged.

---

## Meta adapter 6.22.1.0 - 2026-10-25

Install: `pod 'CloudXMetaAdapter', '~> 6.22.1.0'`

### Changed

- **Meta Audience Network SDK 6.22.1** — Certified with Meta Audience Network SDK 6.22.1. The SDK pin is exact, so an app that pins Audience Network 6.22.0 through another integration cannot install this version alongside it. `CloudXCore >= 3.5.0` is unchanged.

---

## Digital Turbine adapter 8.5.1.0 - 2026-10-25

Install: `pod 'CloudXDigitalTurbineAdapter', '~> 8.5.1.0'`

### Changed

- **Digital Turbine SDK 8.5.1** — Updates to Digital Turbine SDK 8.5.1. The SDK pin is exact, so an app that pins Digital Turbine SDK 8.4.10 through another integration cannot install this version alongside it. `CloudXCore >= 3.5.0` is unchanged.

---

## Google waterfall adapter 13.11.0.0 - 2026-10-25

Install: `pod 'CloudXGoogleWaterfallAdapter', '~> 13.11.0.0'`

### Changed

- **Google Mobile Ads SDK 13.11.0** — Updates to Google Mobile Ads SDK 13.11.0, which fixes a rare crash when a video ad is dismissed and a crash on mediated native ads. The SDK pin is exact. `CloudXCore >= 3.7.0` is unchanged.

---

## Pangle adapter 8.3.0.9.0 - 2026-10-25

Install: `pod 'CloudXPangleAdapter', '~> 8.3.0.9.0'`

### Changed

- **Pangle SDK 8.3.0.9** — Updates to Pangle SDK 8.3.0.9. The SDK pin is exact, so an app that pins Pangle SDK 8.3.0.6 through another integration cannot install this version alongside it. `CloudXCore >= 3.5.0` is unchanged.

---

## Unity Ads adapter 4.21.0.0 - 2026-10-25

Install: `pod 'CloudXUnityAdsAdapter', '~> 4.21.0.0'`

### Changed

- **Unity Ads SDK 4.21.0** — Updates to Unity Ads SDK 4.21.0, which improves initialization, ad loading and bidding-token performance. The SDK pin is exact. `CloudXCore >= 3.5.0` is unchanged.

---

## Vungle adapter 7.7.8.0 - 2026-10-25

Install: `pod 'CloudXVungleAdapter', '~> 7.7.8.0'`

### Changed

- **Vungle SDK 7.7.8** — Updates to Vungle SDK 7.7.8, a bug-fix and stability release. The SDK pin is exact, so an app that pins Vungle SDK 7.7.6 through another integration cannot install this version alongside it. `CloudXCore >= 3.5.0` is unchanged.

---

## Magnite adapter 1.0.4.2 - 2026-10-15

Install: `pod 'CloudXMagniteAdapterV2', '~> 1.0.4.2'`

### Fixed

- **Launch crash when consent is set early** — Apps that set user consent or do-not-sell before CloudX finished initializing could crash on devices with 1.0.4.0 and 1.0.4.1. The adapter now holds those values and applies them once Magnite initializes.
- **No integration change required** — 1.0.4.0 and 1.0.4.1 are withdrawn; update to 1.0.4.2. MagniteSDK 1.0.4 and `CloudXCore >= 3.9.0` are unchanged.

---

## InMobi adapter 11.5.0.0 - 2026-10-15

Install: `pod 'CloudXInMobiAdapter', '~> 11.5.0.0'`

### Changed

- **InMobi SDK 11.5.0** — Updates to InMobi SDK 11.5.0. The SDK pin is exact, so an app that pins InMobi SDK 11.4.1 through another integration cannot install this version alongside it. `CloudXCore >= 3.5.0` is unchanged.

---

## Mintegral adapter 8.1.7.0 - 2026-10-15

Install: `pod 'CloudXMintegralAdapter', '~> 8.1.7.0'`

### Changed

- **Mintegral SDK 8.1.7** — Certified with Mintegral SDK 8.1.7. `CloudXCore >= 3.5.0` is unchanged.

---

## MobileFuse adapter 1.12.0.0 - 2026-10-15

Install: `pod 'CloudXMobileFuseAdapter', '~> 1.12.0.0'`

### Changed

- **MobileFuse SDK 1.12.0** — Updates to MobileFuse SDK 1.12.0, which fixes a crash risk during bidding-token generation. `CloudXCore >= 3.5.0` is unchanged.

---

## Digital Turbine adapter 8.4.10.1 - 2026-10-14

Install: `pod 'CloudXDigitalTurbineAdapter', '~> 8.4.10.1'`

### Changed

- **Rewarded callback timing** — `didRewardUserForAd:withReward:` (Swift `didRewardUser(for:with:)`) can now fire as soon as the ad network grants the reward, instead of when the ad closes, when CloudX enables it. Takes effect with CloudXCore 3.11.0 or later.
- **No integration change required** — Fyber Marketplace SDK 8.4.10 and `CloudXCore >= 3.5.0` are unchanged.

### Fixed

- **Privacy manifest included** — The adapter framework now ships its own Apple privacy manifest.

---

## InMobi adapter 11.4.1.1 - 2026-10-14

Install: `pod 'CloudXInMobiAdapter', '~> 11.4.1.1'`

### Changed

- **Rewarded callback timing** — `didRewardUserForAd:withReward:` (Swift `didRewardUser(for:with:)`) can now fire as soon as the ad network grants the reward, instead of when the ad closes, when CloudX enables it. Takes effect with CloudXCore 3.11.0 or later.
- **No integration change required** — InMobiSDK 11.4.1 and `CloudXCore >= 3.5.0` are unchanged.

### Fixed

- **Privacy manifest included** — The adapter framework now ships its own Apple privacy manifest.

---

## Magnite adapter 1.0.4.1 - 2026-10-14

Install: `pod 'CloudXMagniteAdapterV2', '~> 1.0.4.1'`

### Changed

- **Withdrawn** — Can crash on devices when consent is set before initialization. Use 1.0.4.2 instead.
- **Rewarded callback timing** — `didRewardUserForAd:withReward:` (Swift `didRewardUser(for:with:)`) can now fire as soon as the ad network grants the reward, instead of when the ad closes, when CloudX enables it. Takes effect with CloudXCore 3.11.0 or later.
- **No integration change required** — MagniteSDK 1.0.4 and `CloudXCore >= 3.9.0` are unchanged.

---

## Meta adapter 6.22.0.1 - 2026-10-14

Install: `pod 'CloudXMetaAdapter', '~> 6.22.0.1'`

### Changed

- **Rewarded callback timing** — `didRewardUserForAd:withReward:` (Swift `didRewardUser(for:with:)`) can now fire as soon as the ad network grants the reward, instead of when the ad closes, when CloudX enables it. Takes effect with CloudXCore 3.11.0 or later.
- **No integration change required** — Meta Audience Network SDK 6.22.0 and `CloudXCore >= 3.5.0` are unchanged.

### Fixed

- **Privacy manifest included** — The adapter framework now ships its own Apple privacy manifest.

---

## MobileFuse adapter 1.11.0.2 - 2026-10-14

Install: `pod 'CloudXMobileFuseAdapter', '~> 1.11.0.2'`

### Changed

- **Rewarded callback timing** — `didRewardUserForAd:withReward:` (Swift `didRewardUser(for:with:)`) can now fire as soon as the ad network grants the reward, instead of when the ad closes, when CloudX enables it. Takes effect with CloudXCore 3.11.0 or later.
- **No integration change required** — MobileFuse SDK 1.11.0 and `CloudXCore >= 3.5.0` are unchanged.

### Fixed

- **Privacy manifest included** — The adapter framework now ships its own Apple privacy manifest.

---

## Moloco adapter 4.11.1.1 - 2026-10-14

Install: `pod 'CloudXMolocoAdapter', '~> 4.11.1.1'`

### Changed

- **Rewarded callback timing** — `didRewardUserForAd:withReward:` (Swift `didRewardUser(for:with:)`) can now fire as soon as the ad network grants the reward, instead of when the ad closes, when CloudX enables it. Takes effect with CloudXCore 3.11.0 or later.
- **No integration change required** — MolocoSDKiOS 4.11.1 and `CloudXCore >= 3.5.0` are unchanged.

---

## Pangle adapter 8.3.0.6.1 - 2026-10-14

Install: `pod 'CloudXPangleAdapter', '~> 8.3.0.6.1'`

### Changed

- **Rewarded callback timing** — `didRewardUserForAd:withReward:` (Swift `didRewardUser(for:with:)`) can now fire as soon as the ad network grants the reward, instead of when the ad closes, when CloudX enables it. Takes effect with CloudXCore 3.11.0 or later.
- **No integration change required** — Pangle Ads-Global 8.3.0.6 and `CloudXCore >= 3.5.0` are unchanged.

### Fixed

- **Privacy manifest included** — The adapter framework now ships its own Apple privacy manifest.

---

## TaurusX adapter 1.18.2.1 - 2026-10-14

Install: `pod 'CloudXTaurusXAdapter', '~> 1.18.2.1'`

### Changed

- **Rewarded callback timing** — `didRewardUserForAd:withReward:` (Swift `didRewardUser(for:with:)`) can now fire as soon as the ad network grants the reward, instead of when the ad closes, when CloudX enables it. Takes effect with CloudXCore 3.11.0 or later.
- **No integration change required** — TaurusX SDK 1.18.2 and `CloudXCore >= 3.5.0` are unchanged.

### Fixed

- **Privacy manifest included** — The adapter framework now ships its own Apple privacy manifest.
- Corrected the TaurusX adapter framework bundle version to prevent App Store validation errors.

---

## Unity Ads adapter 4.20.1.1 - 2026-10-14

Install: `pod 'CloudXUnityAdsAdapter', '~> 4.20.1.1'`

### Changed

- **Rewarded callback timing** — `didRewardUserForAd:withReward:` (Swift `didRewardUser(for:with:)`) can now fire as soon as the ad network grants the reward, instead of when the ad closes, when CloudX enables it. Takes effect with CloudXCore 3.11.0 or later.
- **Privacy manifest updated** — The adapter's privacy manifest no longer declares data collection or required-reason API use. The Unity Ads SDK still ships its own manifest.
- **No integration change required** — UnityAds 4.20.1 and `CloudXCore >= 3.5.0` are unchanged.

---

## Verve adapter 3.9.0.1 - 2026-10-14

Install: `pod 'CloudXVerveAdapter', '~> 3.9.0.1'`

### Changed

- **Rewarded callback timing** — `didRewardUserForAd:withReward:` (Swift `didRewardUser(for:with:)`) can now fire as soon as the ad network grants the reward, instead of when the ad closes, when CloudX enables it. Takes effect with CloudXCore 3.11.0 or later.
- **No integration change required** — HyBid 3.9.0 and `CloudXCore >= 3.5.0` are unchanged.

### Fixed

- **Privacy manifest included** — The adapter framework now ships its own Apple privacy manifest.

---

## Vungle adapter 7.7.6.1 - 2026-10-14

Install: `pod 'CloudXVungleAdapter', '~> 7.7.6.1'`

### Changed

- **Rewarded callback timing** — `didRewardUserForAd:withReward:` (Swift `didRewardUser(for:with:)`) can now fire as soon as the ad network grants the reward, instead of when the ad closes, when CloudX enables it. Takes effect with CloudXCore 3.11.0 or later.
- **Vungle error codes** — Creative-download failures now report `CLXErrorCodeAdapterInternalError` (600) instead of `CLXErrorCodeAdapterInvalidLoadState` (602), and HTTP failures report `CLXErrorCodeAdapterServerError` (612). Update any handling of 602.
- **Dependencies unchanged** — VungleAds 7.7.6 and `CloudXCore >= 3.5.0` stay the same.

### Fixed

- **Privacy manifest included** — The adapter framework now ships its own Apple privacy manifest.

---

## Magnite adapter 1.0.4.0 - 2026-10-09

Install: `pod 'CloudXMagniteAdapterV2', '~> 1.0.4.0'`

### Changed

- **Withdrawn** — Can crash on devices when consent is set before initialization. Use 1.0.4.2 instead.
- **Certified with MagniteSDK 1.0.4** — Updates MagniteSDK from 1.0.0 to 1.0.4. No integration change is required; `CloudXCore >= 3.9.0` and iOS 13.0 requirements are unchanged.

---

## Moloco adapter 4.11.1.0 - 2026-10-08

Install: `pod 'CloudXMolocoAdapter', '~> 4.11.1.0'`

### Changed

- **Certified with Moloco SDK 4.11.1** — Updates MolocoSDKiOS from 4.10.0 to 4.11.1. No integration change is required; `CloudXCore >= 3.5.0` and iOS 13.0 requirements are unchanged.

---

## Mintegral adapter 8.1.6.1 - 2026-10-06

Install: `pod 'CloudXMintegralAdapter', '~> 8.1.6.1'`

### Fixed

- Corrected the Mintegral adapter framework bundle version to prevent App Store validation errors. MintegralAdSDK remains 8.1.6. Install: `pod 'CloudXMintegralAdapter', '~> 8.1.6.1'`.
- **Privacy manifest included** — The adapter framework now ships its own Apple privacy manifest.

---

## [3.11.0] - 2026-10-13

Install: `pod 'CloudXCore', '~> 3.11'`

### Added

- **Rewarded callback timing** — CloudX can now control when rewarded ads deliver the reward: when the ad network grants it, or when the ad closes. Granting at grant time means a user who never closes the ad still gets the reward. This takes effect with the adapter updates shipping next.

- **Share from the Mediation Debugger** — The Mediation Debugger can share a plain-text report for support requests.

- **Startup warm-up** — Part of initialization now runs at app launch, including one request to the CloudX init host that carries no identifiers. Opt out with `CloudXStartupWarmDisabled` in Info.plist.

### Changed

- **Rewarded ads pay the reward configured for the ad unit.** Rewarded ads now pay the reward amount and currency set on the ad unit in CloudX, instead of the value the ad network reports.

- **Banners without a configured refresh interval now refresh every 30 seconds.**

### Fixed

- **Full-screen HTML ads no longer render at about a third of the screen.**

- **Built-in native templates keep their title and body text readable in dark mode.**

---

## [3.10.0] - 2026-09-24

Install: `pod 'CloudXCore', '~> 3.10'`

### Added

- **Mediation Debugger** — Call `+[CloudXCore showMediationDebugger]` after initialization to see each adapter's status, privacy signals and ad units, load a test ad for any ad unit, and request test mode for the next launch. Returns `NO` until `CLXSDKInitializedNotification` has posted.

- **App Store surfaces on fullscreen video** — CloudX-rendered video ads can open the in-app App Store sheet on skip or close, or show Apple's App Store overlay during playback. Users stay in your app.

- **Multi-card end cards** — CloudX-rendered fullscreen video ads can show a sequence of end cards. Closing a card advances to the next one before the ad closes.

### Changed

- **CloudX-rendered fullscreen video clicks open the App Store inside your app** instead of leaving it. Click callbacks now fire only for real user clicks.

- **Ads honor the advertiser's expiry** — Showing an expired fullscreen ad fails with `CLXErrorCodeAdapterAdExpired` (616); check `isReady` before showing. A native ad that was already shown no longer receives an expiry callback.

- **Revenue callbacks now fire in test mode** — They were previously withheld on test devices; now they fire so you can verify your revenue wiring. Test-mode callbacks report `revenue` 0 and `revenuePrecision` `"undefined"`.

- **`CLXAd.revenue` reports realized impression revenue** when the serving network provides it, with a matching `revenuePrecision`. Otherwise the auction estimate is reported with precision `"estimated"`.

- **CloudXCore privacy manifest updated** — It now declares file-timestamp API use and crash-data collection.

### Fixed

- **Calling initialize twice no longer starts two initializations.** A second call waits for the first attempt to finish.

- **CloudX-rendered ads can no longer open an advertiser page or report a click without a user tap.**

- **The built-in native template no longer shows an empty media area or a blank button** when the ad does not supply them.

- **With the ad cache enabled, a native ad destroyed before it was shown is reused** by the next load while it is still valid.

- **Improved fill from demand partners that rejected every request after the first in a session.**

---

## BIGO Ads adapter 6.1.0.0 - 2026-09-23

Install: `pod 'CloudXBigoAdapter', '~> 6.1.0.0'`

### Changed

- **Certified with BigoADS 6.1.0** — Updates BigoADS from 5.3.0 to 6.1.0. `CloudXCore >= 3.9.0` and iOS 13.0 requirements are unchanged.

### Fixed

- **Privacy manifest included** — The adapter xcframework now ships its own Apple privacy manifest.

---

## BIGO Ads adapter 5.3.0.0 - 2026-09-17

Install: `pod 'CloudXBigoAdapter', '~> 5.3.0.0'`

### Added

- **First public BIGO Ads adapter release** — Supports Banner, MREC, Interstitial, and Rewarded with BigoADS 5.3.0. Requires `CloudXCore >= 3.9.0`.

---

## Magnite adapter 1.0.0.2 - 2026-09-16

Install: `pod 'CloudXMagniteAdapterV2', '~> 1.0.0.2'`

### Added

- **Magnite Native ads** — Adds standalone Native auction and waterfall support with MagniteSDK 1.0.0. Banner, MREC, Interstitial, and Rewarded support is unchanged. Requires `CloudXCore >= 3.9.0`.

### Fixed

- **Rejected fullscreen shows no longer report a display** — Prevents Interstitial and Rewarded from emitting `didDisplay` after Magnite synchronously rejects the show.

---

## Unity Ads adapter 4.20.1.0 - 2026-09-15

Install: `pod 'CloudXUnityAdsAdapter', '~> 4.20.1.0'`

### Changed

- **Certified with UnityAds 4.20.1** — Updates UnityAds from 4.20.0 to 4.20.1. `CloudXCore >= 3.5.0` and iOS 13.0 requirements are unchanged.

---

## Unity Ads adapter 4.20.0.0 - 2026-09-15

Install: `pod 'CloudXUnityAdsAdapter', '~> 4.20.0.0'`

### Changed

- **Certified with UnityAds 4.20.0** — Updates UnityAds from 4.19.0 to 4.20.0. `CloudXCore >= 3.5.0` and iOS 13.0 requirements are unchanged.

---

## AppLovin adapter 13.6.3.0 - 2026-09-15

Install: `pod 'CloudXAppLovinAdapter', '~> 13.6.3.0'`

### Added

- **First AppLovin MAX auction adapter release** — Supports Interstitial, Rewarded, App Open, and Native auction ads with AppLovinSDK 13.6.3 and CloudXCore >= 3.9.0. Banner/MREC remain disabled server-side until their rollout gate is cleared.

---

## Google Waterfall adapter 13.9.0.0 - 2026-09-14

Install: `pod 'CloudXGoogleWaterfallAdapter', '~> 13.9.0.0'`

### Changed

- **Certified with Google Mobile Ads SDK 13.9.0** — Updates Google Mobile Ads SDK from 13.8.0 to 13.9.0. `CloudXCore >= 3.7.0` and iOS 13.0 requirements are unchanged.

---

## Google Waterfall adapter 13.8.0.0 - 2026-09-14

Install: `pod 'CloudXGoogleWaterfallAdapter', '~> 13.8.0.0'`

### Changed

- **Certified with Google Mobile Ads SDK 13.8.0** — Updates Google Mobile Ads SDK from 13.7.0 to 13.8.0. `CloudXCore >= 3.7.0` and iOS 13.0 requirements are unchanged.

---

## Google Waterfall adapter 13.7.0.0 - 2026-09-14

Install: `pod 'CloudXGoogleWaterfallAdapter', '~> 13.7.0.0'`

### Changed

- **Certified with Google Mobile Ads SDK 13.7.0** — Updates Google Mobile Ads SDK from 13.6.0 to 13.7.0. `CloudXCore >= 3.7.0` and iOS 13.0 requirements are unchanged.

### Fixed

- Manually integrated adapters now enforce the existing CloudXCore 3.7.0 minimum.

---

## [3.9.1] - 2026-09-14

Install: `pod 'CloudXCore', '~> 3.9'`

### Changed

- **Global ad-revenue delegates and MMP connectors no longer receive duplicate mediation-stack revenue** when the server marks a bidder as SDK-reported. Per-ad revenue delegates and CloudX impression events are unchanged.

### Fixed

- **Rewarded and other fullscreen callbacks now use the placement and custom data from the accepted show.** Consecutive rewarded ads no longer reuse missing or stale attribution.

---

## Digital Turbine adapter 8.4.10.0 - 2026-09-14

Install: `pod 'CloudXDigitalTurbineAdapter', '~> 8.4.10.0'`

### Changed

- **Certified with Fyber_Marketplace_SDK 8.4.10** — Updates the Digital Turbine SDK from 8.4.8 to 8.4.10, including improved click handling. Requires iOS 15.0+ and Xcode 26.1+; `CloudXCore >= 3.5.0` is unchanged.

---

## Moloco adapter 4.10.0.0 - 2026-09-14

Install: `pod 'CloudXMolocoAdapter', '~> 4.10.0.0'`

### Changed

- **Certified with Moloco SDK 4.10.0** — Updates MolocoSDKiOS from 4.9.1 to 4.10.0. No integration change is required; `CloudXCore >= 3.5.0` and iOS 13.0 requirements are unchanged.

---

## Moloco adapter 4.9.1.0 - 2026-09-14

Install: `pod 'CloudXMolocoAdapter', '~> 4.9.1.0'`

### Changed

- **Certified with Moloco SDK 4.9.1** — Updates MolocoSDKiOS from 4.9.0 to 4.9.1. No integration change is required; `CloudXCore >= 3.5.0` and iOS 13.0 requirements are unchanged.

---

## Moloco adapter 4.9.0.0 - 2026-09-14

Install: `pod 'CloudXMolocoAdapter', '~> 4.9.0.0'`

### Changed

- **Certified with Moloco SDK 4.9.0** — Updates MolocoSDKiOS from 4.8.1 to 4.9.0. No integration change is required; `CloudXCore >= 3.5.0` and iOS 13.0 requirements are unchanged.

---

## Moloco adapter 4.8.1.0 - 2026-09-14

Install: `pod 'CloudXMolocoAdapter', '~> 4.8.1.0'`

### Changed

- **Certified with Moloco SDK 4.8.1** — Updates MolocoSDKiOS from 4.8.0 to 4.8.1. No integration change is required; `CloudXCore >= 3.5.0` and iOS 13.0 requirements are unchanged.

---

## Pangle adapter 8.3.0.6.0 - 2026-09-14

Install: `pod 'CloudXPangleAdapter', '~> 8.3.0.6.0'`

### Changed

- **Certified with Pangle SDK 8.3.0.6** — Updates Ads-Global from 8.2.1.0 to 8.3.0.6. No integration change is required; `CloudXCore >= 3.5.0` and iOS 13.0 requirements are unchanged.

---

## Pangle adapter 8.2.1.0.0 - 2026-09-14

Install: `pod 'CloudXPangleAdapter', '~> 8.2.1.0.0'`

### Changed

- **Certified with Pangle SDK 8.2.1.0** — Updates Ads-Global from 8.2.0.9 to 8.2.1.0. No integration change is required; `CloudXCore >= 3.5.0` and iOS 13.0 requirements are unchanged.

---

## Pangle adapter 8.2.0.9.0 - 2026-09-14

Install: `pod 'CloudXPangleAdapter', '~> 8.2.0.9.0'`

### Changed

- **Certified with Pangle SDK 8.2.0.9** — Updates Ads-Global from 8.2.0.8 to 8.2.0.9. No integration change is required; `CloudXCore >= 3.5.0` and iOS 13.0 requirements are unchanged.

---

## Pangle adapter 8.2.0.8.0 - 2026-09-14

Install: `pod 'CloudXPangleAdapter', '~> 8.2.0.8.0'`

### Changed

- **Certified with Pangle SDK 8.2.0.8** — Updates Ads-Global from 8.2.0.7 to 8.2.0.8. No integration change is required; `CloudXCore >= 3.5.0` and iOS 13.0 requirements are unchanged.

---

## [3.9.0] - 2026-09-10

Install: `pod 'CloudXCore', '~> 3.9'`

### Breaking Changes
- **A third simultaneous `load()` on one ad unit is now rejected** — Two concurrent publisher-triggered loads per ad unit is the new default ceiling. A third fails through `didFailToLoadAd:`. Contact CloudX to raise the limit for your account.
- **`load()` during a fullscreen ad no longer fails** — A load requested while an interstitial, rewarded or app-open ad is on screen now waits and starts when that ad is dismissed. Remove any retry logic that handled the old immediate failure.
- **Manual banner `load()` is ignored while auto-refresh is running** — With auto-refresh on and an ad already showing, `load()` runs no auction and fires no delegate callback; a warning is logged instead. Call `stopAutoRefresh` first to drive refresh yourself.

### Added
- **Video creatives now render inline in banner and MREC slots** — Inline video plays in the ad slot through a dedicated renderer. It starts muted and plays only while the slot is genuinely visible. Auto-refresh pauses until playback finishes.
- **Optional ad caching and warm preload** — A won but unshown ad can survive its ad object being destroyed and serve to the next object for the same ad unit, and an impression can start fetching the next ad. Both are off unless CloudX enables them for your account.
- **`shouldPrepareViewForInteractionOnMainThread` on `CLXNativeAd`** — Override it on a custom native ad to declare whether view preparation must run on the main thread. It defaults to `YES`, which matches existing behaviour.

### Changed
- **Faster first bid on a cold start** — Bid tokens are now collected as each adapter finishes initializing, rather than when the first auction runs, so the first ad request returns sooner. Measured 230–272 ms faster time-to-first-bid.
- **Auto-refresh disabled by CloudX stays disabled** — When auto-refresh is turned off for an ad unit on the CloudX side, `startAutoRefresh()` no longer re-enables it. `load()` still works, and pausing or resuming with `stopAutoRefresh()` is unaffected.
- **Banners refresh only while actually visible** — A banner that is hidden, fully transparent, zero-sized or outside the visible window stops requesting new ads until it is on screen again. Expect fewer load requests and a higher impression rate per load.
- **The generated native template view is sized from the creative** — A native template view now derives its height from the creative's aspect ratio and the width you give it, not a fixed 320x250. Read the height from `-sizeThatFits:`; a hardcoded height clips the ad.
- **A fixed-size native template is still available** — `+[CLXNativeAdView viewFromAd:withTemplate:]` with `medium_template` is unchanged and still returns exactly 320x250.

### Fixed
- **Banner auto-refresh resumes after a brief interruption** — Control Center, an incoming call or a Face ID prompt could stop a banner's auto-refresh for the rest of the session. Refresh now resumes when your app becomes active again.
- **Fullscreen ads present correctly when a modal is already open** — `showFromViewController:` now resolves the topmost view controller instead of failing. Ads are never presented over system UI such as alerts or share sheets, and the rejection reason is reported.
- **Test-mode sessions no longer report revenue** — A test session fills at placeholder prices, so those figures are no longer sent to your revenue callback or forwarded to your attribution provider. Live sessions are unaffected.
- **Your requested native template now reaches the auction** — The native template you request is sent in the bid request, so bidders can return a creative that matches it. Previously the request was dropped before it left the SDK.

---

## Vungle adapter 7.7.1.0 - 2026-09-11

Install: `pod 'CloudXVungleAdapter', '7.7.1.0'`

Compatibility-line release for apps pinned to Vungle Ads SDK 7.7.1. New integrations should use the 7.7.6.x line.

### Added
- **Compatibility-line release for Vungle Ads SDK 7.7.1** — The 7.7.6.0 adapter rebuilt against Vungle Ads SDK 7.7.1; same Banner, MREC, Interstitial, Rewarded, Native and App Open support, no source change. Requires `CloudXCore >= 3.5.0`.

---

## Unity Ads adapter 4.17.0.0 - 2026-09-11

Install: `pod 'CloudXUnityAdsAdapter', '4.17.0.0'`

Compatibility-line release for apps pinned to Unity Ads 4.17.0. New integrations should use the 4.19.0.x line.

### Added
- **Compatibility-line release for Unity Ads 4.17.0** — The 4.19.0.0 adapter rebuilt against Unity Ads 4.17.0; same Banner, MREC, Interstitial and Rewarded support, ad-expiry callbacks available, no source change. This line pulls no transitive dependencies of its own. Requires `CloudXCore >= 3.5.0`.

---

## Mintegral adapter 8.1.6.0 - 2026-09-08

Install: `pod 'CloudXMintegralAdapter', '8.1.6.0'`

### Changed
- **MintegralAdSDK `= 8.1.5` → `= 8.1.6`** — Certified with Mintegral SDK 8.1.6, for apps pinned to that exact version. All six `MintegralAdSDK` subspec pins move together. No adapter source changed; the same formats and the `CloudXCore >= 3.5.0` floor are unchanged.

---

## Vungle adapter 7.7.6.0 - 2026-09-08

Install: `pod 'CloudXVungleAdapter', '7.7.6.0'`

### Changed
- **Bumped the Vungle adapter to 7.7.6.0 (network SDK 7.7.6)** — Certified against VungleAds 7.7.6. Banner, MREC, Interstitial, Rewarded, Native and App Open support is unchanged, and no adapter source changed. Install: `pod 'CloudXVungleAdapter', '7.7.6.0'`; requires `CloudXCore >= 3.5.0`.

---

## Moloco adapter 4.7.0.0 - 2026-09-07

Install: `pod 'CloudXMolocoAdapter', '4.7.0.0'`

Compatibility-line release for apps pinned to MolocoSDKiOS 4.7.0. New integrations should use the 4.8.0.x line.

### Added
- **Compatibility-line release for MolocoSDKiOS 4.7.0** — The current adapter rebuilt against MolocoSDKiOS 4.7.0; same Banner, MREC, Interstitial, Rewarded and Native support, no source change. Requires `CloudXCore >= 3.5.0`.

---

## Pangle adapter 8.1.0.6.0 - 2026-09-07

Install: `pod 'CloudXPangleAdapter', '8.1.0.6.0'`

Compatibility-line release for apps pinned to Pangle Ads-Global 8.1.0.6. New integrations should use the 8.2.0.7.x line.

### Added
- **Compatibility-line release for Pangle Ads-Global 8.1.0.6** — The 8.2.0.7.0 adapter rebuilt against Ads-Global 8.1.0.6; same feature set, no source change. Requires `CloudXCore >= 3.5.0`.

---

## Pangle adapter 8.1.0.7.0 - 2026-09-07

Install: `pod 'CloudXPangleAdapter', '8.1.0.7.0'`

Compatibility-line release for apps pinned to Pangle Ads-Global 8.1.0.7. New integrations should use the 8.2.0.7.x line.

### Added
- **Compatibility-line release for Pangle Ads-Global 8.1.0.7** — The 8.2.0.7.0 adapter rebuilt against Ads-Global 8.1.0.7; same feature set, no source change. Requires `CloudXCore >= 3.5.0`.

---

## Google Waterfall adapter 12.12.0.0 - 2026-09-02

Install: `pod 'CloudXGoogleWaterfallAdapter', '12.12.0.0'`

Compatibility-line release for apps pinned to Google Mobile Ads SDK 12.12.0. New integrations should use the 13.6.0.x line.

### Added
- **Compatibility-line release for Google Mobile Ads SDK 12.12.0** — The 12.14.0.3 adapter rebuilt against Google Mobile Ads SDK 12.12.0; same feature set, no source change. Requires `CloudXCore` 3.7.0 or newer.

---

## Mintegral adapter 8.1.3.0 - 2026-08-28

Install: `pod 'CloudXMintegralAdapter', '8.1.3.0'`

Compatibility-line release for apps pinned to MintegralAdSDK 8.1.3. New integrations should use the 8.1.5.x line.

### Changed
- **Backport of the 8.1.5.0 adapter for MintegralAdSDK 8.1.3** — Same Banner, MREC, Interstitial, Rewarded, Native and App Open support, built against MintegralAdSDK 8.1.3. Requires `CloudXCore >= 3.5.0`.

---

## TaurusX adapter 1.18.2.0 - 2026-08-28

Install: `pod 'CloudXTaurusXAdapter', '~> 1.18.2.0'`

### Changed
- **Certified with TaurusX SDK 1.18.2** — Updates the bundled TaurusX SDK from 1.18.1. No integration change is required: `CloudXCore >= 3.5.0` and iOS 13.0 are unchanged from `1.18.1.0`, and the supported formats (Banner, MREC, Interstitial, Rewarded, Native) are unchanged.

---

## Meta adapter 6.20.1.0 - 2026-08-28

### Changed
- **Audience Network 6.20.1 compatibility line** — For apps pinned to Audience Network 6.20.1; keeps iOS 13. Native video options and AdChoices close reporting are unavailable at this version. Install: `pod 'CloudXMetaAdapter', '6.20.1.0'`; requires `CloudXCore >= 3.5.0`.

---

## Vungle adapter 7.6.3.0 - 2026-08-28

### Changed
- **VungleAds 7.6.3 compatibility line** — For apps pinned to VungleAds 7.6.3. No behavioral difference from the current line. Install: `pod 'CloudXVungleAdapter', '7.6.3.0'`; requires `CloudXCore >= 3.5.0`.

---

## Unity Ads adapter 4.16.3.0 - 2026-08-28

### Changed
- **UnityAds 4.16.3 compatibility line** — For apps pinned to UnityAds 4.16.3. `CLXUnityAdsRewarded` grants its reward on show completion, and ad expiry callbacks are unavailable. Install: `pod 'CloudXUnityAdsAdapter', '4.16.3.0'`; requires `CloudXCore >= 3.5.0`.

---

## Mintegral adapter 8.0.3.0 - 2026-08-28

### Changed
- **Mintegral 8.0.3 compatibility line** — For apps pinned to Mintegral 8.0.3. Install: `pod 'CloudXMintegralAdapter', '8.0.3.0'`; requires `CloudXCore >= 3.5.0`.

### Known issues
- **App Open is not recommended with this adapter** — Mintegral rejects the app open presentation in some host apps, so the ad does not appear and no revenue or dismissal callback is delivered. Banner, MREC, interstitial, rewarded and native are unaffected. Use another network for App Open.

---

## Singular connector 12.6.0.0 - 2026-08-26

### Added
- **`CloudXSingularConnector` 12.6.0.0** — Forwards CloudX ad revenue to Singular automatically, once per won impression, all formats. Install: `pod 'CloudXSingularConnector', '~> 12.6.0.0'`. Requires `CloudXCore >= 3.6.0` and your existing Singular integration (`Singular-SDK >= 12.6.0`).
- **Reports `CloudX` as the ad platform** — The winning bidder rides in the network-name field, and ad-format names match the Android connector, so cross-platform Singular reports group into one bucket per format.

---

## GAM Prebid integration 1.0.0 - 2026-08-26

Install: `pod 'CloudXGAMPrebid', '~> 1.0'`

### Added
- First release, for publishers who run Google Ad Manager as their primary ad server. Run a CloudX auction, attach the returned key-values to your own GAM request, and let GAM decide. Banner, MREC, interstitial, rewarded and native are supported.
- Requires CloudXCore >= 3.8.0 and Google Mobile Ads SDK 13.x (`~> 13.0`). GMA is weak-linked — your app supplies and initializes it, and the pod is never bundled with a copy.
- Calling `notifyGamResponse:` on every GAM load success and `notifyGamRequestFailed` on every failure is required. Skip either and the auction settles on its TTL as an expiry, losing the real outcome and the GAM response id that joins it to your Ad Manager reporting.
- A GAM load that resolves to a different ad no longer tears down the creative GAM is still displaying, and a loss between dispatch and show no longer fails the pending fullscreen ad. Dispatch is validated before the ad is claimed (`CLXGamTokenRegistry`, `CLXGamAdFormat`).

---

## MobileFuse adapter 1.11.0.1 - 2026-08-24

Install: `pod 'CloudXMobileFuseAdapter', '~> 1.11.0.1'`

### Fixed
- **Reading the MobileFuse SDK version no longer blocks the calling thread** — Removes a stall on the bid-token path. MobileFuseSDK 1.11.0 and `CloudXCore >= 3.5.0` are unchanged.

---

## Google Waterfall adapter 12.14.0.3 - 2026-08-26

Install: `pod 'CloudXGoogleWaterfallAdapter', '12.14.0.3'`

Compatibility-line release for apps pinned to Google Mobile Ads SDK 12.14.0. New integrations should use the 13.6.0.x line.

### Changed
- **Google adapter startup no longer delays CloudX SDK initialization** — Same change as 13.6.0.4, for Google Mobile Ads SDK 12.14.0. Requires `CloudXCore` 3.7.0 or newer.

---

## Google Waterfall adapter 13.6.0.4 - 2026-08-26

Install: `pod 'CloudXGoogleWaterfallAdapter', '~> 13.6.0.4'`

### Changed
- **Google adapter startup no longer delays CloudX SDK initialization** — The Google Mobile Ads SDK now starts in the background instead of holding up your `initialize` call. A missing `GADApplicationIdentifier` in your Info.plist still fails initialization straight away.
- **An ad requested in the moment right after initialization may no-fill once** — Google demand is ready as soon as its background start finishes. A request landing before then returns a fast no-fill for that one request instead of waiting, and the next request is served normally.
- **Requires Google Mobile Ads SDK 13.6.0 exactly** — Requires `CloudXCore` 3.7.0 or newer.

---

## Google Waterfall adapter 13.6.0.3 - 2026-08-21

Install: `pod 'CloudXGoogleWaterfallAdapter', '~> 13.6.0.3'`

### Changed
- **Fullscreen ads now prefetch through Google's ad-preloading API** — Interstitial, rewarded, and app-open ads are preloaded by the Google Mobile Ads SDK, not the adapter; `CLXGoogleWaterfallFullscreenLoader` is removed. Banner, MREC, and native are unchanged, and no publisher action is needed.
- **Requires Google Mobile Ads SDK 13.6.0 exactly** — The preloading API is only available on that version, so the adapter pins it. Requires `CloudXCore >= 3.7.0`.

---

## InMobi adapter 11.4.1.0 - 2026-08-18

Install: `pod 'CloudXInMobiAdapter', '~> 11.4.1.0'`

### Changed
- **Improved audio handling for MRAID 3 creatives** — Certified with InMobiSDK 11.4.1, which resolves cases where an ad could interrupt audio your app was already playing.
- **No integration change required** — `CloudXCore >= 3.5.0` and iOS 13.0 are unchanged from `11.3.0.0`.

---

## Meta adapter 6.22.0.0 - 2026-08-12

Install: `pod 'CloudXMetaAdapter', '~> 6.22.0.0'`

### Changed
- **Requires iOS 15** — Certified with Meta Audience Network 6.22.0, which requires iOS 15.0. Apps that still support iOS 13 or 14 should stay on `CloudXMetaAdapter 6.21.1.0`, which keeps working with the current CloudX SDK and every other network.
- **New Meta ad formats** — Audience Network 6.22 adds eCommerce and catalog formats, chained ads on iOS, and playable improvements. Meta serves these; no integration change is needed beyond updating the adapter.

---

## Google Waterfall adapter 13.6.0.2 - 2026-08-11

### Added
- **Google Ad Manager demand** — `CLXGoogleWaterfallPlacementTypeGam` placements load via the GAM request surface (banner, MREC, interstitial); revenue measured from realized GAM revenue history. Install: `pod 'CloudXGoogleWaterfallAdapter', '~> 13.6.0.2'`; requires `CloudXCore >= 3.7.0`.

### Changed
- **Realized-price bookkeeping moved into `CloudXCore`** — The adapter's `CLXGoogleWaterfallRealizedPriceStore` header is removed; `CloudXCore` 3.7.0 now keeps this history using the same storage keys. No publisher action needed.

---

## Google Waterfall adapter 12.14.0.2 - 2026-08-11

### Added
- **Google Ad Manager demand (12.14.0)** — Same support as 13.6.0.2 (`CLXGoogleWaterfallPlacementTypeGam` placements; `CLXGoogleWaterfallRealizedPriceStore` now in core), for Google Mobile Ads SDK 12.14.0. Install: `pod 'CloudXGoogleWaterfallAdapter', '12.14.0.2'`; requires `CloudXCore >= 3.7.0`.

---

## TaurusX adapter 1.18.1.0 - 2026-08-03

### Added
- **TaurusX adapter released** — `CloudXTaurusXAdapter` 1.18.1.0 (`TaurusxAdsSDK = 1.18.1`, requires `CloudXCore >= 3.5.0`). Supports Banner, MREC, Interstitial, Rewarded, and Native ads. Install: `pod 'CloudXTaurusXAdapter', '~> 1.18.1.0'`.

---

## Adjust connector 5.0.0.0 - 2026-08-04

### Added
- **`CloudXAdjustConnector` 5.0.0.0** — Forwards CloudX ad revenue to Adjust automatically, once per won impression, all formats. Install: `pod 'CloudXAdjustConnector', '~> 5.0.0.0'`. Requires `CloudXCore >= 3.6.0` and your existing Adjust integration (`Adjust >= 5.0.0`).
- **Removed pre-release symbols** — `CloudXAdjustConnectorVersionNumber` and `CloudXAdjustConnectorVersionString` were dropped before first publication; `CLXAdjustConnectorVersion` reports the version. No consumer impact.

---

## Pangle adapter 8.2.0.7.0 - 2026-07-30

### Changed
- **Pangle** `CloudXPangleAdapter` → `~> 8.2.0.7.0` (Ads-Global 8.2.0.7). Install: `pod 'CloudXPangleAdapter', '~> 8.2.0.7.0'`; requires `CloudXCore >= 3.5.0`.

---

## AppsFlyer connector 6.15.0.0 - 2026-08-03

### Added
- **`CloudXAppsFlyerConnector` 6.15.0.0** — Forwards CloudX ad revenue to AppsFlyer automatically, once per won impression, all formats. Install: `pod 'CloudXAppsFlyerConnector', '~> 6.15.0.0'`. Requires `CloudXCore >= 3.6.0` and your existing AppsFlyer integration.
- **Removed pre-release symbols** — `CloudXAppsFlyerConnectorVersionNumber` and `CloudXAppsFlyerConnectorVersionString` were dropped before first publication; `CLXAppsFlyerConnectorVersion` reports the version. No consumer impact.

## Google Waterfall adapter 12.14.0.1 - 2026-07-29

### Fixed
- **Prefetched Google ads could be shown after expiring (12.14.0)** — Backport of the 13.6.0.1 fix for Google Mobile Ads SDK 12.14.0; fills now expire and refresh before stale, preventing blank renders. Install: `pod 'CloudXGoogleWaterfallAdapter', '12.14.0.1'`; requires `CloudXCore >= 3.5.0`.

---

## [Unreleased]

*No unreleased changes*

---

## [3.8.0] - 2026-08-24

Install: `pod 'CloudXCore', '~> 3.8'`

### Added
- **Video in banner and MREC ads now starts muted** — Video creatives in banner and MREC placements begin playback muted; a creative can only unmute in response to a user tap on its own controls.
### Fixed
- **Revenue and click callbacks always delivered** — Ads with incomplete bid metadata could serve and earn while the revenue and click callbacks were silently skipped. These callbacks now always fire, so your ILRD matches CloudX reporting.
- **Calling `load()` on a visible banner no longer leaks the replaced ad** — Publisher-driven banner/MREC refresh via `load()` leaked the previous ad's web view and media resources for the rest of the session. The replaced ad now tears down correctly.
- **Video impressions tracked when viewability measurement fails to start** — Some VAST video ads rendered and played but were never counted as impressions. They now bill and fire their tracking beacons correctly.
- **Long tracking URLs no longer dropped** — VAST tracking beacons with URLs up to 10KB now fire; previously URLs over 2KB were silently dropped.
- **Faster handling of concurrent network responses** — Network completions are no longer processed one at a time, so one slow response can no longer delay other finished requests during init and bidding.

---

## [3.7.0] - 2026-08-11

Install: `pod 'CloudXCore', '~> 3.7'`

### Added
- **AdMob and Google Ad Manager bids in the Trusted Arbiter** — New `CLXArbiterBid` factories `adMob(adUnitId:)` and `gam(adUnitId:)`, no price required: CloudX prices the bid from revenue reported via `reportRevenueData`. Optional per-impression USD override.
- **`CLXRevenuePlatformGAM`** — Report Google Ad Manager revenue through `reportRevenueData`; GAM paid events now also feed arbiter bid pricing.

### Changed
- **Adapter-facing `CLXBidRoute` native routing** — Headers used by CloudX adapters gained native routing support (`CLXBidRoute`, `CLXNativeParsedAdKey`). Internal to CloudX adapters; no publisher action needed.

### Fixed
- **Core-only integrations initialize again** — Apps integrating `CloudXCore` with no adapter pods failed to initialize (error 201) and could not run auctions. Both now work.
- **Banner and MREC views no longer leak** — Auto-refreshing inline ad views could be retained for the rest of the session, causing unbounded memory growth in long-running apps. They now release correctly.
- **Releasing an ad without `destroy()` now cleans up** — Dropping your last reference to an ad object without calling `destroy()` now tears down the ad and its resources; previously they leaked silently.
- **Rare crash during ad cleanup fixed** — A narrow internal race could abort the process while an ad's resources were being released.
- **Portrait native creatives render at their reported aspect ratio** — Vertical (e.g. 9:16) creatives in the SDK native template no longer appear letterboxed in a landscape box. The template view for a portrait creative is now taller (320x548 instead of 320x250).
- **No-bid auctions no longer log at ERROR** — A normal no-bid outcome now logs at DEBUG, so error logs and crash-tooling alerts only reflect genuine failures.

---

## [3.6.0] - 2026-07-28

Install: `pod 'CloudXCore', '~> 3.6'`

### Added
- **Report impression-level revenue from your own mediation platform** — Forward paid events to CloudX with `reportRevenueData(_:)`. AdMob, InMobi, and TopOn are built in.
- **App-wide ad-revenue delegate** — Receive impression-level revenue for every CloudX-won impression from one `CLXAdRevenueDelegate` instead of per ad. Register with `addAdRevenueDelegate(_:)`.
- **AppsFlyer ad-revenue connector** — Forward CloudX impression revenue to AppsFlyer. Install: `pod 'CloudXAppsFlyerConnector', '~> 1.0.0'`. Requires `AppsFlyerFramework >= 6.15.0`.
- **Adjust ad-revenue connector** — Forward CloudX impression revenue to Adjust. Install: `pod 'CloudXAdjustConnector', '~> 1.0.0'`. Requires `Adjust >= 5.0.0`.

### Fixed
- **Banner and MREC creatives could render blank on the CloudX renderer** — Creatives could fail on first load and after refresh, surfacing as blank impressions. They now render correctly.
- **HTML rewarded creatives were rejected on the CloudX renderer** — The renderer accepted only VAST rewarded creatives, so HTML rewarded ads failed to load. HTML rewarded creatives now render.

### Removed
- **Internal headers removed from the `CloudXCore.h` umbrella** — Internal implementation headers were removed from the umbrella; none was linkable, so no integration is affected. Report revenue through `reportRevenueData(_:)` and the public revenue types.

---

## Google Waterfall adapter 13.6.0.1 - 2026-07-21

### Fixed
- **Prefetched Google ads could be shown after they expired** — Prefetched fills now expire and refresh in the background before going stale, preventing blank renders. Install: `pod 'CloudXGoogleWaterfallAdapter', '~> 13.6.0.1'`. Requires `CloudXCore >= 3.5.0`.

---

## Off-line adapter releases (-core34) - 2026-07-16

Off-line builds of three adapters for publishers still on `CloudXCore` 3.4.x. Each works with `CloudXCore` 3.4.5 or 3.4.6 and is **not** compatible with `CloudXCore` 3.5.x.

- **Google Waterfall** — `pod 'CloudXGoogleWaterfallAdapter', '13.0.0.0-core34'`. Backed by Google Mobile Ads SDK 13.0.0. Requires `CloudXCore >= 3.4.6, < 3.5` (works with 3.4.6, not 3.5.x).
- **Unity Ads** — `pod 'CloudXUnityAdsAdapter', '4.16.5.0-core34'`. Backed by UnityAds 4.16.5. Requires `CloudXCore >= 3.4.5, < 3.5` (works with 3.4.5/3.4.6, not 3.5.x). Reward is granted on completed ad watch; UnityAds 4.16.5 provides no ad-expiry callback, so expired creatives are not signaled.
- **Moloco** — `pod 'CloudXMolocoAdapter', '4.3.0.0-core34'`. Backed by MolocoSDKiOS 4.3.0. Requires `CloudXCore >= 3.4.5, < 3.5` (works with 3.4.5/3.4.6, not 3.5.x).

---

## MobileFuse adapter 1.11.0.0 - 2026-07-08

### Added
- **MobileFuse adapter** — New `CloudXMobileFuseAdapter` serving Banner, MREC, Interstitial, and Rewarded. Install: `pod 'CloudXMobileFuseAdapter', '~> 1.11.0.0'`. Backed by MobileFuse SDK 1.11.0; requires `CloudXCore >= 3.5.0`.

---

## [3.5.0] - 2026-07-07

Adapters now version independently of `CloudXCore`. Each adapter pod uses `<network-sdk-version>.<adapter-revision>` (e.g. `pod 'CloudXVungleAdapter', '~> 7.7.4.0'`) and is tied to one exact network SDK version per release. `CloudXCore` continues on SDK semver (`pod 'CloudXCore', '~> 3.5'`).

### Breaking Changes
- **Adapter pods no longer share the `CloudXCore` version.** Existing pins on the old unified line (`~> 3.4`, `~> 3.x`) will not resolve new adapter releases. Update each adapter pin independently, for example `pod 'CloudXMintegralAdapter', '~> 8.1.5.0'`.
- **`CloudXMagniteAdapterV2` replaces `CloudXMagniteAdapter` for independent versioning.** Install `pod 'CloudXMagniteAdapterV2', '~> 1.0.0.0'` to move to the new version line; the legacy pod remains on the old line. No source changes — the import name is unchanged.
- **`CloudXRenderer` is no longer a separate pod.** Its functionality is built into `CloudXCore`; remove any direct `CloudXRenderer` dependency from your Podfile.

### Added
- **App Open ad format** — New `CLXAppOpen` ad class for full-screen ads shown while your app loads or returns to the foreground. Create with `createAppOpen(adUnitId:)`. Supported on the Google Waterfall, Mintegral, Pangle, and Vungle adapters.
- **VAST video interstitials and rewarded on the CloudX renderer** — The CloudX renderer now serves VAST video interstitial and rewarded creatives, with Open Measurement (OMID) video measurement. Rollout is controlled server-side; no integration change is required.
- **HTML rewarded on the CloudX renderer** — HTML rewarded creatives now render through the CloudX renderer, completing the fullscreen HTML support introduced for interstitials in 3.4.5. Server-side rollout; no integration change required.
- **Native ads on Digital Turbine, Mintegral, Pangle, Verve, and Google Waterfall** — These adapters now serve Native creatives, standalone and native-in-banner / native-in-MREC.
- **Google Waterfall — Interstitial and Rewarded** — `CloudXGoogleWaterfallAdapter` now serves fullscreen Interstitial and Rewarded creatives, in addition to Banner, MREC, Native, and App Open.
- **In-app App Store sheet for install-ad clickthroughs** — Tapping an install-campaign ad now opens an in-app App Store product sheet instead of leaving your app, for CloudX-rendered creatives that declare the advertised app.
- **Fullscreen HTML interstitial clickthrough** — Fullscreen HTML interstitials rendered by the CloudX renderer now navigate on tap.
- **`CloudXMagniteAdapterV2` 1.0.0.1** — the new independent-versioned Magnite pod. Install: `pod 'CloudXMagniteAdapterV2', '~> 1.0.0.0'`. Backed by MagniteSDK 1.0.0.

### Changed — Adapter releases
- **Vungle** `CloudXVungleAdapter` → `~> 7.7.4.0` (VungleAds 7.7.4).
- **Mintegral** `CloudXMintegralAdapter` → `~> 8.1.5.0` (MintegralAdSDK 8.1.5).
- **Unity Ads** `CloudXUnityAdsAdapter` → `~> 4.19.0.0` (UnityAds 4.19.0).
- **Verve** `CloudXVerveAdapter` → `~> 3.9.0.0` (HyBid 3.9.0).
- **Digital Turbine** `CloudXDigitalTurbineAdapter` → `~> 8.4.8.0` (Fyber Marketplace SDK 8.4.8).
- **Google Waterfall** `CloudXGoogleWaterfallAdapter` → `~> 13.6.0.0` (Google Mobile Ads SDK 13.6.0 — a major-version upgrade from 12.x).
- **InMobi** `CloudXInMobiAdapter` → `~> 11.3.0.0` (InMobiSDK 11.3.0).
- **Meta** `CloudXMetaAdapter` → `~> 6.21.1.0` (FBAudienceNetwork 6.21.1).
- **Moloco** `CloudXMolocoAdapter` → `~> 4.8.0.0` (MolocoSDKiOS 4.8.0).
- **Pangle** `CloudXPangleAdapter` → `~> 7.9.1.3.0` (Ads-Global 7.9.1.3).

### Fixed
- **Some bidders were not billed for certain banner impressions** — Native ads rendered in a banner slot (native-in-banner) could be counted without the bidder billing notice, so the bidder was never billed. Impressions are now billed correctly in all cases.
- **Native ads in a banner or MREC slot could report their impression too early** — A native ad in a banner or MREC slot could fire its impression before the ad view was actually visible, especially when preloading off-screen. Impressions now report at the correct time.
- **Stuck fullscreen ad after a rendering crash** — If the web content behind a fullscreen ad crashed after the ad loaded, the user could be left on a stuck fullscreen. The ad now closes automatically and delivers the close callback.
- **Native ads in banner slots could miss impressions with compact layouts** — Fixed an issue where a native ad rendered in a banner slot with the compact template could display without registering an impression.

### Removed
- **`CloudXRenderer` standalone pod** — merged into `CloudXCore`. See Breaking Changes above.

---

## [3.4.6] - 2026-06-29

### Changed
- **`CloudXMolocoAdapter` now supports the full MolocoSDK 4.x line** — The `MolocoSDKiOS` requirement was widened from `~> 4.6.0` to `>= 4.6.0, < 5.0`, so you can adopt newer 4.x Moloco SDK releases. This resolves a CocoaPods dependency conflict that could block integration.

### Fixed
- **Rare crash when an ad finished loading** — Fixed a rare crash that could occur when a banner or fullscreen (interstitial / rewarded) ad finished loading. Affected ads now load and report their result reliably.
- **Duplicate banner impressions after a no-fill refresh** — A banner whose auto-refresh returned no bid could re-display the previous creative and count extra impressions. A no-bid refresh now shows nothing and reports no impression.

---

## [3.4.5] - 2026-06-12

### Added
- **InMobi native ads** — `CloudXInMobiAdapter` now serves Native creatives, both standalone (via `CLXNativeAdLoader`) and native-in-banner / native-in-MREC. Requires `InMobiSDK >= 11.2.0` (the adapter's minimum was raised from `11.0.0`).
- **Vungle standalone native ads** — `CloudXVungleAdapter` now serves standalone Native creatives via `CLXNativeAdLoader` (native-in-banner / native-in-MREC was already supported).
- **HTML interstitials on the CloudX renderer** — The CloudX renderer now supports fullscreen HTML interstitial creatives with MRAID 3.0, alongside the existing HTML banner / MREC support. Rollout is controlled server-side; no integration change is required.

### Changed
- **Slow ad network SDKs no longer delay CloudX SDK initialization** — A slow network SDK no longer blocks init; CloudX completes without it and the network joins later auctions once ready. Networks not yet initialized are excluded from auctions they cannot serve.

### Fixed
- **Digital Turbine adapter no longer conflicts with another mediation SDK initializing the Fyber SDK** — If another mediation SDK initializes the shared Fyber SDK first, the CloudX adapter now defers instead of re-initializing. For smooth startup, initialize the other SDK first, then CloudX.
- **Some valid HTML banner creatives were rejected by the renderer** — Fixed an issue where HTML banner / MREC creatives containing failed tracker pixels (e.g. some Media.net creatives) were misclassified as broken and not displayed. These creatives now render normally.
- **Native ad reliability improvements on Meta and Moloco** — Meta native ads now validate the loaded ad and register all asset views for impression and click tracking, not just the CTA. Moloco native ads are no longer delivered when the underlying ad is not renderable.

### Removed
- **Adapter-integration APIs** — Removed `clx_isFlexibleSize`, `+isInitialized`, and per-instance `sdkVersion` from the adapter-facing surface. These had no function for app integrations; standard publisher integrations are unaffected.

---

## [3.4.4] - 2026-06-02

### Fixed
- **Digital Turbine adapter failed to link on Fyber Marketplace SDK below 8.4.0** — The adapter binary failed to link on a Fyber SDK below `8.4.0`. It now links across the full `8.x` line — Banner, MREC, Interstitial, and Rewarded work on Fyber `8.0.0`+; native fill remains on `8.4.0`+.
- **Google Waterfall — occasional lost fills on slow mediation responses** — A Google Waterfall ad could be discarded when its mediation cascade responded slowly, even though it ultimately filled. Slow-but-successful responses are now delivered, improving fill reliability.

---

## [3.4.3] - 2026-06-01

### Added
- **Pangle Adapter** — New `CloudXPangleAdapter` supporting Banner/MREC, Interstitial, and Rewarded ad formats. Install via CocoaPods (`pod 'CloudXPangleAdapter', '~> 3.4.3'`). Backed by the Pangle (ByteDance) SDK `Ads-Global ~> 7.9.0`.

### Changed
- **DigitalTurbine adapter — broader Fyber Marketplace SDK compatibility** — `CloudXDigitalTurbineAdapter` now accepts `Fyber_Marketplace_SDK` from `8.0.0` (previously `>= 8.4.0`). Banner, MREC, Interstitial, and Rewarded work across the full 8.x line; native fill remains on Fyber SDK 8.4.0+.

### Fixed
- **App Store submission rejection caused by the `itms-services` URL scheme** — Some publishers received an App Store static-analysis rejection because the SDK binary contained the `itms-services` scheme. The scheme has been removed; legitimate store redirect creatives still resolve normally.
- **SDK initialization could fail for some accounts** — Fixed an issue where SDK initialization could fail for publisher accounts that have no organization identifier. Initialization now completes normally for these accounts.

---

## [3.4.2] - 2026-05-29

### Added
- **Google Waterfall Adapter** — New `CloudXGoogleWaterfallAdapter` supporting Banner (320×50) and MREC (300×250). Install: `pod 'CloudXGoogleWaterfallAdapter', '~> 3.4.2'` or SPM. Backed by `Google-Mobile-Ads-SDK 12.14.0`; requires a `GADApplicationIdentifier` in your Info.plist.

---

## [3.4.1] - 2026-05-27

### Added
- **Digital Turbine Adapter** — New `CloudXDigitalTurbineAdapter` supporting Banner, MREC, Interstitial, Rewarded, and Native ad formats. Install: `pod 'CloudXDigitalTurbineAdapter', '~> 3.4.1'`. Backed by `Fyber_Marketplace_SDK >= 8.4.0, < 9.0`.

### Fixed
- **Duplicate `didLoadAd` / `didShowAd` callbacks on banner refresh** — When a partner adapter SDK fired its load or impression callback more than once, publishers could receive duplicates. The first callback is now canonical and re-fires are dropped, so one load and one impression emit per ad.

---

## [3.4.0] - 2026-05-22

### Added
- **Verve Adapter** — New `CloudXVerveAdapter` (Banner, MREC, Interstitial, Rewarded, Native). Install: `pod 'CloudXVerveAdapter', '~> 3.4.0'`. Backed by HyBid 3.8.0.
- **Moloco Adapter** — New `CloudXMolocoAdapter` (Banner, MREC, Interstitial, Rewarded, Native). Install: `pod 'CloudXMolocoAdapter', '~> 3.4.0'`. Backed by MolocoSDKiOS `~> 4.6.0`.
- **Non-SDK CloudX-rendered HTML banner and MREC with MRAID 3.0** — HTML banner and MREC creatives can now be served through the CloudX renderer, with MRAID 3.0 support.
- **Native-in-banner and native-in-MREC support** — Native creatives can be served into banner or MREC slots on Meta, Vungle, and Moloco.
- **Per-request extras across all ad-format APIs** — New `setExtraParameter:value:` API on `CLXBanner` / `CLXBannerAdView`, `CLXFullscreenAd`, and `CLXNativeAdLoader` attaches per-request metadata to bid requests, including reserved `minFloor` and `minFloors` floor keys.
- **`CLXAd.adValues` property** — New read-only `NSDictionary<NSString *, NSString *>` exposing SDK-defined loaded-ad metadata. Values may be absent depending on ad format and network.

### Changed
- **UnityAds adapter version range** — Widened to accept Unity Ads 4.x patch releases (`>= 4.17.0`, `< 5.0`) so publishers can adopt newer Unity Ads SDK fixes without waiting for an adapter release.
- **Publisher delegate main-queue threading is now documented contract** — All `CLXAdDelegate` and `CLXAdRevenueDelegate` callbacks deliver on the main queue and may fire inline relative to the SDK call that triggered them. No runtime change; re-entrant delegate implementations are unaffected.

### Fixed
- **Native ad memory leak during long sessions** — Long-lived publisher integrations that load many native ads no longer accumulate retained observers across native ad refresh cycles.

---

## [3.3.0-beta] - 2026-05-11

### Added
- **Per-request bid floor controls** — Added support for setting bid floors per ad request, including native ad requests.

### Changed
- **Improved ad lifecycle reliability** — Improved callback delivery during fast reloads, ad dismissals, and adapter teardown. This reduces rare cases where display, close, reward, or revenue callbacks could arrive late or be missed.
- **Improved analytics attribution** — Improved impression, click, and win/loss attribution consistency across the full ad lifecycle.
- **Improved renderer routing** — Improved CloudX-rendered creative routing based on the returned creative type.

### Fixed
- **Impression/click analytics replay** — Improved persistence and retry behavior for impression and click analytics without changing existing metrics behavior.
- **Fresh-install persistence reliability** — Fixed an issue where local persistence could fail to initialize correctly on a fresh app install or clean simulator.

---

## [3.2.0] - 2026-04-22

### Added
- **Magnite Adapter** — New `CloudXMagniteAdapter` (Banner, MREC, Interstitial, Rewarded). Install: `pod 'CloudXMagniteAdapter', '~> 3.2.0'`.
- **Richer dashboard telemetry** — Full telemetry overhaul. More robust event capture, new events, and increased observability.

---

## [3.1.0] - 2026-04-16

### Added
- **Meta Reels & Native Ads** — Meta Reels (9:16 vertical video) and other Meta native ad formats are now supported via `CLXPublisherNative`. This release supports Meta native ads only; additional bidder support is coming in a future release.
- **Per-Adapter Initialization Timeout** — SDK initialization now supports per-adapter timeouts for more predictable startup behavior.

### Fixed
- **Xcode 26 Compatibility** — Resolved a build warning when compiling with Xcode 26.

---

## [2.2.9] - 2026-04-09

### Fixed
- **Unity Ads Adapter** — Fixed initialization, privacy consent forwarding, rewarded callbacks, and bid token error handling for improved reliability across regions.

---

## [2.2.8] - 2026-04-03

### Fixed
- **Crash Fix** — Fixed a crash that could occur during concurrent ad event tracking on background threads

---

## [2.2.7] - 2026-04-01

### Fixed
- **Deferred Banner Display** — Fixed an issue where banners loaded before being added to the view hierarchy would fail to render when attached later. The load-then-show pattern now works correctly.

---

## [2.2.6] - 2026-03-30

### Added
- **Privacy Consent for Unity Ads** — Unity Ads adapter now supports GDPR and CCPA privacy consent forwarding
- **`isAdReady` Support** — Fullscreen ad adapters now support `isAdReady` for reliably querying ad availability before calling show

### Fixed
- **Banner Visibility Accuracy** — Fixed an issue where setting `banner.hidden = YES` did not pause ad refresh. Hidden banners could continue loading ads without being impression-eligible, potentially impacting CPMs.
- **Improved Dependency Compatibility** — Widened third-party SDK version constraints (VungleAds, FBAudienceNetwork, InMobiSDK) to prevent CocoaPods dependency conflicts when integrating alongside other mediation SDKs
- **Fullscreen Ad Reliability** — Fixed an issue where ad lifecycle callbacks could be silently lost in rare scenarios
- **iOS 16 Crash Fix** — Fixed a crash on iOS 16 devices related to session tracking

---

## [2.2.4] - 2026-03-26

### Changed
- **Server-Driven Location Controls** — Location coordinate sharing in bid requests is now controlled via the CloudX dashboard (account-scoped). No SDK code changes required for publishers.
- **Improved Bid Request Data** — Content language is now included in bid requests for improved ad targeting

---

## [2.2.3] - 2026-03-19

### Added
- **Unity Ads Adapter** — Unity Ads adapter now available for banner, interstitial, and rewarded ads

### Fixed
- **Unity Ads Initialization** — Fixed an issue where the Unity Ads adapter could fail to initialize correctly in some configurations

---

## [2.2.2] - 2026-03-16

### Added
- **Manual Privacy API** — New `setHasUserConsent:` and `setDoNotSell:` methods for publisher-controlled privacy consent
- **Mintegral Adapter** — Mintegral adapter now available as a standard release

### Fixed
- **Improved Error Visibility** — Increased error visibility for no-bid scenarios, making it easier to diagnose fill rate issues
- **Fullscreen Ad Loading** — Fixed an issue where loading a fullscreen ad while another was showing could silently fail
- **Fullscreen Failure Callbacks** — Fixed missing ad unit ID in fullscreen ad failure callbacks
- **Renderer Impression Tracking** — Fixed viewability tracking accuracy in CloudX Renderer

### Changed
- **Mintegral SDK** — Upgraded from 8.0.7 to 8.0.8

---

## [2.2.1-beta] - 2026-03-05

### Changed
- Internal improvements and stability enhancements

---

## [2.2.0-beta] - 2026-02-25

### Added
- **Adapter Init Error Tracking** - SDK now sends error events when adapter initialization fails
- **Win/Loss Payload Parity** - Aligned iOS win/loss notification payloads with Android

### Fixed
- **Duplicate didHideAd Callback** - Fixed fullscreen ads firing didHideAd twice on close
- **Adapter Code Resolution** - Fixed adaptercode resolution for SDK >= 2.1 after SSP ext.cloudx migration
- **Thread Safety** - Fixed thread safety crash in bid token dictionary construction
- **Double Revenue Callback** - Fixed CloudX renderer test rewarded ads firing revenue callback twice
- **Silent Failures** - Audited and fixed silent failures across core SDK
- **Adapter Creation Errors** - Real adapter creation errors now propagate through bid waterfall

### Deprecated
- `createBanner(adUnitId:viewController:)` — use `createBanner(adUnitId:)` instead. The SDK now resolves the presenting view controller automatically.
- `createMREC(adUnitId:viewController:)` — use `createMREC(adUnitId:)` instead. The SDK now resolves the presenting view controller automatically.

### Changed
- **JIT ViewController Resolution** - Banner/MREC ads now resolve the presenting view controller at use time instead of storing a weak reference
- **Removed Fullscreen Force-Close Timer** - Removed the timer-based force-close mechanism for fullscreen ads
- **Adapter Rewrites** - InMobi, Vungle, and Mintegral adapters fully rewritten
- **Removed Dead Code** - Cleaned up dead database code, endpoint config, A/B test code, and non-deterministic tests

---

## [2.1.0-beta] - 2026-02-10

### Fixed
- Fixed adapter xcframework builds failing with "duplicate interface definition" when CloudXCore is a dynamic framework dependency (added SKIP_INSTALL=YES to CloudXCore podspec)

### Changed
- Removed dead ENABLE_BITCODE=NO settings from all adapter Podfiles and build scripts (bitcode was removed by Apple in Xcode 14)

---

## [2.0.0] - 2026-02-04

This release replaces placement names with **Ad Unit IDs** from the CloudX dashboard. Update your `createBannerWithAdUnitId:`, `createMRECWithAdUnitId:`, `createInterstitialWithAdUnitId:`, and `createRewardedWithAdUnitId:` calls to use the ad unit ID instead of a placement name.

### Added
- Rewarded ads with `createRewardedWithAdUnitId:delegate:` and `CLXRewardedDelegate`
- InMobi adapter (SDK 11.1) with support for banner, MREC, interstitial, and rewarded ads
- `CLXAd.networkPlacement` property for network-specific placement ID

### Breaking Changes
- Renamed `placement` parameter to `adUnitId` in `createBannerWithAdUnitId:`, `createMRECWithAdUnitId:`, `createInterstitialWithAdUnitId:`, `createRewardedWithAdUnitId:`
- Renamed `CLXAd.placement` to `adUnitId`
- Renamed `CLXAd.bidderName` to `networkName`
- Renamed `CLXErrorCodeInvalidPlacement` to `CLXErrorCodeInvalidAdUnit`
- Changed `bannerAdView:didFailWithError:` to include ad unit ID in error
- Removed `testMode` parameter from `initializeSDKWithAppKey:completion:` - test mode is now server-controlled via dashboard

### Changed
- Meta Audience Network SDK updated from 6.17.0 to 6.21.0
- Vungle SDK updated from 7.4.2 to 7.6.0

### Fixed
- Fixed IFA (Identifier for Advertisers) collection
- Fixed country/geo-targeting data collection

---

## [1.3.0] - 2025-12-14

### Added
- **Banner Refresh Retry** - Banners now automatically retry loading after failure when hidden

### Fixed
- **App Extension Compatibility** - SDK now works correctly in App Extensions (no UIApplication calls)
- **Rewarded Delegate Callbacks** - Fixed callback ordering bug
- **Symbol Collisions** - All category methods now prefixed with `clx_` to prevent conflicts

### Changed
- **CloudXCore now distributed as Dynamic Framework** - Enables crash symbolication for SDK issues

---

## [1.2.1] - 2025-12-04

### Added
- **Visual Debugger Button** - New debugging tool for development and QA
- **High-ROI Key-Value Targeting Examples** - Enhanced demo apps with targeting signal examples

### Fixed
- Corrected vendored_frameworks paths in podspecs

---

## [1.2.0] - 2025-11-26

### 🚀 First Official Release

Initial release of the CloudX iOS SDK with support for banner, MREC, and interstitial ads.
