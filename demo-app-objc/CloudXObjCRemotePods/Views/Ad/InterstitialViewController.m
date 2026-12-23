#import "InterstitialViewController.h"
#import <CloudXCore/CloudXCore.h>
#import "DemoAppLogger.h"
#import "CLXDemoConfigManager.h"
#import "UserDefaultsSettings.h"
#import "NSError+DemoDescription.h"

@interface InterstitialViewController ()
@property (nonatomic, strong) CLXInterstitial *interstitialAd;
@property (nonatomic, assign) BOOL showAdWhenLoaded;
@property (nonatomic, strong) UserDefaultsSettings *settings;
/** The ad unit `interstitialAd` was created for, so a Settings change gets a new ad object. */
@property (nonatomic, copy) NSString *heldAdUnitId;
/** YES while the current load is the automatic one after a show, which fails without an alert. */
@property (nonatomic, assign) BOOL loadStartedAutomatically;
@end

@implementation InterstitialViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.settings = [UserDefaultsSettings sharedSettings];
    
    // Create a vertical stack for buttons
    UIStackView *buttonStack = [[UIStackView alloc] init];
    buttonStack.axis = UILayoutConstraintAxisVertical;
    buttonStack.spacing = 16;
    buttonStack.alignment = UIStackViewAlignmentCenter;
    buttonStack.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:buttonStack];
    
    // Load Interstitial button
    UIButton *loadButton = [UIButton buttonWithType:UIButtonTypeSystem];
    [loadButton setTitle:@"Load Interstitial" forState:UIControlStateNormal];
    [loadButton addTarget:self action:@selector(loadInterstitialAd) forControlEvents:UIControlEventTouchUpInside];
    loadButton.backgroundColor = [UIColor systemGreenColor];
    [loadButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    loadButton.titleLabel.font = [UIFont boldSystemFontOfSize:16];
    loadButton.layer.cornerRadius = 8;
    loadButton.translatesAutoresizingMaskIntoConstraints = NO;
    [buttonStack addArrangedSubview:loadButton];
    
    // Show Interstitial button
    UIButton *showButton = [UIButton buttonWithType:UIButtonTypeSystem];
    [showButton setTitle:@"Show Interstitial" forState:UIControlStateNormal];
    [showButton addTarget:self action:@selector(showInterstitialAd) forControlEvents:UIControlEventTouchUpInside];
    showButton.backgroundColor = [UIColor systemBlueColor];
    [showButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    showButton.titleLabel.font = [UIFont boldSystemFontOfSize:16];
    showButton.layer.cornerRadius = 8;
    showButton.translatesAutoresizingMaskIntoConstraints = NO;
    [buttonStack addArrangedSubview:showButton];
    
    // Button constraints
    [NSLayoutConstraint activateConstraints:@[
        [buttonStack.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [buttonStack.topAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.topAnchor constant:100],
        [loadButton.widthAnchor constraintEqualToConstant:200],
        [loadButton.heightAnchor constraintEqualToConstant:44],
        [showButton.widthAnchor constraintEqualToConstant:200],
        [showButton.heightAnchor constraintEqualToConstant:44]
    ]];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    // No auto-loading - user must press Load Interstitial button
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (NSString *)adUnitId {
    return [[CLXDemoConfigManager sharedManager] currentConfig].interstitialAdUnitId;
}

/** The ad unit to load: the Settings override when set, else the config one. */
- (NSString *)effectiveAdUnitId {
    NSString *settingsAdUnitId = self.settings.interstitialAdUnitId;
    return settingsAdUnitId.length > 0 ? settingsAdUnitId : [self adUnitId];
}

- (void)loadInterstitialAd {
    self.receivedCallbacks = AdCallbackEventNone;
    if (self.isLoading) {
        [self showAlertWithTitle:@"Info" message:@"Interstitial is already loading."];
        return;
    }

    // A ready ad for a different ad unit than Settings now names is replaced by the load below.
    if (self.interstitialAd.isReady && [self.heldAdUnitId isEqualToString:[self effectiveAdUnitId]]) {
        [self showAlertWithTitle:@"Info" message:@"Interstitial already loaded. Use Show Interstitial to display it."];
        return;
    }
    
    self.loadStartedAutomatically = NO;
    [self loadInterstitial];
}

- (void)loadInterstitial {

    if (self.isLoading) {
        return;
    }

    self.isLoading = YES;
    [self updateStatusUIWithState:AdStateLoading];

    [self ensureInterstitialAdForAdUnitId:[self effectiveAdUnitId]];
    
    if (self.interstitialAd) {
        [self.interstitialAd load];
    } else {
        self.isLoading = NO;
        [self updateStatusUIWithState:AdStateNoAd];
        [self showAlertWithTitle:@"Error" message:@"Failed to create interstitial."];
    }
}

/**
 * Keeps the screen's one interstitial for as long as its ad unit stays the same, so every load
 * after the first reuses it. Only a different ad unit from Settings destroys it and creates a
 * new one.
 */
- (void)ensureInterstitialAdForAdUnitId:(NSString *)adUnitId {
    if (self.interstitialAd && [self.heldAdUnitId isEqualToString:adUnitId]) {
        return;
    }
    [self.interstitialAd destroy];
    self.interstitialAd = [[CloudXCore shared] createInterstitialWithAdUnitId:adUnitId];
    self.interstitialAd.delegate = self;
    self.interstitialAd.revenueDelegate = self;
    self.heldAdUnitId = self.interstitialAd ? adUnitId : nil;
}

/** Loads the next ad on the same object after the shown one is hidden or fails to show. */
- (void)reloadAfterShow {
    self.loadStartedAutomatically = YES;
    [self loadInterstitial];
}


- (void)showInterstitialAd {
    
    if (!self.interstitialAd) {
        [self showAlertWithTitle:@"Error" message:@"No interstitial loaded. Please load an interstitial first."];
        return;
    }
    
    if (self.isLoading) {
        [self showAlertWithTitle:@"Info" message:@"Interstitial is still loading. Please wait."];
        return;
    }
    
    if (self.interstitialAd.isReady) {
        [self.interstitialAd showFromViewController:self
                                          placement:@"demo_interstitial"
                                         customData:@"level:5,coins:100"];
    } else {
        [self showAlertWithTitle:@"Error" message:@"Interstitial is not ready. Please try loading again."];
    }
}

/** Destroys and drops the ad, so the next load starts fresh. Our QA automation calls it between loads. */
- (void)resetAdState {
    [self.interstitialAd destroy];
    self.interstitialAd = nil;
    self.heldAdUnitId = nil;
    self.loadStartedAutomatically = NO;
    self.isLoading = NO;
    self.showAdWhenLoaded = NO;
    self.receivedCallbacks = AdCallbackEventNone;
    [self updateStatusUIWithState:AdStateNoAd];
}

#pragma mark - CLXInterstitialDelegate

- (void)didLoadAd:(CLXAd *)ad {
    [[DemoAppLogger sharedInstance] logAdEvent:@"✅ Interstitial didLoadAd" ad:ad];
    self.isLoading = NO;
    self.loadStartedAutomatically = NO;
    [self updateStatusUIWithState:AdStateReady];
}

- (void)didFailToLoadAd:(NSString *)adUnitId error:(CLXError *)error {
    [[DemoAppLogger sharedInstance] logMessage:[NSString stringWithFormat:@"❌ Interstitial failed to load (%@) - Error: %@", adUnitId, error ? error.localizedDescription : @"Unknown error"]];
    self.isLoading = NO;
    [self updateStatusUIWithState:AdStateNoAd];
    
    // A failed automatic reload after a show only logs: nobody pressed Load.
    BOOL automatic = self.loadStartedAutomatically;
    self.loadStartedAutomatically = NO;
    if (automatic) {
        return;
    }
    dispatch_async(dispatch_get_main_queue(), ^{
        NSString *errorMessage = error ? [error detailedDemoDescription] : @"Unknown error occurred";
        [self showAlertWithTitle:@"Interstitial Ad Load Failed" message:errorMessage];
    });
}

- (void)didDisplayAd:(CLXAd *)ad {
    self.receivedCallbacks |= AdCallbackEventDisplayed;
    [[DemoAppLogger sharedInstance] logAdEvent:@"👀 Interstitial didDisplayAd" ad:ad];
}

- (void)didFailToDisplayAd:(CLXAd *)ad error:(CLXError *)error {
    [[DemoAppLogger sharedInstance] logAdEvent:@"❌ Interstitial didFailToDisplayAd" ad:ad];
    [self updateStatusUIWithState:AdStateNoAd];
    
    dispatch_async(dispatch_get_main_queue(), ^{
        NSString *errorMessage = error ? [error detailedDemoDescription] : @"Unknown error occurred";
        [self showAlertWithTitle:@"Interstitial Ad Show Failed" message:errorMessage];
        [self reloadAfterShow];
    });
}

- (void)didHideAd:(CLXAd *)ad {
    self.receivedCallbacks |= AdCallbackEventHidden;
    [[DemoAppLogger sharedInstance] logAdEvent:@"🔚 Interstitial didHideAd" ad:ad];
    
    self.showAdWhenLoaded = NO;
    [self updateStatusUIWithState:AdStateNoAd];
    [self reloadAfterShow];
}

- (void)didClickAd:(CLXAd *)ad {
    self.receivedCallbacks |= AdCallbackEventClicked;
    [[DemoAppLogger sharedInstance] logAdEvent:@"👆 Interstitial didClickAd" ad:ad];
}

- (void)didPayRevenueForAd:(CLXAd *)ad {
    self.receivedCallbacks |= AdCallbackEventRevenueReceived;
    [[DemoAppLogger sharedInstance] logAdEvent:@"💰 Interstitial didPayRevenue" ad:ad];
}

@end 
