# Recurso Chef para gestionar archivos
# Este recurso permite crear, actualizar o eliminar archivos en el sistema

file '/path/to/managed/file.txt' do
  content 'Contenido del archivo gestionado por Chef'
  owner 'root'
  group 'root'
  mode '0644'
  action :create
end

# Ejemplo de uso de propiedades adicionales
file '/tmp/example.conf' do
  content <<~EOH
    # Configuración generada por Chef
    server=localhost
    port=8080
  EOH
  owner 'root'
  group 'root'
  mode '0600'
  action [:create, :delete] # Se puede especificar múltiples acciones
  backup 5 # Mantiene 5 copias de seguridad antes de sobrescribir
  notifies :restart, 'service[myapp]', :delayed # Notifica a otro recurso
  only_if { ::File.exist?('/etc/some_condition') } # Condición para ejecutar
end

# Recurso para eliminar un archivo
file '/tmp/old_file.txt' do
  action :delete
end

# Recurso para crear un archivo con atributos desde node
file '/etc/motd' do
  content "Bienvenido al servidor #{node['hostname']}"
  owner 'root'
  mode '0644'
  action :create
end