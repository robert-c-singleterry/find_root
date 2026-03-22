# Description

Finds the roots of a function between [A,B].  The function in question is in a seperate module and can be of only 1 variable.  Currrently, only the Newton root finding algorithm and the false position root finding algorithm are used.  The default tolerance of 10^(-6) is used or it can be an optional argument. A debug flag can be set to allow each iteration to be printed out.

Of course, [A, B] must be chossen WISELY!!!!  This program does not help with the selection of A or B.

If a root is not found between [A,B], an error stop is generated.  For the false position algorithm, if |F(A)-F(B)| = 0.0, then an error stop is generated.  For the Newton algorithm, if F'(x) = 0.0, then an error stop is generated.

# Objects Created

Objects created: Find_Root_Data

Public functions:
- Find_Root ( A, B, F, FP, tolerence=, debug= )
   * A         - rkind: left  most boundary of the root finding search
   * B         - rkind: right most boundary of the root finding search
   * F         - Pointer(Newton_Func): pointer to the Newton Function to find the root of
   * FP        - Pointer(Newton_Func_P): pointer to the derivative of F needed for the Newton algorithm
   * tolerance - rkind, Optional: a tolerance if different from 10^(-6)
   * debug     - Logical, Optional: a debug flag,  If absent or the flag is .false., no debug is written.
- Find_Root ( A, B, FF, tolerence=, debug= )
   * A         - rkind: left  most boundary of the root finding search
   * B         - rkind: right most boundary of the root finding search
   * FF        - Pointer(False_Func): pointer to the false position function to find the root of
   * tolerance - rkind, Optional: a tolerance if different from 10^(-6)
   * debug     - Logical, Optional: a debug flag,  If absent or the flag is .false., no debug is written.

Public subroutines:
- none

Public data:
- none

Public Procedure Pointers:
- False_Func
- Newton_Func
- Newton_Func_P

# Use

Three program/module are needed.  The Module and Submodule can be combined into a single Module, but if the functions are numerous or complicated, this can become less protable.

Main Program:
```fortran
Use kind_parameters_mod
Use find_root_data_mod
Use function_mod
!
Real(KIND=rkind) :: Root, tol=1.0e-10_rkind
Logical          :: debug = .true.
!
Procedure ( False_Func    ), Pointer :: FF  => null()
Procedure ( Newton_Func   ), Pointer :: NF  => null()
Procedure ( Newton_Func_P ), Pointer :: NFP => null()
!
Type ( Find_Root_Data ) :: FRD
!
NF  => Linear_Function
NFP => Linear_Function_P
Root = FRD%Find_Root ( A, B, NF, NFP, tolerance=tol, debug=debug )   ! tol= and debug= are optional arguments
!
FF => Linear_Function
Root = FRD%Find_Root ( A, B, FF,      tolerance=tol, debug=debug )   ! tol= and debug= are optional arguments
```

Function Module:
```fortran
Module function_mod
!
  Use kind_parameters_mod
!
  Private
  Public :: Linear_Function, Linear_Function_P
!
  Interface
     Module Function Linear_Function ( x ) Result ( ans )
        Real(KIND=rkind), Intent(in) :: x
        Real(KIND=rkind)             :: ans
     End Function Linear_Function
     Module Function Linear_Function_P ( x ) Result ( ans )
        Real(KIND=rkind), Intent(in) :: x
        Real(KIND=rkind)             :: ans
     End Function Linear_Function_P
  End Interface
!
End Module function_mod
```

Function Submodule (NOTE: while the Fortran standard says this submodule name is unimportant to other modules, in FPM, if this submodule has the same name as ANY other submodule, then FPM fails in version 10.1):
```fortran
Submodule ( function_mod ) function_smod
!
  Use kind_parameters_mod
!
Contains
!
  Interface
     Module Procedure Linear_Function
        ans = 4.0_rkind * x - 16.0_rkind
     End Procedure Linear_Function
     Module Procedure Linear_Function_P ( x ) Result ( ans )
        ans = 4.0_rkind
     End Procedure Linear_Function_P
  End Interface
!
End Submodule function_smod
```

# Called Objects

- kind_parameters_mod

# Testing

No extra testing is performed, but example results are in a MathCAD Prime sheet in the Testing_Documentation directory.

# Left to do

1. Create a table based version of these root finding algorithms
2. Clean up the abstract function interface to a function and its derivative
3. Impliment 2 and 3 variable algorithms
4. Some way to move the functions to the module and use a setter to set them?
   - A
   - B
   - tolerance
   - debug
   - FF
   - NF
   - NFP
   