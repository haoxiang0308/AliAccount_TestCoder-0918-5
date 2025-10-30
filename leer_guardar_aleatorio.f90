program leer_guardar_aleatorio
    implicit none
    character(len=100) :: input_filename = 'datos_entrada.txt'
    character(len=100) :: output_filename
    integer :: input_unit = 10
    integer :: output_unit = 20
    integer :: iostat
    character(len=255) :: line

    ! Generar un nombre de archivo aleatorio
    call generar_nombre_aleatorio(output_filename)

    ! Abrir archivo de entrada
    open(unit=input_unit, file=input_filename, status='old', iostat=iostat)
    if (iostat /= 0) then
        print *, 'Error: No se pudo abrir el archivo de entrada: ', trim(input_filename)
        stop
    end if

    ! Abrir archivo de salida
    open(unit=output_unit, file=output_filename, status='replace', iostat=iostat)
    if (iostat /= 0) then
        print *, 'Error: No se pudo crear el archivo de salida: ', trim(output_filename)
        close(input_unit)
        stop
    end if

    ! Leer del archivo de entrada y escribir en el archivo de salida
    do
        read(input_unit, '(A)', iostat=iostat) line
        if (iostat /= 0) exit  ! Fin del archivo o error
        write(output_unit, '(A)') trim(line)
    end do

    ! Cerrar archivos
    close(input_unit)
    close(output_unit)

    print *, 'Datos leídos desde: ', trim(input_filename)
    print *, 'Datos guardados en: ', trim(output_filename)

contains

    subroutine generar_nombre_aleatorio(nombre)
        character(len=*), intent(out) :: nombre
        integer :: seed_size
        integer, allocatable :: seed(:)
        real :: r
        integer :: n

        ! Inicializar generador de números aleatorios
        call random_seed(size=seed_size)
        allocate(seed(seed_size))
        call system_clock(count=n)
        seed = n
        call random_seed(put=seed)
        deallocate(seed)

        ! Generar número aleatorio
        call random_number(r)
        n = int(r * 1000000)  ! Número entre 0 y 999999

        ! Crear nombre de archivo con el número aleatorio
        write(nombre, '(A,I0,A)') 'salida_', n, '.txt'
    end subroutine

end program leer_guardar_aleatorio