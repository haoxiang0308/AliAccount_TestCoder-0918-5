import UIKit

class MyViewController: UIViewController {
    
    // MARK: - Lifecycle Methods
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        // Add any code that should run before the view appears
    }
    
    // MARK: - Setup Methods
    
    private func setupView() {
        view.backgroundColor = .systemBackground
        title = "My View Controller"
        
        // Add any additional setup code here
        setupConstraints()
    }
    
    private func setupConstraints() {
        // Add your UI element constraints here
    }
    
    // MARK: - Actions
    
    @objc private func handleButtonTap() {
        // Handle button tap action
        print("Button was tapped!")
    }
    
    // MARK: - Helper Methods
    
    private func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}