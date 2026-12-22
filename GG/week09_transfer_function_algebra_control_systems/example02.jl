using ControlSystems, Plots

# ============================================================
# Example 02: Two negative feedback loops
# Given:
#   G_i(s) = 1/(s+i), i = 1,...,4
#   G2, G3 in series                 -> P = G2*G3
#   inner loop with G4 in feedback   -> Q = P / (1 + P*G4)
#   G1 in series, unity feedback     -> G = G1*Q / (1 + G1*Q)
#
# Result:
#   G(s) = (s + 4) / (s^4 + 10s^3 + 35s^2 + 52s + 29)
# Excitation: impulse, 12 s
# ============================================================

G1, G2, G3, G4 = [tf([1.0], [1.0, i]) for i in 1:4]
P = series(G2, G3)
Q = feedback(P, G4)
G = feedback(series(G1, Q))
t = 0:0.01:12
r = impulse(G, t)
plot(t, vec(r.y), xlabel="t [s]", label="y(t)")

