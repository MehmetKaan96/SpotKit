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
        hello()
    }
}

