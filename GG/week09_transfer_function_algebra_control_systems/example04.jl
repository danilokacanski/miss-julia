using ControlSystems, Plots

# ============================================================
# Example 04: Moving a pickoff (branch) point
# Given:
#   G1 = 1/(s+1), G2 = 1/(s+2), G3 = 1/(s+4), G4 = 1/(s+5)
#   Moving the pickoff point behind G2 -> branch becomes G3/G2:
#     P = G1*G2/(1 + G1*G2) * (1 + G3/G2) = G1*(G2 + G3) / (1 + G1*G2)
#   Outer negative feedback with G4:
#     G = P / (1 + P*G4)
#
# Result:
#   G(s) = (2s^2 + 16s + 30) / (s^4 + 12s^3 + 50s^2 + 89s + 66)
# Excitation: u(t) = sin(t), 15 s
# ============================================================

G1, G2, G3, G4 = [tf([1.0], [1.0, i]) for i in (1, 2, 4, 5)]
A = feedback(G1, G2)
P = minreal(series(A, parallel(G2, G3)))
G = feedback(P, G4)
t = 0:0.01:15
u = sin.(t)
r = lsim(G, u', t)
p = plot(t, u, label="u(t)", linestyle=:dash)
plot!(p, t, vec(r.y), xlabel="t [s]", label="y(t)")

# After the transient the output has the same frequency as the input,
# a smaller amplitude and a phase lag.
