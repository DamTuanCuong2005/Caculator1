//
//  ViewController.swift
//  CACULATORAPP2
//
//  Created by Tuấn Cường on 28/1/26.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet var txtKetQua: UILabel!
    
    var addWorking:String = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    @IBAction func clean(_ sender: Any){
        addWorking = ""
        txtKetQua.text = ""
    }
    
    @IBAction func back(_ sender: Any){
        if !addWorking.isEmpty{
            addWorking.removeLast()
            txtKetQua.text = addWorking
        }
    }
    
    @IBAction func one(_ sender: Any) {
        add(value: "1")
    }
    
    @IBAction func two(_ sender: Any) {
        add(value: "2")
    }
    
    @IBAction func three(_ sender: Any) {
        add(value: "3")
    }
    
    @IBAction func four(_ sender: Any) {
        add(value: "4")
    }
    
    @IBAction func five(_ sender: Any){
        add(value: "5")
    }
    
    @IBAction func six(_ sender: Any){
        add(value: "6")
    }
    
    @IBAction func seven(_ sender: Any){
        add(value: "7")
    }
    
    @IBAction func eight(_ sender: Any){
        add(value: "8")
    }
    
    @IBAction func nine(_ sender: Any){
        add(value: "9")
    }
    
    @IBAction func zero(_ sender: Any){
        add(value: "0")
    }
    
    @IBAction func cham(_ sender: Any){
        add(value: ".")
    }
    
    @IBAction func phantram(_ sender: Any){
        add(value: "%")
    }
    
    @IBAction func cong(_ sender: Any){
        add(value: "+")
    }
    
    @IBAction func tru(_ sender: Any){
        add(value: "-")
    }
    
    @IBAction func nhan(_ sender: Any){
        add(value: "x")
    }
    
    @IBAction func chia(_ sender: Any){
        add(value: "/")
    }
    
    func result(_ result:Double) -> String{
        if result.truncatingRemainder(dividingBy: 1) == 0{
            return String(Int(result))
        }else{
            return String(result)
        }
    }
    
    @IBAction func result(_ sender: Any){
        Caculator()
    }
    
    func Caculator(){
        if addWorking.isEmpty{
            return
        }
        
        let working = addWorking.replacingOccurrences(of: "x", with: "*")
        let exténion = NSExpression(format: working)
        
        if let last = exténion.expressionValue(with: nil, context: nil) as? Double{
            let resultString = result(last)
            addWorking = resultString
            txtKetQua.text = resultString
        }
    }
    
    func dontAddMore(_ value:String)-> Bool{
        return value == "+" || value == "-" || value == "/" || value == "x" || value == "."
    }
    
    func add(value: String){
        
        if addWorking.isEmpty && dontAddMore(value){
            return
        }
        if let last = addWorking.last{
            if dontAddMore(String(last)) && dontAddMore(value){
                return
            }
        }
        
        addWorking = addWorking + value
        txtKetQua.text = addWorking
    }


}

