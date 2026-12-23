import UIKit
import CloudXCore

class RewardedViewController: BaseAdViewController, CLXRewardedDelegate, CLXAdRevenueDelegate {
    
    private var rewardedAd: CLXRewarded?
    /** The ad unit `rewardedAd` was created for, so a Settings change gets a new ad object. */
    private var heldAdUnitId: String?
    /** True while the current load is the automatic one after a show, which fails without an alert. */
    private var loadStartedAutomatically = false
    private let settings = UserDefaultsSettings.shared
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "Rewarded"
        setupUI()
    }
    
    private func setupUI() {
        // Create a vertical stack for buttons
        let buttonStack = UIStackView()
        buttonStack.axis = .vertical
        buttonStack.spacing = 12
        buttonStack.alignment = .center
        buttonStack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(buttonStack)
        
        // Load Rewarded button
        let loadButton = UIButton(type: .system)
        loadButton.setTitle("Load Rewarded", for: .normal)
        loadButton.addTarget(self, action: #selector(loadRewardedAd), for: .touchUpInside)
        loadButton.backgroundColor = .systemGreen
        loadButton.setTitleColor(.white, for: .normal)
        loadButton.titleLabel?.font = .boldSystemFont(ofSize: 16)
        loadButton.layer.cornerRadius = 8
        loadButton.translatesAutoresizingMaskIntoConstraints = false
        buttonStack.addArrangedSubview(loadButton)
        
        // Show Rewarded button
        let showButton = UIButton(type: .system)
        showButton.setTitle("Show Rewarded", for: .normal)
        showButton.addTarget(self, action: #selector(showRewardedAd), for: .touchUpInside)
        showButton.backgroundColor = .systemBlue
        showButton.setTitleColor(.white, for: .normal)
        showButton.titleLabel?.font = .boldSystemFont(ofSize: 16)
        showButton.layer.cornerRadius = 8
        showButton.translatesAutoresizingMaskIntoConstraints = false
        buttonStack.addArrangedSubview(showButton)
        
        // Button constraints
        NSLayoutConstraint.activate([
            buttonStack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            buttonStack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 100),
            loadButton.widthAnchor.constraint(equalToConstant: 200),
            loadButton.heightAnchor.constraint(equalToConstant: 44),
            showButton.widthAnchor.constraint(equalToConstant: 200),
            showButton.heightAnchor.constraint(equalToConstant: 44)
        ])
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        // No auto-loading - user must press Load Rewarded button
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    private var adUnitId: String {
        return CLXDemoConfigManager.sharedManager.currentConfig.rewardedAdUnitId
    }

    /** The ad unit to load: the Settings override when set, else the config one. */
    private var effectiveAdUnitId: String {
        let settingsAdUnitId = settings.rewardedAdUnitId
        return settingsAdUnitId.isEmpty ? adUnitId : settingsAdUnitId
    }

    @objc private func loadRewardedAd() {
        receivedCallbacks = []
        if isLoading {
            showAlert(title: "Info", message: "Rewarded ad is already loading.")
            return
        }
        
        // A ready ad for a different ad unit than Settings now names is replaced by the load below.
        if rewardedAd?.isReady == true && heldAdUnitId == effectiveAdUnitId {
            showAlert(title: "Info", message: "Rewarded ad already loaded. Use Show Rewarded to display it.")
            return
        }
        
        loadStartedAutomatically = false
        loadRewarded()
    }
    
    private func loadRewarded() {
        if isLoading {
            return
        }

        isLoading = true
        updateStatusUI(state: .loading)

        useRewarded(forAdUnitId: effectiveAdUnitId)
        
        if let rewardedAd = rewardedAd {
            rewardedAd.load()
        } else {
            isLoading = false
            updateStatusUI(state: .noAd)
            showAlert(title: "Error", message: "Failed to create rewarded ad.")
        }
    }
    
    /**
     * Keeps the screen's one rewarded ad while its ad unit stays the same, so every load after
     * the first reuses it. Only a different ad unit from Settings destroys it and creates a new one.
     */
    private func useRewarded(forAdUnitId adUnitId: String) {
        if rewardedAd != nil && heldAdUnitId == adUnitId {
            return
        }
        rewardedAd?.destroy()
        rewardedAd = CloudXCore.shared.createRewarded(adUnitId: adUnitId)
        rewardedAd?.delegate = self
        rewardedAd?.revenueDelegate = self
        heldAdUnitId = rewardedAd == nil ? nil : adUnitId
    }

    /** Loads the next ad on the same object after the shown one is hidden or fails to show. */
    private func reloadAfterShow() {
        loadStartedAutomatically = true
        loadRewarded()
    }
    
    @objc private func showRewardedAd() {
        if isLoading {
            showAlert(title: "Info", message: "Rewarded ad is still loading. Please wait.")
            return
        }
        
        // Check if ad is ready to show
        guard let rewardedAd = rewardedAd else {
            showAlert(title: "Error", message: "No rewarded ad loaded. Please load a rewarded ad first.")
            return
        }
        
        if rewardedAd.isReady {
            rewardedAd.show(from: self, placement: "demo_rewarded", customData: "level:10,bonus:true")
        } else {
            showAlert(title: "Error", message: "Rewarded ad is not ready. Please try loading again.")
        }
    }
    
    // MARK: - CLXRewardedDelegate
    
    func didLoad(_ ad: CLXAd) {
        DemoAppLogger.sharedInstance.logAdEvent("✅ Rewarded didLoadAd", ad: ad)
        isLoading = false
        loadStartedAutomatically = false
        updateStatusUI(state: .ready)
    }
    
    func didFailToLoadAd(_ adUnitId: String, error: CLXError) {
        DemoAppLogger.sharedInstance.logMessage("❌ Rewarded failed to load (\(adUnitId)) - Error: \(error.localizedDescription)")
        isLoading = false
        updateStatusUI(state: .noAd)
        // A failed automatic reload after a show only logs: nobody pressed Load.
        let automatic = loadStartedAutomatically
        loadStartedAutomatically = false
        if automatic {
            return
        }
        
        DispatchQueue.main.async { [weak self] in
            let errorMessage = (error as NSError).detailedDemoDescription
            self?.showAlert(title: "Rewarded Ad Load Failed", message: errorMessage)
        }
    }
    
    func didDisplay(_ ad: CLXAd) {
        receivedCallbacks.insert(.displayed)
        DemoAppLogger.sharedInstance.logAdEvent("👀 Rewarded didDisplayAd", ad: ad)
    }
    
    func didFailToDisplay(_ ad: CLXAd, error: CLXError) {
        DemoAppLogger.sharedInstance.logAdEvent("❌ Rewarded didFailToDisplayAd", ad: ad)
        updateStatusUI(state: .noAd)
        
        DispatchQueue.main.async { [weak self] in
            let errorMessage = (error as NSError).detailedDemoDescription
            self?.showAlert(title: "Rewarded Ad Display Failed", message: errorMessage)
            self?.reloadAfterShow()
        }
    }
    
    func didHide(_ ad: CLXAd) {
        receivedCallbacks.insert(.hidden)
        DemoAppLogger.sharedInstance.logAdEvent("🔚 Rewarded didHideAd", ad: ad)
        updateStatusUI(state: .noAd)
        reloadAfterShow()
    }
    
    func didClick(_ ad: CLXAd) {
        receivedCallbacks.insert(.clicked)
        DemoAppLogger.sharedInstance.logAdEvent("👆 Rewarded didClickAd", ad: ad)
    }
    
    func didPayRevenue(for ad: CLXAd) {
        receivedCallbacks.insert(.revenueReceived)
        DemoAppLogger.sharedInstance.logAdEvent("💰 Rewarded didPayRevenue", ad: ad)
    }
    
    func didRewardUser(for ad: CLXAd, with reward: CLXReward) {
        DemoAppLogger.sharedInstance.logAdEvent("🎁 Rewarded didRewardUser - Reward: \(reward.amount) \(reward.label)", ad: ad)
        DispatchQueue.main.async { [weak self] in
            self?.showAlert(title: "Reward Earned! 🎉", message: "User earned \(reward.amount) \(reward.label)!")
        }
    }
}
