Program test
!
  Use kind_parameters_mod
  Use find_root_data_mod
  Use function_mod
!
  Implicit None
!
  Integer(KIND=ikind), Parameter                      :: Ldimen = 1
  Integer(KIND=ikind), Parameter                      :: Qdimen = 2
  Integer(KIND=ikind), Parameter                      :: Cdimen = 3
  Integer(KIND=ikind), Parameter                      :: Mdimen = 5
!
  Real(KIND=rkind),    Parameter, Dimension(Ldimen)   :: Lans = [ +4.0_rkind                         ]
  Real(KIND=rkind),    Parameter, Dimension(Ldimen)   :: LA   = [ -5.0_rkind                         ]
  Real(KIND=rkind),    Parameter, Dimension(Ldimen)   :: LB   = [ +9.0_rkind                         ]
!
  Real(KIND=rkind),    Parameter, Dimension(Qdimen)   :: Qans = [ -2.0_rkind, +3.0_rkind             ]
  Real(KIND=rkind),    Parameter, Dimension(Qdimen)   :: QA   = [ -5.0_rkind, +2.0_rkind             ]
  Real(KIND=rkind),    Parameter, Dimension(Qdimen)   :: QB   = [ +1.0_rkind, +9.0_rkind             ]
!
  Real(KIND=rkind),    Parameter, Dimension(Cdimen)   :: Cans = [ +1.0_rkind, +2.0_rkind, +3.0_rkind ]
  Real(KIND=rkind),    Parameter, Dimension(Cdimen)   :: CA   = [ +0.4_rkind, +1.6_rkind, +2.6_rkind ]
  Real(KIND=rkind),    Parameter, Dimension(Cdimen)   :: CB   = [ +1.4_rkind, +2.4_rkind, +9.0_rkind ]
!
  Complex(KIND=rkind), Parameter, Dimension(Mdimen)   :: Mans = [                                                      &
                                                                  (+7.934999090954018E-01_rkind,+9.378992243127479E-01_rkind), &
                                                                  (+7.934999090954018E-01_rkind,-9.378992243127479E-01_rkind), &
                                                                  (-3.448859291072657E-01_rkind,+9.325204739110261E-01_rkind), &
                                                                  (-3.448859291072657E-01_rkind,-9.325204739110261E-01_rkind), &
                                                                  (-1.563894626642939E+00_rkind,+0.000000000000000E+00_rkind)  &
                                                                 ]
  Real(KIND=rkind),    Parameter, Dimension(Mdimen+1) :: Mcof = [ +3.0_rkind, +2.0_rkind, +0.0_rkind, +5.0_rkind, +2.0_rkind, +7.0_rkind ]
!
  Integer(KIND=ikind)                                 :: i
  Real(KIND=rkind)                                    :: tol, Root
  Complex(KIND=rkind), Allocatable, Dimension(:)      :: CRoot
  Logical                                             :: debug = .false.
!
  Procedure ( False_Func    ), Pointer                :: FF  => null()
  Procedure ( Newton_Func   ), Pointer                :: NF  => null()
  Procedure ( Newton_Func_P ), Pointer                :: NFP => null()
  Type ( Find_Root_Data )                             :: FRD
!
!====================================================================================================
! Newton Linear
!====================================================================================================
!
  NF  => Linear_Function
  NFP => Linear_Function_P
  tol = 1.0e-14_rkind
  Do i = 1, Ldimen
     Root = FRD%Find_Root ( LA(i), LB(i), NF, NFP, tol, debug )
     If ( abs ( Root - Lans(i) ) .gt. tol ) Then
        Error Stop "Newton Linear Function root finding failed"
     End If
  End Do
  If ( debug ) Then
     Write ( *, '(a)' ) 'Newton Linear Function passed'
  End If
!
!====================================================================================================
! False Position Linear
!====================================================================================================
!
  FF  => Linear_Function
  tol = 1.0e-14_rkind
  Do i = 1, Ldimen
     Root = FRD%Find_Root ( LA(i), LB(i), FF, tol, debug )
     If ( abs ( Root - Lans(i) ) .gt. tol ) Then
        Error Stop "False Position Linear Function root finding failed"
     End If
  End Do
  If ( debug ) Then
     Write ( *, '(a)' ) 'False Position Linear Function passed'
  End If
!
!====================================================================================================
! Newton Quadratic
!====================================================================================================
!
  NF  => Quadratic_Function
  NFP => Quadratic_Function_P
  tol = 1.0e-14_rkind
  Do i = 1, Qdimen
     Root = FRD%Find_Root ( QA(i), QB(i), NF, NFP, tol, debug )
     If ( abs ( Root - Qans(i) ) .gt. tol ) Then
        Error Stop "Newton Quadratic Function root finding failed"
     End If
  End Do
  If ( debug ) Then
     Write ( *, '(a)' ) 'Newton Quadratic Function passed'
  End If
!
!====================================================================================================
! False Position Quadratic
!====================================================================================================
!
  FF  => Quadratic_Function
  tol = 1.0e-14_rkind
  Do i = 1, Qdimen
     Root = FRD%Find_Root ( QA(i), QB(i), FF, tol, debug )
     If ( abs ( Root - Qans(i) ) .gt. tol ) Then
        Error Stop "False Position Quadratic Function root finding failed"
     End If
  End Do
  If ( debug ) Then
     Write ( *, '(a)' ) 'False Position Quadratic Function passed'
  End If
!
!====================================================================================================
! Newton Cubic
!====================================================================================================
!
  NF  => Cubic_Function
  NFP => Cubic_Function_P
  tol = 1.0e-14_rkind
  Do i = 1, Cdimen
     Root = FRD%Find_Root ( CA(i), CB(i), NF, NFP, tol, debug )
     If ( abs ( Root - Cans(i) ) .gt. tol ) Then
        Error Stop "Newton Cubic Function root finding failed"
     End If
  End Do
  If ( debug ) Then
     Write ( *, '(a)' ) 'Newton Cubic Function passed'
  End If
!
!====================================================================================================
! False Position Cubic
!====================================================================================================
!
  FF  => Cubic_Function
  tol = 1.5e-14_rkind
  Do i = 1, Cdimen
     Root = FRD%Find_Root ( CA(i), CB(i), FF, tol, debug )
     If ( abs ( Root - Cans(i) ) .gt. tol ) Then
        Error Stop "False Position Cubic Function root finding failed"
     End If
  End Do
  If ( debug ) Then
     Write ( *, '(a)' ) 'False Position Cubic Function passed'
  End If
!
!====================================================================================================
! Jenkins 5th degree
!====================================================================================================
!
  tol = 2.0e-14_rkind
  CRoot = FRD%Find_Root ( Mcof, tol, .false., debug )
  If ( debug ) Then
     Write ( *, '(a)' ) 'Jenkins algorithm finished'
  End If
  Do i = 1, Mdimen
     If ( abs ( CRoot(i) - Mans(i) ) .gt. tol ) Then
        Error Stop "Jenkins 5th degree Function root finding failed"
     End If
  End Do
!
  Print *, "Test passed."
!
End Program test
