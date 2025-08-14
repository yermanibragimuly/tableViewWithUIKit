//
//  ViewController.swift
//  tableViewWithUIKit
//
//  Created by Yerman Ibragimuly on 14.08.2025.
//

import UIKit
import SnapKit


class ViewController: UIViewController {
    
    var person = Person()
    
    lazy var nameLabel: UILabel = {
        let label = UILabel()
        label.text = person.name
        label.font = .systemFont(ofSize: 20)
        label.textAlignment = .center
        return label
    }()
    
    lazy var surnameLabel: UILabel = {
        let label = UILabel()
        label.text = person.surname
        label.font = .systemFont(ofSize: 20)
        label.textAlignment = .center
        return label
    }()
    
    lazy var imageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        nameLabel.text = person.name
        surnameLabel.text = person.surname
        imageView.image = UIImage(named: person.imageName)
        setupUI()
    }
    
    func setupUI() {
        view.addSubview(nameLabel)
        view.addSubview(surnameLabel)
        view.addSubview(imageView)
        
        nameLabel.snp.makeConstraints { make in
            make.top.equalTo(imageView.snp.bottom).offset(20)
            make.leading.trailing.equalToSuperview().inset(40)
        }
        
        surnameLabel.snp.makeConstraints { make in
            make.top.equalTo(nameLabel.snp.bottom).offset(10)
            make.leading.trailing.equalToSuperview().inset(40)
        }
        
        imageView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(40)
            make.centerX.equalToSuperview()
            make.height.equalTo(141)
            make.width.equalTo(240)
        }
        
    }
    
}
