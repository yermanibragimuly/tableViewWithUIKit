//
//  TableViewController.swift
//  tableViewWithUIKit
//
//  Created by Yerman Ibragimuly on 14.08.2025.
//

import UIKit

class TableViewController: UITableViewController {
    
    var personCell = PersonCell()
    
    var arrayPersons = [Person(name: "Ted", surname: "Mosby", imageName: "ted"),
                        Person(name: "Barney", surname: "Stinson", imageName: "barney"),
                        Person(name: "Lily", surname: "Aldrins", imageName: "lily"),
                        Person(name: "Marshall", surname: "Esriksen", imageName: "marshall")]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .add,
            target: self,
            action: #selector(didTapAdd)
        )
        tableView.register(PersonCell.self, forCellReuseIdentifier: "PersonCell")
        tableView.register(PersonCell2.self, forCellReuseIdentifier: "PersonCell2")
    }
    
    @objc private func didTapAdd() {
        arrayPersons.append(Person(name: "Username", surname: "Usersurname", imageName: "avatar"))
        tableView.reloadData()
    }
    
    // MARK: - Table view data source
    
    override func numberOfSections(in tableView: UITableView) -> Int {
        // #warning Incomplete implementation, return the number of sections
        return 1
    }
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        return arrayPersons.count
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.row % 2 == 0 {
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "PersonCell", for: indexPath) as? PersonCell else {
                fatalError("Could not dequeue PersonCell")
            }
            
            let person = arrayPersons[indexPath.row]
            cell.nameLabel.text = person.name
            cell.surnameLabel.text = person.surname
            cell.imagePerson.image = UIImage(named: person.imageName)
            return cell
        }
        
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "PersonCell2", for: indexPath) as? PersonCell2 else {
            fatalError("Could not dequeue PersonCell2")
        }
        let person = arrayPersons[indexPath.row]
        cell.nameLabel.text = person.name
        cell.surnameLabel.text = person.surname
        cell.imagePerson.image = UIImage(named: person.imageName)
        return cell
    }
    
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let viewController = ViewController()
        viewController.person = arrayPersons[indexPath.row]
        navigationController?.show(viewController, sender: self)
    }
    
    
    /*
     // Override to support conditional editing of the table view.
     override func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
     // Return false if you do not want the specified item to be editable.
     return true
     }
     */
    
    /*
     // Override to support editing the table view.
     override func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
     if editingStyle == .delete {
     // Delete the row from the data source
     tableView.deleteRows(at: [indexPath], with: .fade)
     } else if editingStyle == .insert {
     // Create a new instance of the appropriate class, insert it into the array, and add a new row to the table view
     }
     }
     */
    
    /*
     // Override to support rearranging the table view.
     override func tableView(_ tableView: UITableView, moveRowAt fromIndexPath: IndexPath, to: IndexPath) {
     
     }
     */
    
    /*
     // Override to support conditional rearranging of the table view.
     override func tableView(_ tableView: UITableView, canMoveRowAt indexPath: IndexPath) -> Bool {
     // Return false if you do not want the item to be re-orderable.
     return true
     }
     */
    
    /*
     // MARK: - Navigation
     
     // In a storyboard-based application, you will often want to do a little preparation before navigation
     override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
     // Get the new view controller using segue.destination.
     // Pass the selected object to the new view controller.
     }
     */
    
}
