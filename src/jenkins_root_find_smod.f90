Submodule ( find_root_data_mod ) jenkins_root_find_smod
!
  Implicit None
!
Contains
!
!====================================================================================================
!
  Module Procedure Jenkins_Root_Find
!
     Use polyroots_module
!
     Integer(KIND=ikind)                         :: istat, root
     Real(KIND=rkind)                            :: tol
     Real(KIND=rkind), Allocatable, Dimension(:) :: coeffs_real, coeffs_imag
     Real(KIND=rkind), Allocatable, Dimension(:) :: roots_real,  roots_imag
     Character(LEN=1024)                         :: degree, found
     Logical                                     :: error, nocheck_flag, debug_flag
!
!****************************************************************************************************
! Set tolerance for convergence and check
!****************************************************************************************************
!
     If ( Present ( tolerance ) ) Then
        tol = tolerance
     Else
        tol = 1.0e-6_rkind
     End If
!
!****************************************************************************************************
! Set nocheck flag
!****************************************************************************************************
!
     If ( Present ( nocheck ) ) Then
        nocheck_flag = nocheck
     Else
        nocheck_flag = .false.
     End If
!
!****************************************************************************************************
! Set debug flag
!****************************************************************************************************
!
     If ( Present ( debug ) ) Then
        debug_flag = debug
     Else
        debug_flag = .false.
     End If
!
!****************************************************************************************************
!****************************************************************************************************
! Select the type based on the coefficients passed (REAL or COMPLEX)
!****************************************************************************************************
!****************************************************************************************************
!
     Select Type ( Poly_Coeffs )
!
!****************************************************************************************************
!****************************************************************************************************
! If the coefficients are real
!****************************************************************************************************
!****************************************************************************************************
!
        Type Is ( Real(KIND=rkind) )
!
!****************************************************************************************************
! Allocate the real coefficients and set
! Allocate the real and imaginary roots
!****************************************************************************************************
!
           Allocate ( coeffs_real(Size(Poly_Coeffs)  ), source=Poly_Coeffs )
           Allocate ( roots_real (Size(Poly_Coeffs)-1), source=0.0_rkind   )
           Allocate ( roots_imag (Size(Poly_Coeffs)-1), source=0.0_rkind   )
!
!****************************************************************************************************
! Find the roots
!****************************************************************************************************
!
           Call rpoly ( coeffs_real, Size(Poly_Coeffs)-1, roots_real, roots_imag, istat )
!
!****************************************************************************************************
! Check the status
!****************************************************************************************************
!
           If      ( istat .eq. -1 ) Then
              Error Stop "Jenkins_Root_Find: rpoly failure - Leading polynomial coefficient is 0"
           Else If ( istat .eq. -2 ) Then
              Error Stop "Jenkins_Root_Find: rpoly failure - No roots found"
           Else If ( istat .gt. 0 ) Then
              Write ( found,  '(i0)' ) istat
              Write ( degree, '(i0)' ) Size(Poly_Coeffs) - 1
              Error Stop "Jenkins_Root_Find: rpoly failure - not all roots found. Found " // trim(found) // " out of " // trim(degree)
           End If
!
!****************************************************************************************************
!****************************************************************************************************
! If the coefficients are complex
!****************************************************************************************************
!****************************************************************************************************
!
        Type Is ( Complex(KIND=rkind) )
!
!****************************************************************************************************
! Allocate the real and imaginary coefficients and set
! Allocate the real and imaginary roots
!****************************************************************************************************
!
           Allocate ( coeffs_real(Size(Poly_Coeffs)  ), source=Poly_Coeffs%RE )
           Allocate ( coeffs_imag(Size(Poly_Coeffs)  ), source=Poly_Coeffs%IM )
           Allocate ( roots_real (Size(Poly_Coeffs)-1), source=0.0_rkind      )
           Allocate ( roots_imag (Size(Poly_Coeffs)-1), source=0.0_rkind      )
!
!****************************************************************************************************
! Find the roots
!****************************************************************************************************
!
           Call cpoly ( coeffs_real, coeffs_imag, Size(Poly_Coeffs)-1, roots_real, roots_imag, error )
!
!****************************************************************************************************
! Check the status
!****************************************************************************************************
!
           If ( error ) Then
              Error Stop "Jenkins_Root_Find: cpoly failure - nothing more specific"
           End If
!
!****************************************************************************************************
!****************************************************************************************************
! If the coefficients are not real or complex
!****************************************************************************************************
!****************************************************************************************************
!
        Class Default
!
           Error Stop "Jenkins_Root_Find: passed polynomial coefficients were not rkind real or complex"
!
!****************************************************************************************************
!****************************************************************************************************
! End of Select
!****************************************************************************************************
!****************************************************************************************************
!
     End Select
!
!****************************************************************************************************
! Combine the real and imaginary parts into a complex type
!****************************************************************************************************
!
     Allocate ( roots(Size(Poly_Coeffs)-1) )
     roots = cmplx ( roots_real, roots_imag )
     If ( debug_flag ) Then
        Do root = 1, Size(Poly_Coeffs)-1
           Write ( *, '(a,i2,a,(1pe22.15,1x,1pe22.15))' ) 'Initial  root ', root, ' = ', roots(root)
        End Do
     End If
!
!****************************************************************************************************
! Use newton to polish roots
!****************************************************************************************************
!
     Do root = 1, Size(Poly_Coeffs)-1
        roots(root) = FRD%Polish_Root ( Poly_Coeffs, roots(root), tol, debug_flag )
        If ( debug_flag ) Then
           Write ( *, '(a,i2,a,(1pe22.15,1x,1pe22.15))' ) 'Polished root ', root, ' = ', roots(root)
        End If
     End Do
!
!****************************************************************************************************
! Check roots
!****************************************************************************************************
!
     If ( .not. nocheck_flag ) Then
        Do root = 1, Size(Poly_Coeffs)-1
           If ( .not. FRD%Check_Root ( Poly_Coeffs, roots(root), tol, debug_flag ) ) Then
              Error Stop "Jenkins_Root_Find: Check_Root failed"
           End If
        End Do
     End If
!
!****************************************************************************************************
! Deallocate memory for gfortran
!****************************************************************************************************
!
     If ( Allocated ( coeffs_real ) ) Deallocate ( coeffs_real )
     If ( Allocated ( coeffs_real ) ) Deallocate ( roots_real  )
     If ( Allocated ( coeffs_imag ) ) Deallocate ( coeffs_imag )
     If ( Allocated ( roots_imag  ) ) Deallocate ( roots_imag  )
!
!****************************************************************************************************
! End of the procedure
!****************************************************************************************************
!
  End    Procedure Jenkins_Root_Find
!
!====================================================================================================
!
End Submodule jenkins_root_find_smod
