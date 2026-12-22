# ============================================================
# Week 09 — Simulation of SISO systems with ControlSystems.jl
#   1) Package installation (lab computers)
#   2) Defining a transfer function
#   3) Choosing the excitation: step, impulse, lsim
#   4) Plotting the results
# ============================================================

# ------------------------------------------------------------
# 1) Package installation (run ONCE in the julia> console)
#
# Lab computer login:  user "julia", password "julia123"
#
# a) Proxy (lab computers only; skip at home):
#    ENV["HTTP_PROXY"]  = "http://192.168.77.100:8080"
#    ENV["HTTPS_PROXY"] = "http://192.168.77.100:8080"
#
# b) Add packages:
#    using Pkg
#    Pkg.add(["ControlSystems", "Plots"])
#
# If the installation fails in the lab, call the administrator (ext. 2247).
# ------------------------------------------------------------

using ControlSystems, Plots

# ------------------------------------------------------------
# 2) Defining a transfer function
# Coefficients go from the highest power of s down to the constant term:
#   G(s) = 38 / (s^2 + 5s + 6)
# A missing power has coefficient 0, e.g. 1/s -> tf([1.0], [1.0, 0])
# ------------------------------------------------------------
G = tf([38.0], [1.0, 5, 6])
t = 0:0.01:12            # 1201 time instants, step 0.01 s

# ------------------------------------------------------------
# 3) Choosing the excitation
#   step    -> unit step response
#   impulse -> Dirac impulse response
#   lsim    -> arbitrary input, here u(t) = |sin(pi*t/3)|
# For a SISO system the input matrix needs ONE row -> reshape(u, 1, :)
# :zoh holds the input value until the next sample.
# ------------------------------------------------------------
r1 = step(G, t)
r2 = impulse(G, t)
u = abs.(sin.(pi .* t ./ 3))
r3 = lsim(G, reshape(u, 1, :), t; method=:zoh)

# ------------------------------------------------------------
# 4) Plotting the results (.t = time, .y = output, vec -> vector)
# ------------------------------------------------------------
p1 = plot(t, vec(r1.y), label="Odziv na skok")
p2 = plot(t, vec(r2.y), label="Impulsni odziv")
p3 = plot(t, u, label="u(t)", linestyle=:dash)
plot!(p3, t, vec(r3.y), label="y(t)")
display(plot(p1, p2, p3, layout=(3, 1), xlabel="t [s]"))

# Check: poles are -2 and -3, the step response tends to
# G(0) = 38/6 ≈ 6.33, the impulse response tends to zero.
println("DC gain G(0) = ", dcgain(G))
