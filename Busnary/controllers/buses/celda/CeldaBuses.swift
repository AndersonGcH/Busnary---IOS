//
//  CeldaBuses.swift
//  Busnary
//
//  Created by XCODE on 20/04/26.
//

import UIKit

class CeldaBuses: UITableViewCell {

    
    @IBOutlet weak var lblPlaca: UILabel!
    @IBOutlet weak var lblMarca: UILabel!
    @IBOutlet weak var lblModelo: UILabel!
    @IBOutlet weak var lblAnio: UILabel!
    
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

    }

}
