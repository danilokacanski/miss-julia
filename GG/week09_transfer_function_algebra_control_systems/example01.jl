using ControlSystems, Plots

# ============================================================
# Example 01: Parallel branches inside a feedback loop
# Given:
#   G_i(s) = 1/(s+i), i = 1,2,3,   H(s) = 1/s
#   G1, G2 in parallel        -> G12 = G1 + G2
#   then in series with G3    -> P = (G1 + G2)*G3
#   negative feedback with H  -> G = P / (1 + P*H)
#
# Result:
#   G(s) = (2s^2 + 3s) / (s^4 + 6s^3 + 11s^2 + 8s + 3)
# Excitation: unit step, 20 s
# ============================================================

G1, G2, G3 = [tf([1.0], [1.0, i]) for i in 1:3]
H = tf([1.0], [1.0, 0])
G12 = parallel(G1, G2)
P = series(G12, G3)
G = feedback(P, H)
t = 0:0.01:20
r = step(G, t)
plot(t, vec(r.y), xlabel="t [s]", label="y(t)")
