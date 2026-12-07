import UIKit
import UniformTypeIdentifiers

class KeyboardViewController: UIInputViewController {

    @IBOutlet var nextKeyboardButton: UIButton!
    
    private var isAutoAlpha = true
    
    private var menuView: UIView!
    private var dotButton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let saved = UserDefaults.standard.bool(forKey: "isAutoAlpha")
        isAutoAlpha = saved
        
        setupCustomUI()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        updateButtonAppearance()
    }

    private func setupCustomUI() {
        
        dotButton = UIButton(type: .system)
        dotButton.setTitle("⋮", for: .normal)
        dotButton.titleLabel?.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        dotButton.backgroundColor = UIColor(white: 0.9, alpha: 0.8)
        dotButton.layer.cornerRadius = 15
        dotButton.clipsToBounds = true
        dotButton.frame = CGRect(x: self.view.bounds.width - 60, y: 10, width: 50, height: 40)
        
        dotButton.addTarget(self, action: #selector(toggleMenu), for: .touchUpInside)
        self.view.addSubview(dotButton)
        
        menuView = UIView()
        menuView.backgroundColor = .white
        menuView.layer.cornerRadius = 10
        menuView.layer.shadowColor = UIColor.black.cgColor
        menuView.layer.shadowOffset = CGSize(width: 0, height: 2)
        menuView.layer.shadowOpacity = 0.2
        menuView.isHidden = true
        
        let alphaLabel = createMenuItem(title: "Auto Alpha")
        let numLabel = createMenuItem(title: "Auto Num")
        
        menuView.addSubview(alphaLabel)
        menuView.addSubview(numLabel)
        
        alphaLabel.frame = CGRect(x: 0, y: 0, width: 150, height: 40)
        numLabel.frame = CGRect(x: 0, y: 40, width: 150, height: 40)
        
        menuView.frame = CGRect(x: self.view.bounds.width - 170, y: 60, width: 150, height: 80)
        self.view.addSubview(menuView)
    }
    
    private func createMenuItem(title: String) -> UILabel {
        let label = UILabel()
        label.text = title
        label.textAlignment = .center
        label.font = UIFont.systemFont(ofSize: 16)
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(menuItemTapped(_:)))
        label.addGestureRecognizer(tap)
        label.isUserInteractionEnabled = true
        
        return label
    }
    
    @objc private func menuItemTapped(_ sender: UITapGestureRecognizer) {
        let label = sender.view as! UILabel
        if label.text == "Auto Alpha" {
            isAutoAlpha = true
            UserDefaults.standard.set(true, forKey: "isAutoAlpha")
        } else {
            isAutoAlpha = false
            UserDefaults.standard.set(false, forKey: "isAutoAlpha")
        }
        updateButtonAppearance()
        menuView.isHidden = true 
    }
    
    @objc private func toggleMenu() {
        menuView.isHidden.toggle()
    }
    
    private func updateButtonAppearance() {
        dotButton.backgroundColor = isAutoAlpha ? UIColor.systemBlue : UIColor.systemOrange
    }

    override func textDidChange(_ textInput: UITextInput?) {
        if isAutoAlpha {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) { [weak self] in
                guard let self = self else { return }
                self.textDocumentProxy.insertText("\n")
            }
        }
    }
}
