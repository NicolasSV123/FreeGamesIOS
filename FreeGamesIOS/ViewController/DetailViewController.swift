//
//  DetailViewController.swift
//  FreeGamesIOS
//
//  Created by Mananas on 26/11/2026.
//

import UIKit

class DetailViewController: UIViewController, UICollectionViewDataSource {
    
    var game: Game!
    
    @IBOutlet weak var thumbnailImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var developerLabel: UILabel!
    @IBOutlet weak var publisherLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    
    @IBOutlet weak var screenshotsCollectionView: UICollectionView!
    
    @IBOutlet weak var osLabel: UILabel!
    @IBOutlet weak var processorLabel: UILabel!
    @IBOutlet weak var memoryLabel: UILabel!
    @IBOutlet weak var graphicsLabel: UILabel!
    @IBOutlet weak var storageLabel: UILabel!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        screenshotsCollectionView.dataSource = self
        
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
        screenshotsCollectionView.reloadData()
        
        osLabel.text = game.systemRequirements?.os
        processorLabel.text = game.systemRequirements?.processor
        memoryLabel.text = game.systemRequirements?.memory
        graphicsLabel.text = game.systemRequirements?.graphics
        storageLabel.text = game.systemRequirements?.storage
         
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return game.screenshots?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "Screenshot Cell", for: indexPath) as! ScreenshotViewCell
        let screenshot = game.screenshots![indexPath.row]
        cell.configure(with: screenshot)
        return cell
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
    
    @IBAction func playButtonClicked(_ sender: Any) {
        if let url = URL(string: game.gameUrl), UIApplication.shared.canOpenURL(url){
            UIApplication.shared.open(url)
        }
    }
    
    
    @IBAction func shareButtonClicked(_ sender: Any) {
        let text = "Look what game is free: \(game.profileUrl)"
        
    }
    
}

