import Foundation

/// Protocolo para dispositivos que pueden conectarse
protocol ConnectableDevice {
    /// Indica si el dispositivo está actualmente conectado
    var isConnected: Bool { get }
    
    /// Nombre del dispositivo
    var name: String { get }
    
    /// Dirección o identificador del dispositivo
    var identifier: String { get }
    
    /// Intenta conectar al dispositivo
    /// - Returns: `true` si la conexión fue exitosa, `false` en caso contrario
    func connect() -> Bool
    
    /// Desconecta el dispositivo
    /// - Returns: `true` si la desconexión fue exitosa, `false` en caso contrario
    func disconnect() -> Bool
    
    /// Verifica si el dispositivo está disponible
    /// - Returns: `true` si el dispositivo está disponible para conexión, `false` en caso contrario
    func isAvailable() -> Bool
}

// Ejemplo de implementación
class BluetoothDevice: ConnectableDevice {
    let name: String
    let identifier: String
    var isConnected: Bool = false
    
    init(name: String, identifier: String) {
        self.name = name
        self.identifier = identifier
    }
    
    func connect() -> Bool {
        // Lógica de conexión simulada
        print("Conectando al dispositivo \(name) con identificador \(identifier)")
        isConnected = true
        return true
    }
    
    func disconnect() -> Bool {
        // Lógica de desconexión simulada
        print("Desconectando del dispositivo \(name)")
        isConnected = false
        return true
    }
    
    func isAvailable() -> Bool {
        // Lógica de disponibilidad simulada
        return !isConnected
    }
}