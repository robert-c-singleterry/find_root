# Description

## Functions:

Finds the roots of a function between [A,B].  The function in question is in a seperate module and can be of only 1 variable.  Currrently, only the Newton root finding algorithm and the false position root finding algorithm are used.  The default tolerance of 10^(-6) is used or it can be an optional argument. A debug flag can be set to allow each iteration to be printed out.

Of course, [A, B] must be chossen WISELY!!!!  This program does not help with the selection of A or B.

If a root is not found between [A,B], an error stop is generated.  For the false position algorithm, if |F(A)-F(B)| = 0.0, then an error stop is generated.  For the Newton algorithm, if F'(x) = 0.0, then an error stop is generated.

## Coefficients for a polynomial of degree n

The Jenkins algorithm is used for real and complex coefficients of any polynomial of 1 variable.  While the Jenkins algorithm isn't the most accurate, the output of that algorithm is then polished through the newton algorithm.  The roots are then checked to ensure that the roots that actually have real and imaginary parts that are less then the input tolerance.  The Williams code I use (see fpm.toml) sets a limit to a 100 degree polynomial

# Objects Created

Objects created: Find_Root_Data

Public functions:
- Find_Root ( A, B, F, FP, tolerence=, debug= )
   * A         - rkind: left  most boundary of the root finding search
   * B         - rkind: right most boundary of the root finding search
   * F         - Pointer(Newton_Func): pointer to the Newton Function to find the root of
   * FP        - Pointer(Newton_Func_P): pointer to the derivative of F needed for the Newton algorithm
   * tolerance - rkind, Optional: a tolerance if different from 10^(-6)
   * debug     - Logical, Optional: a debug flag, If absent or the flag is .false., no debug is written.
   * Results   - rkind: real root between [A,B]
- Find_Root ( A, B, FF, tolerence=, debug= )
   * A         - rkind: left  most boundary of the root finding search
   * B         - rkind: right most boundary of the root finding search
   * FF        - Pointer(False_Func): pointer to the false position function to find the root of
   * tolerance - rkind, Optional: a tolerance if different from 10^(-6)
   * debug     - Logical, Optional: a debug flag, If absent or the flag is .false., no debug is written.
   * Results   - rkind: real root between [A,B]
- Find_Root ( Poly_Coeffs, tolerence=, debug= )
   * Poly_Coeffs - rkind: a real or complex array of coefficients from highest degree to lowest degree
   * tolerance   - rkind, Optional: a tolerance if different from 10^(-6)
   * debug       - Logical, Optional: a debug flag, If absent or the flag is .false., no debug is written.
   * Results     - rkind,optional,dimen(:): complex array of roots sized by degree

Public subroutines:
- none

Public data:
- none

Public Procedure Pointers:
- False_Func
- Newton_Func
- Newton_Func_P

# Use

Up to three program/module are needed if a function is used.  The Module and Submodule can be combined into a single Module, but if the functions are numerous or complicated, this can become less portable.

Main Program:
```fortran
Use kind_parameters_mod
Use find_root_data_mod
Use function_mod
!
Real(KIND=rkind) :: Root, tol=1.0e-14_rkind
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

For the polynomial coefficient solution, just a single array (real or complex) is used.  The order of the array from 1 to degree of the polynomial + 1 is:
- 1: degree n
- 2: degree n-1
- 3: degree n-2

...

- n: degree 1
- n+1: degree 0
```fortran
Use kind_parameters_mod
Use find_root_data_mod
!
! Solve for x in 3x^5 + 2x^4 + 0x^3 + 5x^2 + 2x^1 + 7x^0 = 0
!
Real(KIND=rkind)                               :: tol=1.0e-14_rkind
Real(KIND=rkind),                 Dimension(6) :: Mcof = [ +3.0_rkind, +2.0_rkind, +0.0_rkind, +5.0_rkind, +2.0_rkind, +7.0_rkind ]
Complex(KIND=rkind), Allocatable, Dimension(:) :: CRoot
Type ( Find_Root_Data )                        :: FRD
!
CRoot = FRD%Find_Root ( Mcof, tol )
```

# Called Objects

- kind_parameters_mod

# Testing

No extra testing is performed, but example results are in a MathCAD Prime sheet in the Testing_Documentation directory.

# Left to do

1. Clean up the abstract function interface to a function and its derivative
2. Impliment 2 and 3 variable algorithms
3. Some way to move the functions to the module and use a setter to set them?
   - A
   - B
   - tolerance
   - debug
   - FF
   - NF
   - NFP
   