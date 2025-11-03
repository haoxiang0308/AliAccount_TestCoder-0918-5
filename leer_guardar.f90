program leer_guardar
    implicit none
    character(len=100) :: input_file = 'entrada.txt'
    character(len=100) :: output_file
    character(len=500) :: linea
    integer :: iostat
    integer :: unidad_entrada, unidad_salida
    integer :: seed_size
    integer, allocatable :: seed(:)
    integer :: clock
    real :: r
    integer :: num_aleatorio

    ! Inicializar generador de números aleatorios
    call random_seed(size=seed_size)
    allocate(seed(seed_size))
    call system_clock(count=clock)
    seed = clock
    call random_seed(put=seed)
    deallocate(seed)

    ! Generar número aleatorio para el nombre del archivo
    call random_number(r)
    num_aleatorio = int(r * 1000000)  ! Número entre 0 y 999999
    write(output_file, '(A,I6.6,A)') 'salida_', num_aleatorio, '.txt'

    ! Abrir archivo de entrada
    open(newunit=unidad_entrada, file=trim(input_file), status='old', iostat=iostat)
    if (iostat /= 0) then
        print *, 'Error: No se puede abrir el archivo de entrada: ', trim(input_file)
        stop
    end if

    ! Abrir archivo de salida
    open(newunit=unidad_salida, file=trim(output_file), status='replace', iostat=iostat)
    if (iostat /= 0) then
        print *, 'Error: No se puede crear el archivo de salida: ', trim(output_file)
        close(unidad_entrada)
        stop
    end if

    ! Leer del archivo de entrada y escribir en el archivo de salida
    do
        read(unidad_entrada, '(A)', iostat=iostat) linea
        if (iostat /= 0) exit  ! Fin del archivo o error
        write(unidad_salida, '(A)') trim(linea)
    end do

    ! Cerrar archivos
    close(unidad_entrada)
    close(unidad_salida)

    print *, 'Datos leídos de: ', trim(input_file)
    print *, 'Datos guardados en: ', trim(output_file)

end program leer_guardar