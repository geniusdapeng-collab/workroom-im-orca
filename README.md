# Workroom IM ORCA

WorkLoom IM 的独立 ORCA 工程。业务运行时包括工作区、消息与任务、围栏、审批和事件账本。安装完成后，管理员可创建自己的空工作区，再配置业务对象、行业包和渠道。

[English](README_EN.md) · [ORCA 技术方案与验收](docs/ORCA-IM.md) · [上游源码基线](https://github.com/geniusdapeng-collab/workloom-im/tree/8aaa54230f716f4407b127170961df29bc74e80d)

## 本地启动

准备满足 `package.json` 工具链要求的 Node.js、pnpm，以及带 pgvector 的 PostgreSQL。运行 `pnpm setup` 可通过 Docker Compose 初始化数据库和结构。已有独立数据库时，在 `.env` 配好三种数据库连接并运行 `pnpm db:migrate`。

首次开通前，在可信终端将自设的 12–128 位管理员口令注入进程环境变量 `WORKLOOM_ORCA_OWNER_PASSWORD`。然后执行 `pnpm orca:owner <工作区识别码> <管理员邮箱> <工作区名称> [管理员手机号]`。命令只接受没有账号或工作区的数据库。成功后清除口令环境变量。

- `pnpm preview:all` 启动 PC、B 端移动、C 端前台，默认端口分别为 3500、3501、3502。
- `pnpm app` 启动源码桌面客户端。PC 和 B 端移动支持带工作区识别码的邮箱密码登录。
- C 端在绑定真实工作区并配置受信 H5 身份入口或渠道凭据后开放，正常登录与业务写入由服务端核验。
- 并行开发时，为每个需要运行服务的工作树配置独立数据库和端口。Orca 的默认 worktree setup 只安装锁定依赖。

`pnpm orca:verify` 汇合类型、产品清单、桌面引导、测试入口边界四项本地检查，并输出所测 Git SHA 和逐项结果。上游回归仍可使用隔离数据库运行，测试夹具在 `tests/fixtures/` 及相应的测试工具中。
