//
//  DetailViewController.swift
//  FreeGamesIOS
//
//  Created by Mananas on 26/11/2026.
//

import UIKit

class DetailViewController: UIViewController {
    
    var game: Game!
    
    @IBOutlet weak var thumbnailImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var developerLabel: UILabel!
    @IBOutlet weak var publisherLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    
    @IBOutlet weak var osLabel: UILabel!
    @IBOutlet weak var processorLabel: UILabel!
    @IBOutlet weak var memoryLabel: UILabel!
    @IBOutlet weak var graphicsLabel: UILabel!
    @IBOutlet weak var storageLabel: UILabel!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
        
        self.navigationItem.title = game.title
        
        Task{
            game = await FreeToGameAPI.getGameById(id: game.id)
            
            DispatchQueue.main.async {
                self.loadData()
                
            }
        }
    }
    
    func loadData(){
        thumbnailImageView.loadFrom(url: game.thumbnail)
        developerLabel.text = game.developer
        publisherLabel.text = game.publisher
        titleLabel.text = game.title
        descriptionLabel.text = game.description
        /*
        osLabel.text = game.systemRequirements?.os
        processorLabel.text = game.systemRequirements?.processor
        memoryLabel.text = game.systemRequirements?.memory
        graphicsLabel.text = game.systemRequirements?.graphics
        storageLabel.text = game.systemRequirements?.storage
         */
    }
    
    @IBAction func showMoreButton(_ sender: UIButton) {
        if descriptionLabel.numberOfLines == 0 {
            descriptionLabel.numberOfLines = 5
            sender.setTitle("Show more", for: .normal)
            UIView.animate(withDuration: 0.2) {
                sender.imageView!.transform = CGAffineTransform(rotationAngle: 0)
            }
        } else {
            descriptionLabel.numberOfLines = 0
            sender.setTitle("Show less", for: .normal)
            UIView.animate(withDuration: 0.2) {
                sender.imageView!.transform = CGAffineTransform(rotationAngle: .pi)
            }
        }
    }
}

