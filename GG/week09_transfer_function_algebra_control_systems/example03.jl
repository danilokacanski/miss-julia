using ControlSystems, Plots

# ============================================================
# Example 03: Combining positive and negative feedback
# Given:
#   G_i(s) = 1/(s+i), i = 1,...,4,   G5 = G1,   G6 = G4
#   1) A = G1 / (1 - G1*G2)                  -> positive feedback (-G2)
#   2) B = A*G3 / (1 + A*G3*(G5 + G6))       -> negative feedback
#   3) G = G4*B / (1 - G4*B)                 -> positive unity feedback
#
# Result (after minreal):
#   G(s) = (s^2 + 3s + 2) / (s^5 + 11s^4 + 44s^3 + 78s^2 + 61s + 20)
# Excitation: u(t) = |sin(pi*t/3)|, 12 s
# ============================================================

G1, G2, G3, G4 = [tf([1.0], [1.0, i]) for i in 1:4]
G5, G6 = G1, G4
A = feedback(G1, -G2)
B = feedback(series(A, G3), parallel(G5, G6))
G = minreal(feedback(series(G4, B), tf([-1.0], [1.0])))
t = 0:0.01:12
u = abs.(sin.(pi .* t ./ 3))
r = lsim(G, u', t)
plot(t, vec(r.y), xlabel="t [s]", label="y(t)")
