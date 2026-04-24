program lorenz_atmos_demo
    implicit none

    ! ------------------------------------------------------------------
    ! Lorenz atmospheric convection demo
    !
    ! Inspired by:
    ! Edward N. Lorenz, "Deterministic Nonperiodic Flow",
    ! Journal of the Atmospheric Sciences, 1963.
    !
    ! This is not a weather forecast model.
    ! It is a toy atmospheric-convection model showing sensitivity
    ! to initial conditions.
    !
    ! Variables:
    !   x : convective circulation intensity
    !   y : horizontal temperature contrast
    !   z : vertical temperature distortion
    !
    ! Lorenz equations:
    !   dx/dt = sigma * (y - x)
    !   dy/dt = x * (rho - z) - y
    !   dz/dt = x * y - beta * z
    !
    ! Standard chaotic parameters:
    !   sigma = 10
    !   rho   = 28
    !   beta  = 8/3
    ! ------------------------------------------------------------------

    integer, parameter :: dp = selected_real_kind(15, 300)
    integer :: i, nsteps
    real(dp) :: dt, t
    real(dp) :: sigma, rho, beta
    real(dp) :: x1, y1, z1
    real(dp) :: x2, y2, z2
    real(dp) :: sep

    character(len=*), parameter :: outfile = "lorenz_output.csv"

    sigma = 10.0_dp
    rho   = 28.0_dp
    beta  = 8.0_dp / 3.0_dp

    dt = 0.01_dp
    nsteps = 10000

    ! Two almost-identical starting states.
    x1 = 1.0_dp
    y1 = 1.0_dp
    z1 = 1.0_dp

    x2 = 1.000001_dp
    y2 = 1.0_dp
    z2 = 1.0_dp

    open(unit=10, file=outfile, status="replace", action="write")

    write(10,'(a)') "step,time,x1,y1,z1,x2,y2,z2,separation"

    t = 0.0_dp

    do i = 0, nsteps
        sep = sqrt((x2 - x1)**2 + (y2 - y1)**2 + (z2 - z1)**2)

        write(10,'(i8,",",f12.5,",",es18.8,",",es18.8,",",es18.8,",",es18.8,",",es18.8,",",es18.8,",",es18.8)') &
            i, t, x1, y1, z1, x2, y2, z2, sep

        call rk4_step(x1, y1, z1, dt, sigma, rho, beta)
        call rk4_step(x2, y2, z2, dt, sigma, rho, beta)

        t = t + dt
    end do

    close(10)

    print *, "Lorenz atmospheric convection demo complete."
    print *, "Output written to: ", outfile
    print *, "Columns: step,time,x1,y1,z1,x2,y2,z2,separation"
    print *, "Try plotting x1 versus z1, or separation versus time."

contains

    subroutine derivs(x, y, z, sigma, rho, beta, dx, dy, dz)
        implicit none
        real(dp), intent(in)  :: x, y, z, sigma, rho, beta
        real(dp), intent(out) :: dx, dy, dz

        dx = sigma * (y - x)
        dy = x * (rho - z) - y
        dz = x * y - beta * z
    end subroutine derivs

    subroutine rk4_step(x, y, z, dt, sigma, rho, beta)
        implicit none
        real(dp), intent(inout) :: x, y, z
        real(dp), intent(in)    :: dt, sigma, rho, beta

        real(dp) :: k1x, k1y, k1z
        real(dp) :: k2x, k2y, k2z
        real(dp) :: k3x, k3y, k3z
        real(dp) :: k4x, k4y, k4z
        real(dp) :: xt, yt, zt

        call derivs(x, y, z, sigma, rho, beta, k1x, k1y, k1z)

        xt = x + 0.5_dp * dt * k1x
        yt = y + 0.5_dp * dt * k1y
        zt = z + 0.5_dp * dt * k1z
        call derivs(xt, yt, zt, sigma, rho, beta, k2x, k2y, k2z)

        xt = x + 0.5_dp * dt * k2x
        yt = y + 0.5_dp * dt * k2y
        zt = z + 0.5_dp * dt * k2z
        call derivs(xt, yt, zt, sigma, rho, beta, k3x, k3y, k3z)

        xt = x + dt * k3x
        yt = y + dt * k3y
        zt = z + dt * k3z
        call derivs(xt, yt, zt, sigma, rho, beta, k4x, k4y, k4z)

        x = x + dt * (k1x + 2.0_dp*k2x + 2.0_dp*k3x + k4x) / 6.0_dp
        y = y + dt * (k1y + 2.0_dp*k2y + 2.0_dp*k3y + k4y) / 6.0_dp
        z = z + dt * (k1z + 2.0_dp*k2z + 2.0_dp*k3z + k4z) / 6.0_dp
    end subroutine rk4_step

end program lorenz_atmos_demo
