# jobs-repo

给 GoCD 调度平台使用的任务（job）与定时（schedule）定义仓库。当前处于**验证测试阶段**。

## 目录结构

```
job/        # 任务定义与脚本，目录名即 job_id
  check-files/
    job.yaml    # 任务定义
    run.sh      # 任务入口脚本
schedule/   # 定时配置
  check-files-nightly.yaml
dag/        # 预留（依赖关系，暂空）
```

## Job 定义（job.yaml）

| 字段 | 说明 |
| --- | --- |
| `command` | 入口，argv 形式，如 `[bash, run.sh]` |
| `params` | 声明用户要填的参数，如 `directory: {type: string, required: true}` |
| `require` | 主机应具备的条件，如 `os: linux`、`commands: [bash]` |
| `timeout_seconds` | 整批时限，从受理起计（含等待与重试） |
| `retry` | 首次派发后最多重试次数，缺省 0 |

## 提交（Submit）

- 必填 `job_id`、`targets`；`params` 按 job 定义填写。
- `targets`：机器 ID 名单 `ids`，或标签 `labels`（多个标签取交集）。
- 受理时校验任务权限、目标主机权限、参数；固定 Git 版本与目标名单，返回 `task_id`。
- 目标命中标签但缺 `require` 条件：该台单独标失败并写明缺项。

## 生命周期（按机器逐台记录）

机器状态（7 个）：`等待` / `已启动` / `成功` / `失败` / `超时` / `结果未知` / （缺 require 条件的失败）。

- 受理后为「等待」，确认脚本启动后标「已启动」，脚本退出后记录成功或失败。
- 退出码 0 = 成功；业务数据可写工作目录下的 `result.json`。
- 断线恢复：原作业尚未启动且时限未到才自动重派。
- 到期未派发标「超时」；已派发到期尝试取消，确认停止标「超时」，无法确认标「结果未知」并保留原作业。
- 所有目标成功，整批才标成功。

## 结果查询

按 `task_id` 查询，返回批次状态与逐台结果；每台含 `machine_id`、状态、退出码、失败原因、日志地址。

## 定时（schedule）

复用提交字段，额外加 `cron` 与 `timezone`。到点按当时的标签解析目标，生成普通批次，沿用相同的权限/超时/重试/结果规则。

## 待定（验证阶段暂不实现）

- 机器 ID 与标签的维护位置。
- Git 版本锁定的具体机制。
- 日志路径与 `result.json` 的读取规则。
- `params` 注入脚本的确切方式（当前验证脚本用大写环境变量）。

