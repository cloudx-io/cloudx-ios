#import "RewardedViewController.h"
#import <CloudXCore/CloudXCore.h>
#import "DemoAppLogger.h"
#import "CLXDemoConfigManager.h"
#import "UserDefaultsSettings.h"
#import "NSError+DemoDescription.h"

@interface RewardedViewController ()
@property (nonatomic, strong) CLXRewarded *rewardedAd;
@property (nonatomic, strong) UserDefaultsSettings *settings;
/** The ad unit `rewardedAd` was created for, so a Settings change gets a new ad object. */
@property (nonatomic, copy) NSString *heldAdUnitId;
/** YES while the current load is the automatic one after a show, which fails without an alert. */
@property (nonatomic, assign) BOOL loadStartedAutomatically;
@end

@implementation RewardedViewController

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
    
    // Load Rewarded button
    UIButton *loadButton = [UIButton buttonWithType:UIButtonTypeSystem];
    [loadButton setTitle:@"Load Rewarded" forState:UIControlStateNormal];
    [loadButton addTarget:self action:@selector(loadRewardedAd) forControlEvents:UIControlEventTouchUpInside];
    loadButton.backgroundColor = [UIColor systemGreenColor];
    [loadButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    loadButton.titleLabel.font = [UIFont boldSystemFontOfSize:16];
    loadButton.layer.cornerRadius = 8;
    loadButton.translatesAutoresizingMaskIntoConstraints = NO;
    [buttonStack addArrangedSubview:loadButton];
    
    // Show Rewarded button
    UIButton *showButton = [UIButton buttonWithType:UIButtonTypeSystem];
    [showButton setTitle:@"Show Rewarded" forState:UIControlStateNormal];
    [showButton addTarget:self action:@selector(showRewardedAd) forControlEvents:UIControlEventTouchUpInside];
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
    // No auto-loading - user must press Load Rewarded button
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (NSString *)adUnitId {
    return [[CLXDemoConfigManager sharedManager] currentConfig].rewardedAdUnitId;
}

/** The ad unit to load: the Settings override when set, else the config one. */
- (NSString *)effectiveAdUnitId {
    NSString *settingsAdUnitId = self.settings.rewardedAdUnitId;
    return settingsAdUnitId.length > 0 ? settingsAdUnitId : [self adUnitId];
}

- (void)loadRewardedAd {
    self.receivedCallbacks = AdCallbackEventNone;
    if (self.isLoading) {
        [self showAlertWithTitle:@"Info" message:@"Rewarded ad is already loading."];
        return;
    }

    // A ready ad for a different ad unit than Settings now names is replaced by the load below.
    if (self.rewardedAd.isReady && [self.heldAdUnitId isEqualToString:[self effectiveAdUnitId]]) {
        [self showAlertWithTitle:@"Info" message:@"Rewarded ad already loaded. Use Show Rewarded to display it."];
        return;
    }
    
    self.loadStartedAutomatically = NO;
    [self loadRewarded];
}

- (void)loadRewarded {
    if (self.isLoading) {
        return;
    }

    self.isLoading = YES;
    [self updateStatusUIWithState:AdStateLoading];

    [self ensureRewardedAdForAdUnitId:[self effectiveAdUnitId]];
    
    if (self.rewardedAd) {
        [self.rewardedAd load];
    } else {
        self.isLoading = NO;
        [self updateStatusUIWithState:AdStateNoAd];
        [self showAlertWithTitle:@"Error" message:@"Failed to create rewarded ad."];
    }
}

/**
 * Keeps the screen's one rewarded ad for as long as its ad unit stays the same, so every load
 * after the first reuses it. Only a different ad unit from Settings destroys it and creates a
 * new one.
 */
- (void)ensureRewardedAdForAdUnitId:(NSString *)adUnitId {
    if (self.rewardedAd && [self.heldAdUnitId isEqualToString:adUnitId]) {
        return;
    }
    [self.rewardedAd destroy];
    self.rewardedAd = [[CloudXCore shared] createRewardedWithAdUnitId:adUnitId];
    self.rewardedAd.delegate = self;
    self.rewardedAd.revenueDelegate = self;
    self.heldAdUnitId = self.rewardedAd ? adUnitId : nil;
}

/** Loads the next ad on the same object after the shown one is hidden or fails to show. */
- (void)reloadAfterShow {
    self.loadStartedAutomatically = YES;
    [self loadRewarded];
}

- (void)showRewardedAd {
    if (self.isLoading) {
        return;
    }
    
    // If ad is ready, show it immediately
    if (self.rewardedAd && self.rewardedAd.isReady) {
        [self.rewardedAd showFromViewController:self
                                      placement:@"demo_rewarded"
                                     customData:@"level:10,bonus:true"];
        return;
    }
    
    self.loadStartedAutomatically = NO;
    [self loadRewarded];
}

#pragma mark - CLXRewardedDelegate

- (void)didLoadAd:(CLXAd *)ad {
    [[DemoAppLogger sharedInstance] logAdEvent:@"✅ Rewarded didLoadAd" ad:ad];
    self.isLoading = NO;
    self.loadStartedAutomatically = NO;
    [self updateStatusUIWithState:AdStateReady];
    // Do NOT show the ad here!
}

- (void)didFailToLoadAd:(NSString *)adUnitId error:(CLXError *)error {
    [[DemoAppLogger sharedInstance] logMessage:[NSString stringWithFormat:@"❌ Rewarded failed to load (%@) - Error: %@", adUnitId, error.localizedDescription]];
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
        [self showAlertWithTitle:@"Rewarded Ad Load Failed" message:errorMessage];
    });
}

- (void)didDisplayAd:(CLXAd *)ad {
    self.receivedCallbacks |= AdCallbackEventDisplayed;
    [[DemoAppLogger sharedInstance] logAdEvent:@"👀 Rewarded didDisplayAd" ad:ad];
}

- (void)didFailToDisplayAd:(CLXAd *)ad error:(CLXError *)error {
    [[DemoAppLogger sharedInstance] logAdEvent:@"❌ Rewarded didFailToDisplayAd" ad:ad];
    [self updateStatusUIWithState:AdStateNoAd];
    
    dispatch_async(dispatch_get_main_queue(), ^{
        NSString *errorMessage = error ? [error detailedDemoDescription] : @"Unknown error occurred";
        [self showAlertWithTitle:@"Rewarded Ad Show Failed" message:errorMessage];
        [self reloadAfterShow];
    });
}

- (void)didHideAd:(CLXAd *)ad {
    self.receivedCallbacks |= AdCallbackEventHidden;
    [[DemoAppLogger sharedInstance] logAdEvent:@"🔚 Rewarded didHideAd" ad:ad];
    [self updateStatusUIWithState:AdStateNoAd];
    [self reloadAfterShow];
}

- (void)didClickAd:(CLXAd *)ad {
    self.receivedCallbacks |= AdCallbackEventClicked;
    [[DemoAppLogger sharedInstance] logAdEvent:@"👆 Rewarded didClickAd" ad:ad];
}

- (void)didPayRevenueForAd:(CLXAd *)ad {
    self.receivedCallbacks |= AdCallbackEventRevenueReceived;
    [[DemoAppLogger sharedInstance] logAdEvent:@"💰 Rewarded didPayRevenue" ad:ad];
}

- (void)didRewardUserForAd:(CLXAd *)ad withReward:(CLXReward *)reward {
    NSString *logMessage = [NSString stringWithFormat:@"🎁 Rewarded didRewardUser - Reward: %ld %@", (long)reward.amount, reward.label];
    [[DemoAppLogger sharedInstance] logAdEvent:logMessage ad:ad];
    dispatch_async(dispatch_get_main_queue(), ^{
        NSString *rewardMessage = [NSString stringWithFormat:@"User earned %ld %@!", (long)reward.amount, reward.label];
        [self showAlertWithTitle:@"Reward" message:rewardMessage];
    });
}

@end 
