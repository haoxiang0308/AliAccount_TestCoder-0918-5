C     Subroutine to calculate the dot product of two vectors
      SUBROUTINE DOT_PRODUCT_VEC(A, B, N, RESULT)
      INTEGER N
      REAL A(N), B(N), RESULT
      INTEGER I
      
      RESULT = 0.0
      DO I = 1, N
         RESULT = RESULT + A(I) * B(I)
      END DO
      
      RETURN
      END
      
C     Example program demonstrating the use of the subroutine
      PROGRAM TEST_DOT_PRODUCT
      REAL A(5), B(5), RESULT
      INTEGER I
      
C     Initialize test vectors
      DO I = 1, 5
         A(I) = I * 1.0
         B(I) = I * 2.0
      END DO
      
C     Calculate dot product
      CALL DOT_PRODUCT_VEC(A, B, 5, RESULT)
      
C     Print result
      PRINT *, 'Dot product result: ', RESULT
      
      STOP
      END