import UIKit

/**
 * ZoronLoader - Auto-initializing entrypoint hook for Zoron Bitrate Booster & GUI Overlay
 * Runs automatically upon dynamic library / framework load.
 */
public final class ZoronLoader: NSObject {

    @objc public static let shared: ZoronLoader = {
        let instance = ZoronLoader()
        instance.setup()
        return instance
    }()

    private override init() {
        super.init()
    }

    private func setup() {
        // Enable AVFoundation Method Swizzling
        ZoronBitrateSwizzler.enableBooster()
        
        // Listen for App Active notification to display the floating GUI badge
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(appDidBecomeActive),
            name: UIApplication.didBecomeActiveNotification,
            object: nil
        )
        
        // Initial delayed display attempt
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            ZoronOverlayWindow.shared.present()
        }
    }
    
    @objc private func appDidBecomeActive() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            ZoronOverlayWindow.shared.present()
        }
    }
}

// Global constructor trigger: runs automatically as soon as framework or dylib binary is loaded
private let _autoInitTrigger: Void = {
    _ = ZoronLoader.shared
}()
