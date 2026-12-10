# Bojić’s question on local unipotent orders for three distinct offsets on a cycle

## Original statement

Does the following local valuation and order formula hold for every cyclic three-term rule with distinct offsets and every primary factor specified below?

Write $G=X^a+X^b+X^c$ and let $g$ be its class in $R=\mathbb F_2[X]/(f^{2^m})$. There is a unique semisimple part $u$ of $g$ in $R$. For every polynomial $v\in\mathbb F_2[X]$ with $g=u(1+[v])$, where $[v]$ is the class of $v$ in $R$, the following holds for every $j\in\mathbb N$.

$$
j\le \min(r,2^m)
\quad\Longleftrightarrow\quad j\le 2^m\ \text{and}\ f^j\mid v.
$$

The multiplicative order of $1+[v]$ is

$$
\min\{2^k\mid k\in\mathbb N,\ 2^m\le r\,2^k\}.
$$

To specify $r$, let $s$ be the largest power of two dividing all three offsets, and let $\zeta$ be the class of $X$ in $\mathbb F_2[X]/(f)$. Divide each offset by $s$. If one or three of the resulting offsets are odd, set $r=s$. If exactly two are odd, write them as $A<D$ and write $E$ for the even offset. Set $d=2^{\nu_2(D-A)}$. When $E>0$, set $b_0=2^{\nu_2(E)}$, where $\nu_2(t)$ for $t>0$ is the exponent of two in $t$.

$$
r=
\begin{cases}
s, & \zeta^{D-A}\ne 1,\\
sd, & \zeta^{D-A}=1,\ E=0,\\
s\min(d,b_0), & \zeta^{D-A}=1,\ E>0,\ d\ne b_0,\\
sd, & \zeta^{D-A}=1,\ E>0,\ d=b_0,\ \zeta^A\ne\zeta^E,\\
s(d+1), & \zeta^{D-A}=1,\ E>0,\ d=b_0,\ \zeta^A=\zeta^E.
\end{cases}
$$

## Source or original work

Ana Bojić. Semisimple–Unipotent Decomposition and the Exact Order of a Linear Cellular Automaton over F₂. arXiv:2611.33216v1 (23 November 2026). DOI 10.48550/arXiv.2611.33216. §11, p. 33, first open direction, cyclic-graph clause beginning “which of its structural features (the valuation argument of Lemma 8.10, in particular) extend to other F₂-linear three-term rules on Cₙ”.

## Definitions and assumptions

Let $q,m\in\mathbb N$ with $q$ odd, and put $N=2^m q$. The three offsets $a,b,c$ are pairwise distinct elements of $\{0,\ldots,N-1\}$. Let $f\in\mathbb F_2[X]$ be monic and irreducible, with $f\mid X^q-1$ and $f\nmid G$. Thus $g$ is a unit in the primary quotient $R$. A semisimple part of $g$ is a unit $u\in R$ of odd multiplicative order such that $g=u(1+\nu)$ for a nilpotent $\nu$ in the kernel of reduction $R\to\mathbb F_2[X]/(f)$.

## Source attribution

Authors: Ana Bojić

Location: §11, p. 33, first open direction, cyclic-graph clause beginning “which of its structural features (the valuation argument of Lemma 8.10, in particular) extend to other F₂-linear three-term rules on Cₙ”.

Ana Bojić established the local decomposition in Theorem 8.8, the Rule 150 valuation in Lemma 8.10, and the Rule 150 order formulas in Theorems 8.11 and 8.12. The explicit degree formula for three distinct cyclic offsets is the formulation in the cited TrureTuring development.

Previous manuscript commit: `2200f37aa318b1adda1eb2bd7de8f6b13b1c5bfa`

## 中文题面

对于下述循环图上任意三个不同偏移的三项规则及每个满足条件的主因子，以下局部赋值和阶的公式是否成立？

记 $G=X^a+X^b+X^c$，令 $g$ 为它在 $R=\mathbb F_2[X]/(f^{2^m})$ 中的像。$g$ 在 $R$ 中有唯一的半单部分 $u$。对每个满足 $g=u(1+[v])$ 的多项式 $v\in\mathbb F_2[X]$，其中 $[v]$ 表示 $v$ 在 $R$ 中的像，下式对每个 $j\in\mathbb N$ 成立。

$$
j\le \min(r,2^m)
\quad\Longleftrightarrow\quad j\le 2^m\ \land\ f^j\mid v.
$$

$1+[v]$ 的乘法阶为

$$
\min\{2^k\mid k\in\mathbb N,\ 2^m\le r\,2^k\}.
$$

令 $s$ 为同时整除三个偏移的最大二次幂，令 $\zeta$ 为 $X$ 在 $\mathbb F_2[X]/(f)$ 中的像。将每个偏移除以 $s$。若所得偏移中有一个或三个奇数，令 $r=s$。若恰有两个奇数，记为 $A<D$，并将偶数偏移记为 $E$。设 $d=2^{\nu_2(D-A)}$。当 $E>0$ 时，设 $b_0=2^{\nu_2(E)}$，其中 $\nu_2(t)$ 表示正整数 $t$ 的因数 $2$ 的指数。

$$
r=
\begin{cases}
s, & \zeta^{D-A}\ne 1,\\
sd, & \zeta^{D-A}=1,\ E=0,\\
s\min(d,b_0), & \zeta^{D-A}=1,\ E>0,\ d\ne b_0,\\
sd, & \zeta^{D-A}=1,\ E>0,\ d=b_0,\ \zeta^A\ne\zeta^E,\\
s(d+1), & \zeta^{D-A}=1,\ E>0,\ d=b_0,\ \zeta^A=\zeta^E.
\end{cases}
$$

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

# Lean4Human Proof Workspace

**English** · [简体中文](#简体中文)

Use this template to host one mathematical proposition `P`. The target registry starts empty. A maintainer registers the source, its exact location and the Lean statement. Contributors can then submit a proof of either `P` or `¬ P`. To see which versions of the Books template and the Mathesis layer are installed, run `./tbook template status` from the repository root.

Browse the Lean4Human problem catalog. [English catalog](https://lean4human.org/en/problems) · [简体中文题库](https://lean4human.org/zh/problems)

## Set up a workspace

The template already contains the proof workflows and pinned Lean environment. If you used **Use this template** to create a repository, bind the empty registry and both tool configuration files to its repository name before registering a target. Then check the installed layout from the repository root. [Instance setup](PROJECT.md#merge-rules-for-proof-prs) · [How to register a proposition](lean/PROPOSITION.md)

```sh
bash docs/layer-mathesis/mathesis check --layout-only
```

The layout check reads `lean/targets.json`. With an empty registry, it reports `workspace-installed` and `research_ready: false`. Proof submissions open once the maintainer registers the target and marks it ready. The proposition is undecided while there is no verified solution, including after a failed build. A verified proof of the proposition gives `proved`. A verified proof of its negation gives `disproved`.

A proof can opt into the official trureturing library. The proof workflow resolves the version requested in the solution. [Choose an upstream version](lean/PROOF_SUBMISSION.md#use-a-theorem-from-trureturing)

## Try the examples

- Copy the Mathesis LaTeX manuscript to your writing directory and supply your authors, statement and references. [Sample manuscript](docs/layer-mathesis/manuscript/note.tex)
- With Lean installed, run `lake exe cache get && lake build Solution` inside `lean/demo/` to compile a proof of the binomial square identity for all integers. The demo is a standalone practice exercise. [Demo statement](lean/demo/Target.lean) · [Worked proof](lean/demo/Solution.lean)

## Submit a proof

1. Find the ready target ID and source location in `lean/targets.json`. Read the exact proposition in `lean/targets/<id>/Target.lean`.
2. To prepare a local editor workspace, run `bash docs/layer-mathesis/mathesis harness paper-prepare . <id>` from the repository root, using the registered ID.
3. Import `Target` in `lean/proofs/<id>/Solution.lean`. To prove the proposition, declare `wishpool_solution : wishpool_target_prop`. To disprove it, declare `wishpool_disproof : ¬ wishpool_target_prop`. If you have a counterexample, use it to derive the negation in Lean. Place any helper modules under `lean/proofs/<id>/Modules/`.
4. Enable Actions in your fork and push the branch containing your solution and helpers. In your fork’s Actions tab, open the **Paper target contribution** run for the commit you pushed and check the **Fork proof precheck** job. Once it passes for your latest commit, open a pull request against `main`. If you opened one early, close it and open a new PR from the same branch. You can also reopen the original PR to keep its discussion. Read **Mathesis paper proof** on the current PR commit. Open the linked run to see the original proof receipt. In a Lean4Human topic, the portal records whether Lean verified the proposition or its negation.

For a worked submission and the repository's branch and PR conventions, see the [proof submission guide](lean/PROOF_SUBMISSION.md) and [contributing guide](PROJECT.md#contributing). Contributors confirm CC BY 4.0 for original proof contributions in the PR body. [Content contribution terms](PROJECT.md#content-contribution-terms)

In a Lean4Human topic repository, the first verified proof or disproof merged into protected `main` settles the proposition. Lean4Human permanently records the author's GitHub identity in its ledger using the account's immutable numeric ID, and the author becomes the topic maintainer. After that merge, only the first author or users with write, maintain, or admin access to the topic repository may submit CI-verified updates. Lean4Human automatically closes PRs targeting `main` from other authors. [Attribution and merge rules](https://github.com/the-omega-institute/lean4human/issues/133)

Learn how Lean4Human verifies and credits proofs, and see who contributed the first accepted solutions. [Lean4Human Story](https://lean4human.org/en/story) · [Community Honors Leaderboard](https://lean4human.org/en/leaderboard)

Link the GitHub account you use to submit proofs to see your first accepted solutions and later verified PRs under **My verified solutions**. [Account](https://lean4human.org/en/account)

To correct credit for a proof or disproof, select **Report an attribution error on GitHub (public)** on its problem page.

In the A008365 example, the maintainer registered Detlefs's conjecture and a contributor used 17 as a counterexample. The solution-only PR received a `disproved` receipt. GitHub blocked a separate PR that also changed the target. [Registered proposition](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/2) · [Verified disproof](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/4) · [Rejected target change](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/5)

## 简体中文

[English](#lean4human-proof-workspace) · **简体中文**

这个模板为每个下游项目接收一个命题 `P`。模板自带空的目标登记表。创建项目后，维护者提交命题原文、出处和 Lean 陈述，贡献者可以用 Lean 证明 `P` 或 `¬ P`。克隆后，在仓库根目录用 `./tbook template status` 查看书库和 Mathesis 两层的安装状态。

可在 Lean4Human 题库浏览命题。[简体中文题库](https://lean4human.org/zh/problems) · [English catalog](https://lean4human.org/en/problems)

### 初始化与本地检查

模板已包含证明工作流和固定版本的 Lean 环境。手动从模板建仓后，先将空的命题登记表和两份工具配置绑定到新仓，再从仓库根目录检查布局。[实例初始化](PROJECT.md#命题-pr-的合并规则) · [命题准备指南](lean/PROPOSITION.md)

```sh
bash docs/layer-mathesis/mathesis check --layout-only
```

布局检查读取 `lean/targets.json`。登记表为空时，安装报告为 `workspace-installed`、`research_ready: false`。维护者登记并开放唯一命题后才接受证明。登记后，解答可以暂空，结论为待定。Lean 验证原命题后记为成立（`proved`），验证同一命题的否定后记为不成立（`disproved`）。编译失败时仍为待定。

解答可以按需启用 trureturing 官方库。证明工作流在验证本次提交时解析解答指定的版本。[选择上游版本](lean/PROOF_SUBMISSION.md#使用-trureturing-定理)

### 本地样稿与 Lean demo

- `docs/layer-mathesis/manuscript/note.tex` 是 Mathesis 的 LaTeX 样稿。复制到自己的写作目录，填写实际作者、陈述和参考文献。
- `lean/demo/` 是初始化安装的独立 Lean 练习。已安装 Lean 的贡献者可以在该目录运行 `lake exe cache get && lake build Solution`，编译对任意整数成立的完全平方公式。这个练习的命题与解答只用于演示。[命题](lean/demo/Target.lean) · [解答](lean/demo/Solution.lean)

### 提交证明

1. 从 `lean/targets.json` 找到已开放的命题 ID 与原文定位，并阅读 `lean/targets/<id>/Target.lean`。
2. 可在仓库根目录运行 `bash docs/layer-mathesis/mathesis harness paper-prepare . <id>` 生成供编辑器使用的 Lake 工作区。将 `<id>` 换成登记表中的 ID。
3. 在 `lean/proofs/<id>/Solution.lean` 导入 `Target`，选择一个方向。证明原命题时声明 `wishpool_solution : wishpool_target_prop`，否证时声明 `wishpool_disproof : ¬ wishpool_target_prop`。给出反例时，用它推出原命题的否定。需要辅助模块时放在 `lean/proofs/<id>/Modules/`。
4. 在自己的 fork 启用 Actions，推送只包含解答及辅助模块的分支。在 fork 的 Actions 页面打开本次提交的 **Paper target contribution** 运行，确认最新提交的 **Fork proof precheck** 通过后，向题仓的 `main` 发起 PR。如果已经提前开了 PR，关闭后从同一分支新开一个即可。想保留讨论，也可以重新打开原 PR。查看当前提交的 **Mathesis paper proof** 检查结果。打开对应运行可查看原始回执。在 Lean4Human 题仓中，门户记录 Lean 验证的是原命题还是其否定。

具体示例见 [Mathesis 解答提交指南](lean/PROOF_SUBMISSION.md)。提交人在 PR 正文确认对原创证明贡献采用 CC BY 4.0。[内容共创协议](PROJECT.md#内容共创协议) · [贡献与协作规范](CONTRIBUTING.md)

在 Lean4Human 题仓中，首个通过验证并合入受保护 `main` 分支的证明或否证确定命题的结论。Lean4Human 用作者 GitHub 账号不可变的数字 ID 将其身份永久记入账本，作者成为题仓维护者。此后，只有首证作者或拥有该题仓 `write`、`maintain` 或 `admin` 权限的用户可以提交经 CI 验证的更新。Lean4Human 会自动关闭其他作者发往 `main` 的 PR。[署名与合并规则](https://github.com/the-omega-institute/lean4human/issues/133)

了解 Lean4Human 如何核验证明和记录署名，也可以查看首证贡献者。[Lean4Human 的故事](https://lean4human.org/zh/story) · [社区荣誉榜](https://lean4human.org/zh/leaderboard)

绑定提交证明时使用的 GitHub 账户，即可在「我的已验证解答」中查看获接纳的首解和后续通过验证的 PR。[用户中心](https://lean4human.org/zh/account)

如需更正证明或否证的署名，请在对应题页选择「向 GitHub 公开反馈署名错误」。

A008365 示例先固定 Detlefs 猜想，再用 17 构造反例。只提交解答的 PR 得到了 `disproved` 回执；另一条 PR 同时改动了目标文件，GitHub 阻止了合并。[登记命题](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/2) · [提交否证](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/4) · [拒绝改题](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/5)
