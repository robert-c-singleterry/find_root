Module find_root_data_mod
!
  Use kind_parameters_mod
!
  Implicit None
!
  Private
  Public :: Find_Root_Data, Newton_Func, Newton_Func_P, False_Func
!
  Type Find_Root_Data
     Private
  Contains
     Procedure, Private ::              Newton_Root_Find, False_Position_Root_Find, Jenkins_Root_Find
     Generic,   Public  :: Find_Root => Newton_Root_Find, False_Position_Root_Find, Jenkins_Root_Find
     Procedure, Private :: Polish_Root
     Procedure, Private :: Check_Root
  End Type Find_Root_Data
!
  Abstract Interface
!
     Function Newton_Func ( X ) Result ( ans )
       Use kind_parameters_mod
       Implicit None
       Real(KIND=rkind), Intent(in) :: X
       Real(KIND=rkind)             :: ans       
     End Function Newton_Func
!
     Function Newton_Func_P ( X ) Result ( ans )
       Use kind_parameters_mod
       Implicit None
       Real(KIND=rkind), Intent(in) :: X
       Real(KIND=rkind)             :: ans       
     End Function Newton_Func_P
!
     Function False_Func ( X ) Result ( ans )
       Use kind_parameters_mod
       Implicit None
       Real(KIND=rkind), Intent(in) :: X
       Real(KIND=rkind)             :: ans       
     End Function False_Func
!
  End Interface
!
  Interface
!
     Module Function Newton_Root_Find ( FRD, A, B, F, FP, tolerance, debug ) Result ( root )
       Implicit None
       Class ( Find_Root_Data ),   Intent(inout) :: FRD
       Real(KIND=rkind),           Intent(in)    :: A, B
       Procedure ( Newton_Func ),   Pointer      :: F
       Procedure ( Newton_Func_P ), Pointer      :: FP
       Real(KIND=rkind), Optional, Intent(in)    :: tolerance
       Logical,          Optional, Intent(in)    :: debug
       Real(KIND=rkind)                          :: root
     End Function    Newton_Root_Find
!
     Module Function False_Position_Root_Find ( FRD, A, B, F, tolerance, debug ) Result ( root )
       Implicit None
       Class ( Find_Root_Data ),   Intent(inout) :: FRD
       Real(KIND=rkind),           Intent(in)    :: A, B
       Procedure ( False_Func ),   Pointer       :: F
       Real(KIND=rkind), Optional, Intent(in)    :: tolerance
       Logical,          Optional, Intent(in)    :: debug
       Real(KIND=rkind)                          :: root
     End Function    False_Position_Root_Find
!
     Module Function Jenkins_Root_Find ( FRD, Poly_Coeffs, tolerance, nocheck, debug ) Result ( roots )
       Implicit None
       Class ( Find_Root_Data ),                       Intent(inout) :: FRD
       Class ( * ),                      Dimension(:), Intent(in)    :: Poly_Coeffs
       Real(KIND=rkind), Optional,                     Intent(in)    :: tolerance
       Logical,          Optional,                     Intent(in)    :: nocheck
       Logical,          Optional,                     Intent(in)    :: debug
       Complex(KIND=rkind), Allocatable, Dimension(:)                :: roots
     End Function    Jenkins_Root_Find
!
     Module Function Polish_Root ( FRD, Poly_Coeffs, Old_Root, tol, debug ) Result ( New_Root )
       Implicit None
       Class ( Find_Root_Data ),  Intent(inout) :: FRD
       Class ( * ), Dimension(:), Intent(in)    :: Poly_Coeffs
       Complex(KIND=rkind),       Intent(in)    :: Old_Root
       Real(KIND=rkind),          Intent(in)    :: tol
       Logical,                   Intent(in)    :: debug
       Complex(KIND=rkind)                      :: New_Root
     End Function    Polish_Root
!
     Module Function Check_Root ( FRD, Poly_Coeffs, Root, tol, debug ) Result ( Success )
       Implicit None
       Class ( Find_Root_Data ),  Intent(inout) :: FRD
       Class ( * ), Dimension(:), Intent(in)    :: Poly_Coeffs
       Complex(KIND=rkind),       Intent(in)    :: Root
       Real(KIND=rkind),          Intent(in)    :: tol
       Logical,                   Intent(in)    :: debug
       Logical                                  :: Success
     End Function    Check_Root
!
  End Interface
!
End Module find_root_data_mod
