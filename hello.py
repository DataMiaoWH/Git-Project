import numpy as np
import matplotlib.pyplot as plt
from sklearn.linear_model import LinearRegression
from sklearn.metrics import r2_score

# ── 1. 随机数据生成 ──────────────────────────────────────────
np.random.seed(42)                          # 固定随机种子，保证结果可复现

n = 100                                     # 样本数量
X = np.random.uniform(0, 10, n)            # X：0~10 之间均匀分布
noise = np.random.normal(0, 1.5, n)        # 噪声：均值0，标准差1.5的正态分布
y = 2.5 * X + 3 + noise                    # 真实关系：y = 2.5x + 3 + 噪声

# ── 2. 模型训练 ──────────────────────────────────────────────
X_reshape = X.reshape(-1, 1)               # sklearn 要求输入为二维数组

model = LinearRegression()
model.fit(X_reshape, y)                    # 拟合模型

coef = model.coef_[0]                      # 斜率
intercept = model.intercept_               # 截距
y_pred = model.predict(X_reshape)          # 预测值
r2 = r2_score(y, y_pred)                   # R² 评分（越接近1越好）

print("=" * 40)
print(f"  真实关系：y = 2.5x + 3")
print(f"  拟合结果：y = {coef:.4f}x + {intercept:.4f}")
print(f"  R² 得分：{r2:.4f}")
print("=" * 40)

# ── 3. 绘图 ──────────────────────────────────────────────────
fig, axes = plt.subplots(1, 2, figsize=(14, 5))
fig.suptitle("Linear Regression Simulation", fontsize=15, fontweight="bold")

# 左图：散点图 + 拟合直线
ax1 = axes[0]
ax1.scatter(X, y, color="steelblue", alpha=0.6, s=40, label="Samples")
ax1.plot(sorted(X), model.predict(np.array(sorted(X)).reshape(-1, 1)),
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

# 右图：残差图（真实值 - 预测值）
ax2 = axes[1]
residuals = y - y_pred
ax2.scatter(y_pred, residuals, color="mediumpurple", alpha=0.6, s=40)
ax2.axhline(0, color="tomato", linewidth=1.5, linestyle="--")
ax2.set_title("Residual Plot")
ax2.set_xlabel("Predicted Value")
ax2.set_ylabel("Residual (y - ŷ)")
ax2.grid(True, linestyle="--", alpha=0.4)

plt.tight_layout()
plt.savefig("linear_regression.png", dpi=150, bbox_inches="tight")
plt.show()
print("图片已保存为 linear_regression.png")