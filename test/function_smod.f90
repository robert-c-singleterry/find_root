Submodule ( function_mod ) function_smod
!
  Implicit None
!
Contains
!
  Module Procedure Linear_Function
     ans = 4.0_rkind*x - 16.0_rkind
  End    Procedure Linear_Function
!
  Module Procedure Linear_Function_P
     ans = 4.0_rkind
  End    Procedure Linear_Function_P
!
  Module Procedure Quadratic_Function
     ans = 1.0_rkind*x*x - 1.0_rkind*x - 6.0_rkind
  End    Procedure Quadratic_Function
!
  Module Procedure Quadratic_Function_P
     ans = 2.0_rkind*x - 1.0_rkind
  End    Procedure Quadratic_Function_P
!
  Module Procedure Cubic_Function
     ans = 1.0_rkind*x*x*x - 6.0_rkind*x*x +11.0_rkind*x - 6.0_rkind
  End    Procedure Cubic_Function
!
  Module Procedure Cubic_Function_P
     ans = 3.0_rkind*x*x - 12.0_rkind*x + 11.0_rkind
  End    Procedure Cubic_Function_P
!
End Submodule function_smod
