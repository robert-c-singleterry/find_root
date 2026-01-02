Submodule ( find_root_data_mod ) false_position_root_find_smod
!
  Implicit None
!
Contains
!
  Module Procedure False_Position_Root_Find
!
     Integer(KIND=ikind) :: iteration
     Real(KIND=rkind)    :: xa, xb, fxa, fxb, tol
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
! Set the first backet
!
     xa = A
     xb = B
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
        fxa = F(xa)
        fxb = F(xb)
!
! Functions must be of opposite sign
!
        If ( fxb*fxa .gt. 0.0_rkind ) Then
           Write ( *, '(2(a,2(1pe14.7,1x)))' ) 'The function values at A and B are of the same sign and do not bracket a root: a,f(a) = ', xa, fxa, '      b, f(b) = ', xb, fxb
           Error Stop "False_Position_Root_Find abort"
        End If
!
! Evaluate the next root but only if F(b)-F(a) .ne. 0.0
!
        If ( abs(fxb-fxa) .ne. 0.0_rkind ) Then
           root = ( xa*fxb - xb*fxa ) / ( fxb - fxa )
           iteration = iteration + 1
        Else
           Write ( *, '(2(a,2(1pe14.7,1x)))' ) 'The function at a and b is zero: a,f(a) = ', xa, fxa, '     b, f(b) = ', xb, fxb
           Error Stop "False_Position_Root_Find - Abort"
        End If
!
! Check for convergence
!
        If ( abs(F(root)) .lt. tol ) Then
           converged = .true.
           Exit
        Else
           converged = .false.
           If ( fxa*F(root) .gt. 0.0_rkind ) Then
              xa = root
           Else If ( fxa*F(root) .lt. 0.0_rkind ) Then
              xb = root
           Else
              converged = .true.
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
        Error Stop "False_Position_Root_Find - Abort"
     End If
!
! Print out debug
!
     If ( debug_flag ) Then
        Write ( *, '(a,i10,1x,3(1pe22.15,1x))' ) 'Debug: iterations,A,B,root: ', iteration, A, B, root
     End If
!
  End Procedure False_Position_Root_Find
!
End Submodule false_position_root_find_smod
