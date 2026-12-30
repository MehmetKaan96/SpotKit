//
//  ViewController.swift
//  SpotKitDemo
//
//  Created by Mehmet Kaan on 30.12.2026.
//

import UIKit
import SpotKit

class ViewController: UIViewController {
    
    let demoButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("SpotKit Demo", for: .normal)
        button.backgroundColor = .blue
        button.setTitleColor(.white, for: .normal)
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        demoButton.addTarget(self, action: #selector(demoButtonAction), for: .touchUpInside)
        view.addSubview(demoButton)
        
        NSLayoutConstraint.activate([
            demoButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            demoButton.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            demoButton.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.5)
        ])
    }


    @objc func demoButtonAction() {
        guard let window = view.window else { return }
        
        let overlayView = UIView()
        overlayView.backgroundColor = .black.withAlphaComponent(0.3)
        overlayView.translatesAutoresizingMaskIntoConstraints = false
        overlayView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(removeOverlay(_:))))
        
        window.addSubview(overlayView)
        
        NSLayoutConstraint.activate([
            overlayView.topAnchor.constraint(equalTo: window.topAnchor),
            overlayView.bottomAnchor.constraint(equalTo: window.bottomAnchor),
            overlayView.leadingAnchor.constraint(equalTo: window.leadingAnchor),
            overlayView.trailingAnchor.constraint(equalTo: window.trailingAnchor)
        ])
    }
    
    @objc func removeOverlay(_ sender: UITapGestureRecognizer) {
        guard let overlay = sender.view else { return }
        overlay.removeFromSuperview()
    }
}

