program leer_guardar_aleatorio
    implicit none
    character(len=100) :: input_filename = 'datos_entrada.txt'
    character(len=100) :: output_filename
    integer :: input_unit = 10
    integer :: output_unit = 20
    integer :: io_status
    character(len=255) :: line
    integer :: random_num

    ! Leer datos del archivo de entrada
    open(unit=input_unit, file=input_filename, status='old', iostat=io_status)
    if (io_status /= 0) then
        print *, 'Error: No se pudo abrir el archivo de entrada: ', trim(input_filename)
        stop
    end if

    ! Generar un número aleatorio para el nombre del archivo de salida
    call random_number(random_num)
    write(output_filename, '(A,I0,A)') 'salida_', random_num, '.txt'

    ! Abrir archivo de salida
    open(unit=output_unit, file=output_filename, status='new', iostat=io_status)
    if (io_status /= 0) then
        print *, 'Error: No se pudo crear el archivo de salida: ', trim(output_filename)
        close(input_unit)
        stop
    end if

    ! Leer línea por línea del archivo de entrada y escribir en el archivo de salida
    do
        read(input_unit, '(A)', iostat=io_status) line
        if (io_status /= 0) exit
        write(output_unit, '(A)') trim(line)
    end do

    ! Cerrar archivos
    close(input_unit)
    close(output_unit)

    print *, 'Datos leídos de: ', trim(input_filename)
    print *, 'Datos guardados en: ', trim(output_filename)

end program leer_guardar_aleatorio