//
//  AboutViewController.swift
//  BullsEye
//
//  Created by Madison Eibell on 8/26/26.
//

import UIKit
import WebKit

class AboutViewController: UIViewController {
    @IBOutlet weak var webView: WKWebView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        print("BUNDLE FILES:", Bundle.main.paths(forResourcesOfType: "html", inDirectory: nil))
        if let url = Bundle.main.url(forResource: "BullsEye", withExtension: "html") {
            print("FOUND HTML:", url)
            webView.loadFileURL(url, allowingReadAccessTo: url)
        } else {
            print("DID NOT FIND BullsEye.html")
        }
    }
    @IBAction func close(_ sender: Any) {
        dismiss (animated: true)
    }
}
