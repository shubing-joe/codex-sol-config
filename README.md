# Codex Sol Lean Configuration

一套以 `gpt-5.6-sol` 为核心、兼容 Responses API 中转站、减少常驻编排和 Skill 发现损耗的 Codex 配置基线。

目标是让旗舰模型直接工作：短全局规则、项目级 Skills、原生能力、按需插件和可验证配置。

## 核心取舍

- 模型：默认 `gpt-5.6-sol`，日常 `xhigh`，最难任务通过 `deep` profile 使用 `max`。
- Provider：允许使用实现 Responses API 语义的中转站，但不把中转站冒充成官方域名。
- Skills：全局仅保留 Codex 自带的系统 Skills；第三方 Skill 原件统一放在 `~/GitHub`，每个项目只软链接自己需要的部分。
- 兼容入口：项目使用 `.agents/skills`，并建立 `.claude/skills -> ../.agents/skills`。
- 框架：移除 OMO、Superpowers 等常驻总框架；不预装 MCP，不保留无收益的生命周期 hooks。
- 权限：提供 full-access 和 safe 两个模板。权限大小不改变模型能力。

## 文件

- `config/relay-full.config.toml`: 高信任、全权限中转配置模板。
- `config/relay-safe.config.toml`: 面向普通仓库的安全默认模板。
- `config/deep.config.toml`: Sol `max` 深度任务 profile。
- `config/audit_readonly.config.toml`: Sol 只读审计 profile。
- `templates/AGENTS.md`: 精简全局规则基线。
- `skills/project-skill-manager`: 管理项目级 Skill 软链接的可复用 Skill。
- `EFFICIENCY.md`: 以旗舰模型为核心的瓶颈判断、保留边界和验收指标。
- `SKILLS.md`: Skill 分类和保留策略。
- `MIGRATION.md`: 从全局安装和总框架迁移的步骤。
- `scripts/audit.sh`: 本机和项目配置检查。

## 使用方式

1. 从 full-access 或 safe 模板中选择一个作为基础。
2. 将 `https://YOUR_RELAY.example/v1` 替换为自己的 Responses 兼容中转地址。
3. 不要提交 `auth.json`、真实 API key、私人路径、历史记录或本机 trust 列表。
4. 克隆 Skill 原件仓库：

   ```bash
   mkdir -p ~/GitHub
   git clone https://github.com/KKKKhazix/khazix-skills.git ~/GitHub/khazix-skills
   ```

5. 在需要的项目里建立链接：

   ```bash
   bash skills/project-skill-manager/scripts/project-skills.sh link \
     ~/GitHub/khazix-skills/aihot aihot /path/to/project
   bash skills/project-skill-manager/scripts/project-skills.sh link \
     ~/GitHub/khazix-skills/neat-freak neat-freak /path/to/project
   bash skills/project-skill-manager/scripts/project-skills.sh link \
     ~/GitHub/khazix-skills/hv-analysis hv-analysis /path/to/project
   ```

6. 运行 `bash scripts/audit.sh /path/to/project`，然后启动全新 Codex 会话验证实际发现结果。

更新只需要在原件仓库执行一次 `git pull --ff-only`。不要把绝对路径软链接提交到 Git；项目链接属于本机部署状态。

## 中转兼容边界

配置可以要求 `gpt-5.6-sol`、Responses API 和 reasoning effort，但工具、流式传输、缓存、持久化推理和模型可用性最终取决于中转实现。仓库只声明配置意图，不声称任意中转与 OpenAI 官方服务完全相同。

机器专属的 trust 列表、认证、市场源和终端会话 hook 不进入公开模板。

## 参考

- [OpenAI Codex Skills](https://developers.openai.com/codex/skills)
- [OpenAI Codex configuration reference](https://developers.openai.com/codex/config-reference)
- [OpenAI Codex customization](https://developers.openai.com/codex/concepts/customization)
- [OpenAI GPT-5.6 model guidance](https://developers.openai.com/api/docs/guides/latest-model)
- [Khazix Skills](https://github.com/KKKKhazix/khazix-skills)

## License

MIT
