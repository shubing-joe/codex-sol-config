# Codex Sol Lean Configuration

一套以 `gpt-5.6-sol` 为核心、兼容 Responses API 中转站、减少常驻编排损耗的 Codex 配置基线。

目标不是安装更多框架，而是让旗舰模型直接工作：短全局规则、少量边界清晰的 skills、原生 multi-agent、按需插件和可验证的配置。

## 核心取舍

- 模型：默认 `gpt-5.6-sol`，日常 `xhigh`，最难任务通过 `deep` profile 使用 `max`。
- Provider：允许使用实现 Responses API 语义的中转站，但不把中转站冒充成官方域名。
- Skills：系统 skills 保持原生；精选安装 `aihot`、`neat-freak`、`hv-analysis`；其余按用途分类；移除 OMO、Superpowers 等常驻总框架。
- Hooks：默认不安装工作流框架 hooks。只有真正需要生命周期执行的集成才保留。
- MCP：基线不预装 MCP。确认网络可达且任务确实需要时再添加，避免会话启动报错或等待超时。
- 权限：提供 full-access 和 safe 两个模板。权限大小不改变模型智力。

## 文件

- `config/relay-full.config.toml`: 高信任、全权限中转配置模板。
- `config/relay-safe.config.toml`: 面向普通仓库的安全默认模板。
- `config/deep.config.toml`: Sol `max` 深度任务 profile。
- `config/audit_readonly.config.toml`: Sol 只读审计 profile。
- `AGENTS.md`: 本仓库的维护规则。
- `templates/AGENTS.md`: 可复制到 `$CODEX_HOME/AGENTS.md` 的精简全局规则基线。
- `SKILLS.md`: skills 保留、按需和移除分类。
- `MIGRATION.md`: 从 OMO/Superpowers 迁移的可恢复步骤。
- `scripts/audit.sh`: 本机配置检查。

## 使用方式

1. 从 full-access 或 safe 模板中选择一个作为基础。
2. 将 `https://YOUR_RELAY.example/v1` 替换为自己的 Responses 兼容中转地址。
3. 不要提交 `auth.json`、真实 API key、私人路径、历史记录或本机 trust 列表。
4. 安装下方固定版本的三个 Khazix skills，然后重启 Codex：

   ```bash
   python3 "${CODEX_HOME:-$HOME/.codex}/skills/.system/skill-installer/scripts/install-skill-from-github.py" \
     --repo KKKKhazix/khazix-skills \
     --ref 2b4a645cfdc894156ae347d897723562f719ce95 \
     --path aihot neat-freak hv-analysis \
     --method git
   ```

   安装器不会覆盖同名目录；更新前先把旧目录移到不被扫描的备份位置。
5. 运行 `bash scripts/audit.sh` 检查配置、三个精选 skills 和框架残留。
6. 使用 `codex doctor` 验证最终配置，并启动一个全新会话确认实际加载状态。

## 中转兼容边界

配置可以要求 `gpt-5.6-sol`、Responses API 和 reasoning effort，但工具、流式传输、缓存、持久化推理和模型可用性最终取决于中转实现。仓库只声明配置意图，不声称任意中转与 OpenAI 官方服务完全相同。

机器专属的 trust 列表、认证、市场源和终端会话 hook 不进入公开模板。它们是否保留应由本机实际用途决定，不能从本仓库覆盖。

## 参考

- [OpenAI Codex configuration reference](https://developers.openai.com/codex/config-reference)
- [OpenAI Codex customization](https://developers.openai.com/codex/concepts/customization)
- [OpenAI GPT-5.6 model guidance](https://developers.openai.com/api/docs/guides/latest-model)
- [Khazix Skills](https://github.com/KKKKhazix/khazix-skills)

## License

MIT
