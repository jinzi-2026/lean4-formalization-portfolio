# 发布指南 / How to publish

本目录是给 GitHub 用的成品。你需要建 **两个仓库**：一个个人主页仓库，一个作品集仓库。

---

## 0. 先做三件小事（5 分钟，收益最高）

你现在的 GitHub 账号 `zxyymx213253830-glitch` 是空 profile：没头像、没名字、没简介，handle 还是随机后缀。评审点进来第一印象会打折。

1. **改用户名**：Settings → Account → Change username，改成 `zxyymx` 之类。旧链接会自动重定向，不影响已有仓库。
2. **填 name / bio**：bio 建议 `Lean 4 formalization · machine-verified mathematics`。
3. **换头像**。

---

## 1. 个人主页仓库（profile README）

GitHub 的规则：**仓库名和用户名完全一致**时，其 `README.md` 才会显示在个人主页。

1. 打开 https://github.com/new
2. Repository name 填 `zxyymx213253830-glitch`（改成新用户名后填新用户名）
3. 勾选 **Public**，勾选 **Add a README file**，创建
4. 把本目录的 `PROFILE_README.md` 全文粘贴进那个 `README.md`，提交

效果：访问 `https://github.com/你的用户名` 直接看到这份简介。

---

## 2. 作品集仓库（detailed results）

1. 再建一个仓库，名字 `lean4-formalization-portfolio`，**Public**，不要初始化 README
2. 在本目录下执行：

```powershell
cd "D:\vibe math\github-portfolio"
git init
git add .
git commit -m "Add Lean 4 formalization portfolio: results, RH reductions, full status table"
git branch -M main
git remote add origin https://github.com/<你的用户名>/lean4-formalization-portfolio.git
git push -u origin main
```

如果这台机器的 git 凭据有问题（会报 `SEC_E_NO_CREDENTIALS`），用网页兜底：在仓库页面点 **Add file → Upload files**，把本目录的文件拖进去。

---

## 3. 发布前必须知道的两件事

### ① `vibe-math` 已经是公开仓库

它包含 `infoq/`、`experiments/`、`notes/`、`verification/` 共 26,849 个已跟踪文件，README 首句就是"信息论与信息几何研究工作区"。

你说"信息论先不放，因为要投稿"——但**这些内容已经公开过了**，现在只能做可见度管理，不能假装没发生：

- 本目录的新内容**完全不含信息论**，主页也不会主动展示它；
- 若目标期刊有严格的"未公开发表"要求，需要评估是否把 `vibe-math` 转为 private（注意：已 clone/fork 的副本收不回来）；
- 投稿时如实披露代码仓库通常比隐瞒安全。

### ② 成绩的表述边界

主页里每一句话都对得上平台数据，复核方式：

| 说法 | 依据 |
|---|---|
| 4 个 100 分 | 4 个 `openai-math-lean-4-*` 挑战，score=100 |
| rank 15 / 1,487 | `/api/leaderboard` 实时返回 |
| 7,189.89 分 | 153 个挑战最佳分之和，与平台完全一致 |
| 153 个挑战 | 226 次提交去重后 |
| RH 76k 压缩 70.33 分 | `riemann-hypothesis-season-2-...` 最高分 |

**不要写的东西**：

- ❌ "证明了黎曼猜想" —— 完整 RH 挑战是 0 分，没通过
- ❌ "完成 6 个满分挑战" —— 平台 `complete: 6` 是自定义统计，实际 100 分只有 4 个
- ❌ 把 EE / 金融 / 量子那批写成"已完成" —— 它们大多是 `not scored`，本目录里如实标了
- ❌ 引用 `alpoge/attempts.json` 里的他人记录（osgood、lewym 等是别人的提交）

---

## 4. 文件说明

| 文件 | 用途 |
|---|---|
| `PROFILE_README.md` | 粘贴到 profile 仓库的 README |
| `README.md` | 作品集仓库主 README |
| `RESULTS.md` | 153 个挑战的完整状态表 |
| `data/bohrium-results.csv` | 机器可读版本 |
| `rh-warmup/Sub1-5.lean` | 5 个 RH 顶层归约的紧凑版本，对应平台上已通过的提交，共 5,026 字符 |

---

## 5. 可选加分项

- 给作品集仓库加 topics：`lean4` `formal-verification` `mathlib` `theorem-proving`
- 在 profile README 顶部加 GitHub stats 卡片（可选，别太花哨，科研向申请要克制）
- 把 `rh-warmup` 的 5 个文件单独跑一遍 `lean` 编译，把通过日志贴进仓库——比任何形容词都有力
