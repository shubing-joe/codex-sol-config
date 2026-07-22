# Flagship-First Efficiency Baseline

## 最终状态

让旗舰模型直接处理任务，只为模型补充它确实不知道的项目事实、专业流程和工具接口。配置层不试图用更多提示词、总框架或代理数量“增强智力”。

- 全局 `AGENTS.md` 只放跨项目规则。
- 全局用户 Skill 数量为 0；Codex 自带 `.system` Skills 保持原样。
- 每个项目只链接真实需要的 Skill。
- MCP、插件、hooks 和子代理都按任务收益启用，不作为开箱默认。
- full 模板使用 `gpt-5.6-sol` 的 `max` 推理强度；safe 模板才主动降为 `xhigh`。
- 中转站保留真实身份；用能力测试确认兼容性，不宣称与 OpenAI 官方服务等价。

## 瓶颈与处理

| 瓶颈 | 实际损耗 | 处理 |
|---|---|---|
| 大量全局 Skills | 初始目录占上下文、描述被截断、误触发增加 | 原件放 `~/GitHub`，项目按需链接 |
| 多个同类设计/编程 Skill | 冲突规则与重复推理 | 每类保留一个主流程和少量独立质量门 |
| OMO、Superpowers 等总框架 | 常驻规则、hooks、代理编排和启动输出 | 从插件、发现路径、工作树和活动配置移除 |
| 默认 MCP | 启动等待、网络错误、额外工具描述 | 基线为 0，任务需要且端点可达时再添加 |
| 推理强度与目标错配 | `max` 增加延迟，降档则牺牲旗舰优先目标 | full 固定 `max`；只有明确选择 safe 时使用 `xhigh` |
| 默认多代理 | 重复读取、协调和结果合并成本 | 只并行真正独立、边界明确的子任务 |
| 权限等同模型能力 | 扩大风险但不提升推理质量 | 高信任环境用 full，普通仓库用 safe |
| 长期保留迁移备份 | 配置来源混乱、旧框架可能被误恢复 | 验证通过后清理；需要保留的自定义 Skill 移到非发现归档 |

## Skill 分层

1. 系统层：Codex 自带 Skills，不复制、不覆盖。
2. 项目核心层：当前项目反复使用且职责不重叠的 Skills。
3. 领域层：市场、OCR、发布、游戏等，只链接到所属项目。
4. 风格层：只在明确需要该视觉语言时链接，任务完成后可解绑。
5. 归档层：来源不明或暂时不用的自定义 Skill，保留在非发现路径。

## 操作路径

新项目从零个第三方 Skill 开始。出现重复工作后，再把对应上游仓库克隆到 `~/GitHub`，阅读其 `SKILL.md` 和脚本，然后通过 `project-skill-manager` 建立链接。

更新时只执行一次：

```bash
git -C ~/GitHub/khazix-skills pull --ff-only
```

解绑只删除项目软链接，不删除原件：

```bash
bash skills/project-skill-manager/scripts/project-skills.sh unlink neat-freak /path/to/project
```

## 验收

- `codex doctor` 无警告或失败。
- `codex plugin list` 不显示已安装的 OMO/Superpowers。
- `codex mcp list` 与真实需求一致；精简基线应为空。
- `${CODEX_HOME:-$HOME/.codex}/skills` 除 `.system` 外无用户 Skill。
- `$HOME/.agents/skills` 为空。
- 项目 `.agents/skills` 只有有效软链接，`.claude/skills` 指向它。
- 用 `codex debug prompt-input` 在全新会话确认实际 Skill 目录，而不是依据旧会话缓存判断。
- 对中转站分别验证模型名、Responses 请求、流式输出、工具调用和推理强度；任一项失败都记录为中转能力边界，不用本地配置掩盖。

本仓库的审计入口：

```bash
bash scripts/audit.sh /path/to/project
```
