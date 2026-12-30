# 许可证要求

只看**镜像内软件本身**的许可证，必须允许第三方再分发。申请和审批都按此执行，背景见 [#46543](https://github.com/DaoCloud/public-image-mirror/issues/46543)。

## ✅ 符合

| 类别 | 许可证 |
| --- | --- |
| 宽松类 | `MIT`、`MIT-0`、`ISC`、`BSD-2-Clause`、`BSD-3-Clause`、`Zlib`、`0BSD`、`Unlicense`、`CC0-1.0`、`PostgreSQL` |
| 附带专利或声明条款的宽松类 | `Apache-2.0`、`BSD-3-Clause-Clear`、`NCSA`、`PSF-2.0`、`Artistic-2.0` |
| Copyleft 类 | `GPL`、`LGPL`、`AGPL`、`MPL-2.0`、`EPL`（含附带例外条款的版本） |
| 文档与数据类 | `CC-BY-4.0`、`CC-BY-SA-4.0`、`CC-BY-ND-4.0`（`-ND` 仅限原样再分发） |
| 非商业类 | `CC-BY-NC-4.0`、`PolyForm-Noncommercial-1.0.0` 等允许再分发的（本服务不属于商业使用） |
| 源码可用类 | `BUSL-1.1`、`Elastic-2.0`、`SSPL-1.0`、`FSL-1.1`（以允许再分发的版本和用途为限） |
| 厂商或项目自有条款 | 条款明文允许再分发，且能满足其附带条件（如 Ubuntu、NVIDIA CUDA） |

不在表中的许可证：阅读原文，明文允许再分发才算符合。

## ❌ 不符合

- 许可证或条款禁止再分发，如专有软件、企业版（含 `ee/` 等企业代码的镜像）
- 找不到源码仓库或许可证
- 构建来源或再分发条款无法确认，如条款不明的转存、重打包镜像

## 核查要点

- **读原文**：GitHub 识别结果为 `NOASSERTION`、`Other` 或为空时，必须打开许可证文件阅读
- **源码许可证不等于镜像许可证**：查看 Dockerfile，确认没有打包禁止再分发的组件，如 Windows 基础镜像、Oracle JDK、Google Chrome、Claude Code 等专有软件
- **多个标签**：只有部分标签（如 Windows、CUDA、企业版）受限时，写上对应的限制名字，见[下文](#在-allowstxt-中注明)
- **通配符**：`*` 和 `**` 会放行组织下的所有镜像，需全部符合；做不到就只加具体镜像
- **Badge 不免除**：Verified Publisher / Sponsored OSS / Official Image 同样要符合许可证要求

## 在 allows.txt 中注明

在条目行尾写明许可证和依据链接，优先使用 [SPDX 标识](https://spdx.org/licenses/)，多个用 ` / ` 分隔。有条件或受限的许可证、组件和软件只写名字，具体说明统一记录在 `restrictions.md`：

```text
<镜像地址> # <许可证> | <许可证链接>
<镜像地址> # <许可证> / <限制名字> | <许可证链接>
```

`restrictions.md` 中没有的名字，先在对应的表里加一行，写明名字、条件或限制、依据链接。`blocks.txt` 的格式相同，原因也只写这里的名字。没有逐层检查镜像内容时，在名字后加 ` (Layers-Unchecked)`。

名字使用英文短语，用 `-` 连接。`allows.txt` 和 `blocks.txt` 只能包含 ASCII 字符。

示例：

```text
code.forgejo.org/forgejo/runner # GPL-3.0 | https://code.forgejo.org/forgejo/runner/src/branch/main/LICENSE
docker.io/ollama/ollama # MIT / NVIDIA-CUDA / AMD-ROCm | https://docs.nvidia.com/cuda/eula/index.html
```
