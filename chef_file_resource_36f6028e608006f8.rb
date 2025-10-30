# Recurso Chef para gestionar archivos
file '/path/to/managed/file.txt' do
  content 'Este es un archivo gestionado por Chef'
  owner 'root'
  group 'root'
  mode '0644'
  action :create
end

# Ejemplo de uso de variables
file '/tmp/dynamic_file.txt' do
  content "Contenido generado en #{Time.now}"
  owner 'root'
  group 'root'
  mode '0644'
  action [:create, :delete] # Crear y/o eliminar según sea necesario
end

# Recurso para gestionar archivos desde una plantilla
template '/etc/myapp/config.conf' do
  source 'config.conf.erb'
  owner 'myuser'
  group 'mygroup'
  mode '0600'
  variables(
    database_host: 'localhost',
    database_port: 5432
  )
  action :create
end