C     Fortran subprogram to calculate dot product of two vectors
      SUBROUTINE DOT_PRODUCT_VEC(A, B, N, RESULT)
C
C     Calculate the dot product of two vectors A and B
C
C     Parameters:
C     A - First vector (input)
C     B - Second vector (input)
C     N - Size of vectors (input)
C     RESULT - Dot product result (output)
C
      INTEGER N
      REAL A(N), B(N)
      REAL RESULT
C
      INTEGER I
C
C     Initialize result to 0
      RESULT = 0.0
C
C     Calculate dot product
      DO I = 1, N
        RESULT = RESULT + A(I) * B(I)
      END DO
C
      RETURN
      END
C
C     Example program to test the subroutine
      PROGRAM TEST_DOT_PRODUCT
      INTEGER N
      PARAMETER (N = 3)
      REAL VEC1(N), VEC2(N), DOT_RES
      INTEGER I
C
C     Initialize test vectors
      DO I = 1, N
        VEC1(I) = REAL(I)
        VEC2(I) = REAL(I * 2)
      END DO
C
C     Call the dot product subroutine
      CALL DOT_PRODUCT_VEC(VEC1, VEC2, N, DOT_RES)
C
C     Print result
      PRINT *, 'Vector 1: '
      DO I = 1, N
        PRINT *, VEC1(I)
      END DO
C
      PRINT *, 'Vector 2: '
      DO I = 1, N
        PRINT *, VEC2(I)
      END DO
C
      PRINT *, 'Dot Product: ', DOT_RES
C
      STOP
      END