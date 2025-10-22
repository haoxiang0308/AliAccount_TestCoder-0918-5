C     Fortran subprogram to calculate the dot product of two vectors
      SUBROUTINE DOT_PRODUCT(A, B, N, RESULT)
C
C     Calculate the dot product of two vectors A and B of length N
C
      INTEGER N
      REAL A(N), B(N), RESULT
      INTEGER I
C
      RESULT = 0.0
      DO I = 1, N
         RESULT = RESULT + A(I) * B(I)
      END DO
C
      RETURN
      END
C
C     Example program to demonstrate the usage of DOT_PRODUCT subroutine
      PROGRAM TEST_DOT_PRODUCT
      INTEGER N
      PARAMETER (N = 5)
      REAL A(N), B(N), RESULT
      INTEGER I
C
      WRITE(*,*) 'Enter elements of vector A:'
      DO I = 1, N
         A(I) = I * 1.0
      END DO
C
      WRITE(*,*) 'Vector A:'
      DO I = 1, N
         WRITE(*,*) A(I)
      END DO
C
      WRITE(*,*) 'Enter elements of vector B:'
      DO I = 1, N
         B(I) = I * 2.0
      END DO
C
      WRITE(*,*) 'Vector B:'
      DO I = 1, N
         WRITE(*,*) B(I)
      END DO
C
      CALL DOT_PRODUCT(A, B, N, RESULT)
C
      WRITE(*,*) 'Dot product of A and B is:', RESULT
C
      STOP
      END