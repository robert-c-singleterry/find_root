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
     Procedure, Private ::              Newton_Root_Find, False_Position_Root_Find
     Generic,   Public  :: Find_Root => Newton_Root_Find, False_Position_Root_Find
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
  End Interface
!
End Module find_root_data_mod
