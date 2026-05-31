import numpy as np
import matplotlib.pyplot as plt

# ── 1. 随机数据生成 ──────────────────────────────────────────
np.random.seed(42)

n = 100
X = np.random.uniform(0, 10, n)
noise = np.random.normal(0, 1.5, n)
y = 2.5 * X + 3 + noise

# ── 2. 纯 NumPy 手动实现最小二乘法 ──────────────────────────
# 公式：coef = Σ(xi - x̄)(yi - ȳ) / Σ(xi - x̄)²
X_mean = np.mean(X)
y_mean = np.mean(y)

coef = np.sum((X - X_mean) * (y - y_mean)) / np.sum((X - X_mean) ** 2)
intercept = y_mean - coef * X_mean

y_pred = coef * X + intercept

# R² 计算
ss_res = np.sum((y - y_pred) ** 2)
ss_tot = np.sum((y - y_mean) ** 2)
r2 = 1 - ss_res / ss_tot

print("=" * 40)
print(f"  方法：纯 NumPy 最小二乘法")
print(f"  真实关系：y = 2.5x + 3")
print(f"  拟合结果：y = {coef:.4f}x + {intercept:.4f}")
print(f"  R² 得分：{r2:.4f}")
print("=" * 40)

# ── 3. 绘图 ──────────────────────────────────────────────────
fig, axes = plt.subplots(1, 2, figsize=(14, 5))
fig.suptitle("Linear Regression - Pure NumPy", fontsize=15, fontweight="bold")

ax1 = axes[0]
ax1.scatter(X, y, color="steelblue", alpha=0.6, s=40, label="Samples")
ax1.plot(sorted(X), coef * np.array(sorted(X)) + intercept,
         color="tomato", linewidth=2,
         label=f"Fit: y = {coef:.2f}x + {intercept:.2f}")
ax1.set_title("Scatter Plot & Fitted Line")
ax1.set_xlabel("X")
ax1.set_ylabel("y")
ax1.legend()
ax1.grid(True, linestyle="--", alpha=0.4)
ax1.text(0.05, 0.92, f"R² = {r2:.4f}", transform=ax1.transAxes,
         fontsize=11, color="tomato",
         bbox=dict(boxstyle="round,pad=0.3", facecolor="lightyellow"))

ax2 = axes[1]
residuals = y - y_pred
ax2.scatter(y_pred, residuals, color="mediumpurple", alpha=0.6, s=40)
ax2.axhline(0, color="tomato", linewidth=1.5, linestyle="--")
ax2.set_title("Residual Plot")
ax2.set_xlabel("Predicted Value")
ax2.set_ylabel("Residual (y - ŷ)")
ax2.grid(True, linestyle="--", alpha=0.4)

plt.tight_layout()
plt.savefig("linear_regression_numpy.png", dpi=150, bbox_inches="tight")
plt.show()
print("图片已保存为 linear_regression_numpy.png")