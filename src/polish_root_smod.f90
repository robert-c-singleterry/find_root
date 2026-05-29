Submodule ( find_root_data_mod ) polish_root_smod
!
  Implicit None
!
Contains
!
!====================================================================================================
!
  Module Procedure Polish_Root
!
     Integer(KIND=ikind) :: degree
     Complex(KIND=rkind) :: FuncR, FuncpR, FuncC, FuncpC, current, next
     Logical             :: converged = .false.
!
     degree = Size(Poly_Coeffs) - 1_ikind
     current = Old_Root
!
     Select Type ( Poly_Coeffs )
!
        Type Is ( REAL(KIND=rkind) )
!
           Do
              FuncR  = FR  ( current, Poly_Coeffs )
              FuncpR = FpR ( current, Poly_Coeffs )
              If ( debug ) Then
                 Write ( *, '(a,(1pe22.15,1x,1pe22.15))' ) 'FuncR  = ', FuncR
                 Write ( *, '(a,(1pe22.15,1x,1pe22.15))' ) 'FuncpR = ', FuncpR
              End If
              If ( ( abs ( FuncpR%RE ) .lt. tol )  .and.  ( abs ( FuncpR%IM ) .lt. tol ) ) Then
                 Error Stop "Polish_Root: Real coefficient function prime is 0.0"
              End If
              next = current - ( FuncR / FuncpR )
              If ( debug ) Then
                 Write ( *, '(a,(1pe22.15,1x,1pe22.15))' ) 'next   = ', next
              End If
              If ( abs ( next - current ) .lt. tol ) Then
                 converged = .true.
                 Exit
              Else
                 converged = .false.
                 current = next
              End If
           End Do
!
        Type Is ( COMPLEX(KIND=rkind) )
!
           Do
              FuncC  = FC  ( current, Poly_Coeffs )
              FuncpC = FpC ( current, Poly_Coeffs )
              If ( debug ) Then
                 Write ( *, '(a,(1pe22.15,1x,1pe22.15))' ) 'FuncC  = ', FuncC
                 Write ( *, '(a,(1pe22.15,1x,1pe22.15))' ) 'FuncpC = ', FuncpC
              End If
              If ( ( abs ( FuncpR%RE ) .lt. tol )  .and.  ( abs ( FuncpR%IM ) .lt. tol ) ) Then
                 Error Stop "Polish_Root: Complex coefficient function prime is 0.0"
              End If
              next = current - ( FuncC / FuncpC )
              If ( debug ) Then
                 Write ( *, '(a,(1pe22.15,1x,1pe22.15))' ) 'next   = ', next
              End If
              If ( abs ( next - current ) .lt. tol ) Then
                 converged = .true.
                 Exit
              Else
                 converged = .false.
                 current = next
              End If
           End Do
!
        Class Default
!
           Error Stop "Polish_Root: Poly_Coeffs were neither Real(KIND=rkind) or Complex(KIND=rkind)"
!
     End Select
!
! Return the polished root
!
     New_Root = next
!
  End    Procedure Polish_Root
!
!====================================================================================================
! Function with real coefficients
!====================================================================================================
!
  Function FR ( x, C ) Result ( Func )
!
    Implicit None
!
    Complex(KIND=rkind),            Intent(in) :: x
    Real(KIND=rkind), Dimension(:), Intent(in) :: C
!
    Integer(KIND=ikind)                        :: degree, exp
    Complex(KIND=rkind)                        :: Func
!
    degree = Size(C) - 1
!
    Func = 0.0_rkind
    Do exp = degree, 0, -1
       Func = Func + ( C(degree-exp+1)*(x**exp) )
    End Do
!
  End Function FR
!
!====================================================================================================
! Function prime with real coefficients
!====================================================================================================
!
  Function FpR ( x, C ) Result ( Func )
!
    Implicit None
!
    Complex(KIND=rkind),            Intent(in) :: x
    Real(KIND=rkind), Dimension(:), Intent(in) :: C
!
    Integer(KIND=ikind)                        :: degree, exp
    Complex(KIND=rkind)                        :: Func
!
    degree = Size(C) - 1
!
    Func = 0.0_rkind
    Do exp = degree-1, 0, -1
       Func = Func + ( (exp+1)*C(degree-exp)*(x**exp) )
    End Do
!
  End Function FpR
!
!====================================================================================================
! Function with complex coefficients
!====================================================================================================
!
  Function FC ( x, C ) Result ( Func )
!
    Implicit None
!
    Complex(KIND=rkind),               Intent(in) :: x
    Complex(KIND=rkind), Dimension(:), Intent(in) :: C
!
    Integer(KIND=ikind)                           :: degree, exp
    Complex(KIND=rkind)                           :: Func
!
    degree = Size(C) - 1
!
    Func = 0.0_rkind
    Do exp = degree, 0, -1
       Func = Func + ( C(degree-exp+1)*(x**exp) )
    End Do
!
  End Function FC
!
!====================================================================================================
! Function prime with complex coefficients
!====================================================================================================
!
  Function FpC ( x, C ) Result ( Func )
!
    Implicit None
!
    Complex(KIND=rkind),               Intent(in) :: x
    Complex(KIND=rkind), Dimension(:), Intent(in) :: C
!
    Integer(KIND=ikind)                           :: degree, exp
    Complex(KIND=rkind)                           :: Func
!
    degree = Size(C) - 1
!
    Func = 0.0_rkind
    Do exp = degree-1, 0, -1
       Func = Func + ( (exp+1)*C(degree-exp)*(x**exp) )
    End Do
!
  End Function FpC
!
!====================================================================================================
!
End Submodule polish_root_smod
