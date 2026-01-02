Submodule ( find_root_data_mod ) newton_root_find_smod
!
  Implicit None
!
Contains
!
  Module Procedure Newton_Root_Find
!
     Integer(KIND=ikind) :: iteration
     Real(KIND=rkind)    :: x, fx, fxp, tol
     Logical             :: debug_flag, converged
!
! Set debug flag
!
     If ( Present ( debug ) ) Then
        debug_flag = debug
     Else
        debug_flag = .false.
     End If
!
! Set tolerance for convergence
!
     If ( Present ( tolerance ) ) Then
        tol = tolerance
     Else
        tol = 1.0e-6_rkind
     End If
!
! Set the first root as Guess
!
     x = A
!
! Set iteration count to 0 and a not converged solution
!
     converged  = .false.
     iteration = 0_ikind
!
! Loop forever
!
     Do
!
! Set the function values at the current root
!
        fx  = F (x)
        fxp = FP(x)
!
! Evaluate the next root but only if FP(x) .ne. 0.0
!
        If ( fxp .ne. 0.0_rkind ) Then
           root = x - ( fx / fxp )
           iteration = iteration + 1
        Else
           Write ( *, '(a,1pe14.7,a)' ) 'The function derivative at ', x, ' is 0.0'
           Error Stop "Newton_Root_Find - Abort"
        End If
!
! Check for convergence
!
        If ( abs ( root - x ) .lt. tol ) Then
           converged = .true.
           Exit
        Else
           converged = .false.
           x = root
           If ( x .gt. B ) Then
              Exit
           End If
        End If
!
     End Do
!
! Converged?
!
     If ( .not. converged ) Then
        Write ( *, '(a,2(1pe14.7,1x))' ) 'Root not found between [A,B] -> ', A, B
        Error Stop "Newton_Root_Find - Abort"
     End If
!
! Print out debug
!
     If ( debug_flag ) Then
        Write ( *, '(a,i10,1x,3(1pe22.15,1x))' ) 'Debug: iterations,A,B,root: ', iteration, A, B, root
     End If
!
  End Procedure Newton_Root_Find
!
End Submodule newton_root_find_smod
