# Recurso Chef personalizado para gestionar archivos

property :path, String, name_property: true
property :content, String, default: ''
property :owner, String, default: 'root'
property :group, String, default: 'root'
property :mode, String, default: '0644'

action :create do
  # Verificar si el archivo existe y tiene el contenido correcto
  if ::File.exist?(new_resource.path)
    current_content = ::File.read(new_resource.path)
    
    if current_content == new_resource.content
      converge_by("El archivo #{new_resource.path} ya existe con el contenido correcto") do
        Chef::Log.info("Archivo #{new_resource.path} no necesita actualización")
      end
    else
      converge_by("Actualizando contenido del archivo #{new_resource.path}") do
        ::File.write(new_resource.path, new_resource.content)
        Chef::Log.info("Contenido del archivo #{new_resource.path} actualizado")
      end
    end
  else
    converge_by("Creando nuevo archivo #{new_resource.path}") do
      ::FileUtils.mkdir_p(::File.dirname(new_resource.path))
      ::File.write(new_resource.path, new_resource.content)
      Chef::Log.info("Archivo #{new_resource.path} creado")
    end
  end
  
  # Establecer propiedades del archivo
  file new_resource.path do
    owner new_resource.owner
    group new_resource.group
    mode new_resource.mode
    action :nothing
  end.run_action(:create)
end

action :delete do
  if ::File.exist?(new_resource.path)
    converge_by("Eliminando archivo #{new_resource.path}") do
      ::File.delete(new_resource.path)
      Chef::Log.info("Archivo #{new_resource.path} eliminado")
    end
  else
    converge_by("El archivo #{new_resource.path} no existe, nada que hacer") do
      Chef::Log.info("Archivo #{new_resource.path} ya no existe")
    end
  end
end

action_class do
  include Chef::Mixin::ShellOut
end