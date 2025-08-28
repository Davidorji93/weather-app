import UIKit

class SplashViewController: UIViewController {
    
    @IBOutlet weak var appIconImageView: UIImageView!
    @IBOutlet weak var appNameLabel: UILabel!
    @IBOutlet weak var taglineLabel: UILabel!
    @IBOutlet weak var loadingIndicator: UIActivityIndicatorView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        animateSplash()
    }
    
    private func setupUI() {
        appNameLabel.text = "Weather App"
        taglineLabel.text = "Your daily weather companion"
        loadingIndicator.startAnimating()
    }
    
    private func animateSplash() {
        // Initial state
        appIconImageView.alpha = 0
        appIconImageView.transform = CGAffineTransform(scaleX: 0.3, y: 0.3)
        appNameLabel.alpha = 0
        taglineLabel.alpha = 0
        
        // Animate in
        UIView.animate(withDuration: 1.0, delay: 0.5, options: .curveEaseOut) {
            self.appIconImageView.alpha = 1
            self.appIconImageView.transform = .identity
        }
        
        UIView.animate(withDuration: 0.8, delay: 1.0, options: .curveEaseOut) {
            self.appNameLabel.alpha = 1
        }
        
        UIView.animate(withDuration: 0.8, delay: 1.3, options: .curveEaseOut) {
            self.taglineLabel.alpha = 1
        }
        
        // Navigate to main app after delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
            self.performSegue(withIdentifier: "ShowMainApp", sender: nil)
        }
    }
}
