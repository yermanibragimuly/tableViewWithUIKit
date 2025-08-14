//
//  PersonCell.swift
//  tableViewWithUIKit
//
//  Created by Yerman Ibragimuly on 14.08.2025.
//

import Foundation
import UIKit
import SnapKit

class PersonCell2: UITableViewCell {
    let nameLabel = UILabel()
    let surnameLabel = UILabel()
    
    let imagePerson: UIImageView = {
        let imagePerson = UIImageView()
        imagePerson.contentMode = .scaleAspectFit
        imagePerson.clipsToBounds = true
        return imagePerson
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        
        contentView.addSubview(nameLabel)
        contentView.addSubview(surnameLabel)
        contentView.addSubview(imagePerson)
        
        imagePerson.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(7)
            make.bottom.equalToSuperview().inset(7)
            make.trailing.equalToSuperview().inset(20)
            make.width.equalTo(105)
            make.height.equalTo(80)
        }
        
        nameLabel.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(11)
            make.trailing.equalTo(imagePerson.snp.leading).offset(180)
            make.width.equalTo(243)
            make.height.equalTo(21)
        }
        
        surnameLabel.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(40)
            make.trailing.equalTo(imagePerson.snp.leading).offset(180)
            make.width.equalTo(243)
            make.height.equalTo(21)
        }
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
