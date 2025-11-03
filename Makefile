# Definir la variable para el nombre del ejecutable
EXECUTABLE_NAME := my_program

# Generar un nombre aleatorio para el archivo
RANDOM_NAME := $(shell echo $$(($(shell date +%s) + $$RANDOM)))

# Regla para crear un archivo con el nombre aleatorio
random_file:
	@echo "Creando archivo con nombre aleatorio basado en EXECUTABLE_NAME"
	@touch "$(EXECUTABLE_NAME)_$(RANDOM_NAME)"
	@echo "Archivo creado: $(EXECUTABLE_NAME)_$(RANDOM_NAME)"

# Opcional: Regla para limpiar archivos generados
clean:
	@echo "Limpiando archivos generados"
	@rm -f "$(EXECUTABLE_NAME)"_* 2>/dev/null || true
	@echo "Limpieza completada"