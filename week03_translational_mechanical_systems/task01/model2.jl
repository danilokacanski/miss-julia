using Plots, DifferentialEquations

function pobuda(x)
    t = rem(x,5)
    y = 4*t .* (t<=1) +
        4 .* ((t>1) .& (t<=2)) +
        (-2 * t + 8) .* ((t>2) .& (t<=3)) +
        2 .* ((t>3) .& (t<=4)) +
        (-2 * t + 10) .* ((t>4) .& (t<=5))
end

function sistem2!(dx, x, p, t)
    m1, m2, c1, c2, c3, k1, k2 = p
    f = pobuda(t)

    dx[1] = x[2]
    dx[2] = 1 / m1 * (f + c1 * (x[4] - x[2]) - k1 * x[1])
    dx[3] = x[4]
    dx[4] = - 1 / m2 * (c1 * (x[4] - x[2]) + (c2 + c3) * x[4] + k2 * x[3])
end

t = (0.0, 10.0)
p = (10.0, 15.0, 20.0, 20.0, 20.0, 40.0, 40.0)
x0 = [0.0, 0.0, 0.0, 0.0]
prob = ODEProblem(sistem2!, x0, t, p)
sol = solve(prob)
plot(sol, vars=(0,1), lw=2, xlabel="t [s]")