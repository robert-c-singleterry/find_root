Module function_mod
!
  Use kind_parameters_mod
!
  Implicit None
!
  Private
  Public :: Linear_Function,   Quadratic_Function,   Cubic_Function
  Public :: Linear_Function_P, Quadratic_Function_P, Cubic_Function_P
!
  Interface
!
     Module Function Linear_Function      ( x ) Result ( ans )
       Implicit None
       Real(KIND=rkind), Intent(in) :: x
       Real(KIND=rkind)             :: ans
     End    Function Linear_Function
!
     Module Function Quadratic_Function   ( x ) Result ( ans )
       Implicit None
       Real(KIND=rkind), Intent(in) :: x
       Real(KIND=rkind)             :: ans
     End    Function Quadratic_Function
!
     Module Function Cubic_Function       ( x ) Result ( ans )
       Implicit None
       Real(KIND=rkind), Intent(in) :: x
       Real(KIND=rkind)             :: ans
     End    Function Cubic_Function
!
     Module Function Linear_Function_P    ( x ) Result ( ans )
       Implicit None
       Real(KIND=rkind), Intent(in) :: x
       Real(KIND=rkind)             :: ans
     End    Function Linear_Function_P
!
     Module Function Quadratic_Function_P ( x ) Result ( ans )
       Implicit None
       Real(KIND=rkind), Intent(in) :: x
       Real(KIND=rkind)             :: ans
     End    Function Quadratic_Function_P
!
     Module Function Cubic_Function_P     ( x ) Result ( ans )
       Implicit None
       Real(KIND=rkind), Intent(in) :: x
       Real(KIND=rkind)             :: ans
     End    Function Cubic_Function_P
!
  End Interface
!
End Module function_mod
