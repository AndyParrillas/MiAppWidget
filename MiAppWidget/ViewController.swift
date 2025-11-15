import UIKit
import WidgetKit

class ViewController: UIViewController {
    
    var tareas: [String] = ["Tarea 1", "Tarea 2", "Tarea 3"]
    var tableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    func setupUI() {
        view.backgroundColor = .white
        title = "Mi App"
        
        // Tabla
        tableView = UITableView(frame: CGRect(x: 20, y: 100, width: view.frame.width - 40, height: 300))
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        view.addSubview(tableView)
        
        // Botón actualizar widget
        let button = UIButton(type: .system)
        button.setTitle("🔄 ACTUALIZAR WIDGET", for: .normal)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.frame = CGRect(x: 50, y: 450, width: 250, height: 50)
        button.layer.cornerRadius = 10
        button.addTarget(self, action: #selector(actualizarWidget), for: .touchUpInside)
        view.addSubview(button)
        
        // Mostrar tareas fijas
        tableView.reloadData()
    }
    
    @objc func actualizarWidget() {
        // Simplemente actualizar el widget
        WidgetCenter.shared.reloadAllTimelines()
        
        let alert = UIAlertController(title: "✅ LISTO",
                                    message: "Widget actualizado\nEl widget muestra datos de ejemplo",
                                    preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

extension ViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return tareas.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        cell.textLabel?.text = "📌 \(tareas[indexPath.row])"
        return cell
    }
}
