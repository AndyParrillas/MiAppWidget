import WidgetKit
import SwiftUI

// 1. Modelo de datos
struct TareaEntry: TimelineEntry {
    let date: Date
    let tareas: [String]
}

// 2. Proveedor con datos FIJOS
struct SimpleProvider: TimelineProvider {
    func placeholder(in context: Context) -> TareaEntry {
        TareaEntry(date: Date(), tareas: ["Cargando..."])
    }
    
    func getSnapshot(in context: Context, completion: @escaping (TareaEntry) -> ()) {
        let entry = TareaEntry(date: Date(), tareas: ["Estudiar Swift", "Hacer exposición"])
        completion(entry)
    }
    
    func getTimeline(in context: Context, completion: @escaping (Timeline<TareaEntry>) -> ()) {
        // ✅ DATOS FIJOS QUE SIEMPRE SE VEN
        let tareasFijas = [
            "Reunión: 10:00 AM",
            "Estudiar WidgetKit",
            "Preparar exposición",
            "✅ Demo funcionando!"
        ]
        
        let entry = TareaEntry(date: Date(), tareas: tareasFijas)
        
        // Actualizar en 1 hora
        let nextUpdate = Calendar.current.date(byAdding: .hour, value: 1, to: Date())!
        let timeline = Timeline(entries: [entry], policy: .after(nextUpdate))
        
        completion(timeline)
    }
}

// 3. Vista del widget
struct SimpleWidgetView: View {
    let entry: TareaEntry
    
    var body: some View {
        ZStack {
            // Fondo azul
            Color.blue
            
            VStack(alignment: .leading, spacing: 4) {
                Text("MIS TAREAS")
                    .font(.system(size: 12, weight: .black))
                    .foregroundColor(.white)
                
                // Mostrar tareas fijas
                ForEach(entry.tareas.prefix(3), id: \.self) { tarea in
                    HStack {
                        Circle()
                            .fill(Color.white)
                            .frame(width: 6, height: 6)
                        Text(tarea)
                            .font(.system(size: 10, weight: .medium))
                            .foregroundColor(.white)
                            .lineLimit(1)
                    }
                }
                
                Spacer()
                
                Text("Demo WidgetKit")
                    .font(.system(size: 8, weight: .bold))
                    .foregroundColor(.white)
            }
            .padding(8)
        }
    }
}

// 4. Configuración
struct MiWidget: Widget {
    let kind: String = "MiWidget"
    
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: SimpleProvider()) { entry in
            SimpleWidgetView(entry: entry)
        }
        .configurationDisplayName("Widget Demo")
        .description("Widget de demostración para exposición.")
        .supportedFamilies([.systemSmall])
    }
}

// 5. Punto de entrada
@main
struct MiWidgetBundle: WidgetBundle {
    var body: some Widget {
        MiWidget()
    }
}
