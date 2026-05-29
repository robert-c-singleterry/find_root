Submodule ( find_root_data_mod ) check_root_smod
!
  Implicit None
!
Contains
!
!====================================================================================================
!
  Module Procedure Check_Root
!
     Complex(KIND=rkind) :: FuncR, FuncC
!
     Select Type ( Poly_Coeffs )
!
        Type Is ( REAL(KIND=rkind) )
!
           FuncR = FR  ( Root, Poly_Coeffs )
           If ( debug ) Then
              Write ( *, '(a,(1pe22.15,1x,1pe22.15),5x,1pe22.15)' ) 'Check Root: ', FuncR, abs(FuncR)
           End If
           If ( abs ( FuncR ) .lt. tol ) Then
              Success = .true.
           Else
              Success = .false.
           End If
!
        Type Is ( COMPLEX(KIND=rkind) )
!
           FuncC = FC  ( Root, Poly_Coeffs )
           If ( debug ) Then
              Write ( *, '(a,(1pe22.15,1x,1pe22.15),5x,1pe22.15)' ) 'Check Root: ', FuncC, abs(FuncC)
           End If
           If ( abs ( FuncC ) .lt. tol ) Then
              Success = .true.
           Else
              Success = .false.
           End If
!
        Class Default
!
           Error Stop "Check_Root: Poly_Coeffs were neither Real(KIND=rkind) or Complex(KIND=rkind)"
!
     End Select
!
  End    Procedure Check_Root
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
!
End Submodule check_root_smod
