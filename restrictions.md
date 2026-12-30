# 有条件或受限的许可证和软件

记录 [allows.txt](allows.txt) 和 [blocks.txt](blocks.txt) 中用到的名字，以及对应的条件、限制和依据。清单里只写名字，说明统一写在这里。名字使用英文短语，两个清单只含 ASCII 字符。

- `allows.txt`：写镜像内软件的许可证，有条件或受限时加上这里的名字。不在这里的名字是没有额外条件的许可证，按 [SPDX 标识](https://spdx.org/licenses/)查阅。`LicenseRef-DFSG`、`LicenseRef-Fedora`、`LicenseRef-PublicDomain` 指发行版的自由软件准则或公有领域声明，也没有额外条件。
- `blocks.txt`：写不收录的原因，即这里的一个或多个名字。通配条目表示组织下有这类镜像，不能整体放行；其中核实过的镜像仍可逐个写入 `allows.txt`。
- 多个名字用 ` / ` 分隔；`allows.txt` 中括号里的是[状态](#状态)，不是条件。
- 清单只能按镜像放行，不能限制标签。“仅限”某些标签的条件需要使用者自行遵守。

## 许可证

| 名字 | 条件或限制 | 依据 |
| --- | --- | --- |
| `BUSL-1.1` | 源码可用；允许原样再分发，须附许可证；生产用途以各项目的 Additional Use Grant 为限，到期转为开源许可 | [原文](https://github.com/hashicorp/vault/blob/HEAD/LICENSE) |
| `Camunda-1.0` | 允许分发，须附许可证；使用限非生产环境 | [原文](https://github.com/camunda/camunda/blob/HEAD/licenses/CAMUNDA-LICENSE-1.0.txt) |
| `Casdoor-Enterprise` | `ee/` 部分仅可随 Casdoor 整体原样再分发并保留许可证；生产使用企业功能需密钥 | [原文](https://github.com/casdoor/casdoor/blob/HEAD/ee/LICENSE) |
| `CC-BY-NC-4.0` | 仅限非商业分发，须署名 | [原文](https://creativecommons.org/licenses/by-nc/4.0/) |
| `CC-BY-NC-SA-4.0` | 仅限非商业分发，须署名，衍生作品以相同方式共享 | [原文](https://creativecommons.org/licenses/by-nc-sa/4.0/) |
| `Collate-Community-1.0` | 允许再分发；不得用于提供竞争性在线服务 | [原文](https://github.com/open-metadata/OpenMetadata/blob/HEAD/ingestion/LICENSE) |
| `Confluent-Community-1.0` | 允许再分发；不得用于提供与 Confluent 竞争的托管服务 | [原文](https://github.com/confluentinc/ksql/blob/HEAD/LICENSE) |
| `Dify` | 在 Apache-2.0 上附加条款：限制多租户服务，不得移除标识 | [原文](https://github.com/langgenius/dify/blob/HEAD/LICENSE) |
| `Drone-Non-Commercial` | 默认构建含企业版代码，分发须附许可文本；商业使用限 32 天试用（小企业与低用量豁免） | [原文](https://github.com/harness/harness/blob/drone/LICENSE) |
| `Duix-Community` | 月活超过 1 千须另行取得商业授权，否则不得行使协议中的任何权利；禁止收录 | [原文](https://github.com/duixcom/Duix-Avatar/blob/HEAD/LICENSE) |
| `Elastic-2.0` | 允许再分发，须附许可证；不得作为托管服务提供给第三方，不得绕过许可证密钥 | [原文](https://github.com/elastic/elasticsearch/blob/HEAD/licenses/ELASTIC-LICENSE-2.0.txt) |
| `FastGPT` | 在 Apache-2.0 上附加条款：不得提供多租户 SaaS，不得移除标识；不限制再分发 | [原文](https://github.com/labring/FastGPT/blob/HEAD/LICENSE) |
| `FreeSurfer` | 分发须附 FreeSurfer 协议 Part B 全部条款 | [原文](https://github.com/freesurfer/freesurfer/blob/HEAD/LICENSE.txt) |
| `FSL-1.1` | 仅限非竞争用途；两年后转为 Apache-2.0 或 MIT（对应 `-ALv2`、`-Apache`、`-MIT` 后缀） | [原文](https://github.com/getsentry/sentry/blob/HEAD/LICENSE.md) |
| `GZCTF-Restricted` | 受限组件仅可原样再分发，须保留版权声明和许可文本，不得修改 | [原文](https://github.com/GZTimeWalker/GZCTF/blob/HEAD/README.md) |
| `KubeSphere` | 4.x 起在 Apache-2.0 上附加条款，向第三方商业分发需商业许可；3.4.x 及更早为 Apache-2.0 | [原文](https://github.com/kubesphere/kubesphere/blob/HEAD/LICENSE) |
| `LobeHub-Community` | 在 Apache-2.0 上附加条款：开发并分发衍生作品需商业许可，原样使用不受限 | [原文](https://github.com/lobehub/lobehub/blob/HEAD/LICENSE) |
| `Microsoft-Container-EULA` | Azure Linux、CBL-Mariner 镜像内附的微软条款，允许按各组件自身许可再分发 | [原文](https://github.com/microsoft/azurelinux/blob/HEAD/LICENSE) |
| `MITNC-1.0` | NC 指 No Claude，不是禁止商用；允许使用、分发和销售，须保留版权声明、许可声明和第 2 条；不授权给 Anthropic 及其关联方和代表其行事的人，再分发时须沿用此排除条款 | [原文](https://github.com/the-shop/mitnc/blob/v1.1/versions/MITNC-1.0/LICENSE) |
| `MSCL-1.0-GPL` | 仅限非竞争用途；再分发须附许可条款或链接，不得移除版权声明，不得追加限制 | [原文](https://github.com/directus/directus/blob/HEAD/license) |
| `n8n-Sustainable-Use` | 仅限免费的非商业分发，须保留许可声明 | [原文](https://github.com/n8n-io/n8n/blob/HEAD/LICENSE.md) |
| `Netdata-NCUL1` | Netdata UI 组件的专用许可，条件以原文为准；其余为 GPL-3.0 | [原文](https://app.netdata.cloud/LICENSE.txt) |
| `NocoBase` | 在 Apache-2.0 上附加条款，冲突时附加条款优先；仅限社区版镜像，商业版功能不在许可范围 | [原文](https://github.com/nocobase/nocobase/blob/HEAD/LICENSE.txt) |
| `NVIDIA-NVML-Header` | 仅涉及 NVML 头文件，须保留 NVIDIA 声明 | [原文](https://github.com/docker-hardened-images/catalog/blob/main/image/k8s-mig-manager/debian-13/0-dev.yaml) |
| `Open-WebUI` | 不得移除或更改品牌标识 | [原文](https://github.com/open-webui/open-webui/blob/HEAD/LICENSE) |
| `OpenVPN-AS-EULA` | 允许再分发二进制，须保留版权声明并附完整 EULA | [原文](https://openvpn.net/_assets/Access_Server_EULA_rev_October_1_2024_ba930afb19.pdf) |
| `Oracle-Linux-EULA` | 允许再分发，须附 EULA | [原文](https://oss.oracle.com/ol/EULA) |
| `OSaasy` | 不得作为与原厂竞争的托管服务提供 | [原文](https://github.com/basecamp/fizzy/blob/HEAD/LICENSE.md) |
| `PLANKA-Community` | 仅限免费的非商业分发，须附许可条款；含 `.pe.` 的专业版文件不在许可内 | [原文](https://github.com/plankanban/planka/blob/HEAD/LICENSE.md) |
| `PolyForm-Noncommercial-1.0.0` | 仅限非商业目的使用和分发，须附许可证文本和 Required Notice | [原文](https://github.com/abhigyanpatwari/GitNexus/blob/HEAD/LICENSE) |
| `PolyForm-Shield-1.0.0` | 仅限非竞争用途，须附许可条款 | [原文](https://github.com/wings-software/drone-git/blob/HEAD/LICENSE.md) |
| `PolyForm-Small-Business` | 仅限小企业或试用，不允许一般第三方再分发 | [原文](https://github.com/drone-runners/drone-runner-docker/blob/HEAD/LICENSE.md) |
| `RedHat-UBI-EULA` | 允许再分发，须附原 EULA，不得暗示 Red Hat 认可 | [原文](https://www.redhat.com/licenses/EULA_Red_Hat_Universal_Base_Image_English_20190422.pdf) |
| `RSAL` | 旧版 Redis Source Available License；不得用于提供数据库类产品 | [原文](https://github.com/RedisLabsModules/redismod/blob/HEAD/README.md) |
| `RSALv2` | 允许再分发，须附许可证；不得作为托管服务提供给第三方 | [原文](https://github.com/redis/redis/blob/HEAD/LICENSE.txt) |
| `Sealos-Sustainable-Use-1.0` | 仅限免费的非商业分发，须附许可条款 | [原文](https://github.com/labring/sealos/blob/HEAD/LICENSE.md) |
| `Snes9x` | 内置的 snes9x、genesis_plus_gx 核心仅限非商业分发 | [原文](https://github.com/snes9xgit/snes9x/blob/HEAD/LICENSE) |
| `SSAL-1.0` | SonarSource 源码可用许可；仅允许为非竞争目的使用和分发 | [原文](https://github.com/SonarSource/sonarqube-mcp-server/blob/HEAD/LICENSE) |
| `SSPL-1.0` | 允许再分发；对外提供托管服务时须公开整套服务的源码 | [原文](https://github.com/mongodb/mongo/blob/HEAD/LICENSE-Community.txt) |
| `Sustainable-Use-1.0` | 仅限免费的非商业分发，须附许可条款 | [原文](https://github.com/nocodb/nocodb/blob/HEAD/LICENSE.md) |
| `Timescale-TSL` | 仅可原样分发，不得作为数据库托管服务提供；Apache-2.0 部分不受此限 | [原文](https://github.com/timescale/timescaledb/blob/HEAD/tsl/LICENSE-TIMESCALE) |
| `Ubuntu-IPRights` | 未修改的镜像可再分发；修改后分发须移除 Canonical 商标 | [原文](https://ubuntu.com/legal/intellectual-property-policy) |
| `ZeroTier-Source-Available` | nonfree 控制器组件仅允许非商业分发；其余为 MPL-2.0 | [原文](https://github.com/zerotier/ZeroTierOne/blob/HEAD/nonfree/LICENSE.md) |

## 模型许可

| 名字 | 条件或限制 | 依据 |
| --- | --- | --- |
| `bilibili-Model` | 须附协议副本并约束下游；超大企业须另行授权 | [原文](https://github.com/index-tts/index-tts/blob/HEAD/LICENSE) |
| `dots-ocr` | 镜像如含模型，须附 dots.ocr 协议 | [原文](https://github.com/rednote-hilab/dots.ocr/blob/HEAD/dots.ocr%20LICENSE%20AGREEMENT) |
| `Gemma` | 须附 Gemma 条款与使用限制 | [原文](https://ai.google.dev/gemma/terms) |
| `GLM-5.3` | 须附许可；超大型模型服务商须先通过安全审查 | [原文](https://huggingface.co/zai-org/GLM-5.3/raw/main/LICENSE) |
| `Health-AI-Developer-Foundations` | 须附条款与使用限制 | [原文](https://developers.google.com/health-ai-developer-foundations/terms) |
| `Kimi-K3` | 须附许可；大型模型服务商须另行取得授权 | [原文](https://github.com/MoonshotAI/Kimi-K3/blob/main/LICENSE) |
| `Llama-Community` | 须附 Llama 社区许可与归属声明；超大规模商用须另行取得授权 | [原文](https://github.com/meta-llama/llama-models/blob/main/models/llama3_1/LICENSE) |
| `Modified-MIT` | Kimi K2 的修改版 MIT；超大规模商用须显示模型名称 | [原文](https://github.com/MoonshotAI/Kimi-K2/blob/main/LICENSE) |
| `NonCommercial-Model` | 镜像内置仅限非商业的模型或训练数据（InsightFace、FoundationPose、ImageBind、command-r 等）；禁止收录 | [原文](https://github.com/deepinsight/insightface/blob/HEAD/README.md) |
| `NVIDIA-Open-Model` | 须附 NVIDIA 协议与归属声明（含 Nemotron Open Model License） | [原文](https://www.nvidia.com/en-us/agreements/enterprise-software/nvidia-open-model-license/) |
| `OpenMDW-1.1` | 宽松许可，须附许可证与来源声明 | [原文](https://openmdw.ai/license/1-1/) |
| `OpenRAIL++-M` | 须附许可与使用限制 | [原文](https://huggingface.co/stabilityai/stable-diffusion-xl-base-1.0/blob/main/LICENSE.md) |
| `Qwen-Community-1.0` | 须附许可并遵守其商业限制 | [原文](https://huggingface.co/Qwen/Qwen3.8-Flash-Next) |
| `Qwen-Research` | 仅限非商业用途，须附许可 | [原文](https://hub.docker.com/r/ai/qwen-image-2.1) |
| `Qwen3.8-Max` | 仅 2.4t 标签适用，大型模型服务商须另行取得授权；27b 标签为 Apache-2.0 | [原文](https://huggingface.co/Qwen/Qwen3.8-2.4T-A95B/blob/main/LICENSE) |

## 受限的组件

镜像里打包了这些组件时，除主程序的许可证外还要遵守以下限制。

| 名字 | 条件或限制 | 依据 |
| --- | --- | --- |
| `AMD-ROCm` | 多数组件为开源许可；部分专有包（GPU agent、AOCC 等）须按 AMD 条款分发 | [原文](https://github.com/ROCm/ROCm/blob/HEAD/docs/about/license.md) |
| `Android-SDK` | Android SDK、NDK、系统镜像禁止再分发 | [原文](https://developer.android.com/studio/terms) |
| `Apple-SDK` | macOS、Xcode SDK 禁止再分发 | [原文](https://www.apple.com/legal/sla/docs/xcode.pdf) |
| `Blackfire-Tideways` | 专有 PHP 探针，未找到再分发授权 | [原文](https://github.com/webdevops/Dockerfile/blob/HEAD/docker/php-dev/8.3/Dockerfile) |
| `Claude-Code` | Claude Code 及 claude-agent-sdk 内的二进制保留所有权利，无再分发授权 | [原文](https://github.com/anthropics/claude-code/blob/HEAD/LICENSE.md) |
| `Dameng-DM8` | 专有软件，未找到再分发授权 | [原文](https://github.com/dataease/SQLBot/blob/HEAD/Dockerfile-base) |
| `Docker-Scout-Offload` | scout-cli、docker-offload 受 Docker 订阅协议约束，无再分发授权 | [原文](https://github.com/docker/scout-cli/blob/HEAD/LICENSE) |
| `Elastic-1.0` | Elastic 旧版默认发行版（6.3 至 7.10）的许可，仅限内部使用，禁止向第三方分发 | [原文](https://github.com/elastic/elasticsearch/blob/v7.10.2/licenses/ELASTIC-LICENSE.txt) |
| `Emby` | 禁止复制、修改和分发 Emby Server | [原文](https://emby.media/terms.html) |
| `Enterprise-VPN-Client` | EasyConnect、aTrust、CorpLink、SecureLink 等专有客户端，无再分发授权 | [原文](https://github.com/Hagb/docker-easyconnect/blob/HEAD/README.md) |
| `Envato-Template` | 专有界面模板，第三方再分发权无法确认 | [原文](https://github.com/AnalogJ/scrutiny/blob/HEAD/webapp/frontend/LICENSE.md) |
| `FFmpeg-nonfree` | 以 `--enable-nonfree`（如 libfdk-aac）编译的 FFmpeg 不可再分发 | [原文](https://ffmpeg.org/legal.html) |
| `Firmware` | 只能按各固件自身许可允许的方式分发 | [原文](https://github.com/siderolabs/extensions) |
| `GeoLite2` | MaxMind EULA 限制向第三方披露，须署名并清理旧库；个别镜像按维护者决定放行（镜像站 30 天清理一次） | [原文](https://www.maxmind.com/en/geolite2/eula) |
| `Google-Chrome` | Google Chrome 与 Chrome for Testing（Playwright、Puppeteer 默认下载）禁止复制和分发；Chromium 开源构建不受限 | [原文](https://policies.google.com/terms) |
| `Google-libtpu` | 适用 Google Cloud Platform 条款，不允许第三方再分发 | [原文](https://cloud.google.com/terms/service-terms) |
| `Habana-Gaudi` | Habana 软件包为 Intel 专有软件，未找到再分发授权 | [原文](https://github.com/kubeflow/kubeflow/blob/v1.10.0/components/example-notebook-servers/jupyter-pytorch-gaudi/Dockerfile) |
| `Huawei-CANN` | 昇腾 CANN、MindIE 为华为专有软件，未取得允许再分发的条款 | [原文](https://www.hiascend.com/en/legal/cannua-download) |
| `IBM-Proprietary` | IBM SDK、WebSphere Liberty、MQ 等适用 ILAN，除协议明示外不得分发 | [原文](https://github.com/docker-library/docs/blob/master/websphere-liberty/license.md) |
| `Intel-Proprietary` | oneAPI 工具（VTune、DPC++ 等）、MLC、Movidius 固件；EULA 只允许分发清单内的可再分发部分 | [原文](https://github.com/intel/oneapi-containers/blob/HEAD/licensing/basekit-2024.1.0-devel-ubuntu22.04/license.htm) |
| `Microsoft-Edge` | 专有浏览器，禁止再分发 | [原文](https://github.com/m1k1o/neko/blob/HEAD/apps/microsoft-edge/Dockerfile) |
| `Microsoft-Fonts` | 微软核心字体、雅黑、宋体、Consolas 等不得随镜像再分发；核心字体只允许附 EULA 的完整拷贝，且不得营利 | [原文](https://learn.microsoft.com/en-us/typography/fonts/font-faq) |
| `Microsoft-ODBC` | msodbcsql、mssql-tools 不得单独发布供他人复制；仅允许随增加了主要功能的应用分发可分发代码，并约束下游 | [原文](https://aka.ms/odbc17eula) |
| `Microsoft-Software-License` | 微软软件许可条款，与镜像内模块许可的关系未核实 | [原文](https://github.com/Azure/azure-powershell/blob/HEAD/LICENSE.txt) |
| `Microsoft-SQL-Server` | 专有软件，禁止再分发 | [原文](https://download.microsoft.com/download/4/F/7/4F7E81B0-7CEB-401D-BCFA-BF8BF73D868C/EULAs/License_Dev_Linux.rtf) |
| `Minecraft-Server` | 未经 Mojang 同意不得分发 | [原文](https://www.minecraft.net/en-us/eula) |
| `Miniconda` | Miniconda 可再分发，但不得用于规避 Anaconda 仓库的付费许可；Anaconda 发行版和仓库包另有限制 | [原文](https://www.anaconda.com/legal/terms/miniconda) |
| `MongoDB-Proprietary` | MongoDB Agent、BI Connector、Enterprise Server 禁止再分发 | [原文](https://github.com/mongodb/mongodb-kubernetes-operator/blob/HEAD/scripts/dev/templates/agent/LICENSE) |
| `NVIDIA-Container` | NGC 镜像（nvidia/cuda、cuda-dl-base 等）不得单独分发，只能作为有附加功能的派生容器分发 | [原文](https://developer.download.nvidia.com/licenses/NVIDIA_Deep_Learning_Container_License.pdf) |
| `NVIDIA-CUDA` | CUDA、cuDNN、TensorRT 等只能随有实质附加功能的应用原样分发，并须遵守 EULA；完整 CUDA Toolkit（devel）不得单独分发；CPU 标签无此限制 | [原文](https://docs.nvidia.com/cuda/eula/index.html) |
| `NVIDIA-Isaac-Sim` | 禁止出售、出租、再许可和分发 Isaac Sim 与 Omniverse Kit | [原文](https://www.nvidia.com/en-us/agreements/enterprise-software/isaac-sim-additional-software-and-materials-license/) |
| `NVIDIA-Proprietary` | 驱动、DCGM proprietary、IMEX、HPC-X、MLNX_OFED 等未授权第三方分发 | [原文](https://www.nvidia.com/en-us/agreements/enterprise-software/nvidia-software-license-agreement/) |
| `Ookla-Speedtest-CLI` | 禁止分发和发布 | [原文](https://www.speedtest.net/about/eula) |
| `Oracle-Instant-Client` | 仅可原样分发，不得向用户另收费（FUTC）；19.x 等旧版适用 OTN 条款，还须与最终用户签署许可协议 | [原文](https://www.oracle.com/downloads/licenses/oracle-free-license.html) |
| `Oracle-JDK` | Oracle JDK、Server JRE 只允许与自有程序捆绑分发，不得一般再分发；OpenJDK 不受限 | [原文](https://www.oracle.com/downloads/licenses/javase-license1.html) |
| `Oracle-Proprietary` | Oracle 标准条款下的商业镜像和 Solaris 组件，禁止向第三方分发 | [原文](https://www.oracle.com/downloads/licenses/standard-license.html) |
| `Other-Accelerator-SDK` | 寒武纪、昆仑芯、沐曦、Hailo、Qualcomm、平头哥等厂商 SDK，未找到再分发授权 | [原文](https://hub.docker.com/r/wjie520/vllm_kunlun) |
| `Plex` | 禁止再分发 Plex Media Server | [原文](https://www.plex.tv/about/privacy-legal/plex-terms-of-service/) |
| `Proprietary-AI-CLI` | Copilot、Cursor、Droid、Kiro 等厂商 CLI，禁止单独分发或无再分发授权 | [原文](https://github.com/github/copilot-cli/blob/HEAD/LICENSE.md) |
| `RHEL` | RHEL 及非 UBI 的红帽镜像，不得带 Red Hat 商标再分发 | [原文](https://developers.redhat.com/articles/ubi-faq) |
| `Rockchip` | Rockchip 运行库仅有限授权 | [原文](https://github.com/airockchip/rknn-toolkit2/blob/HEAD/LICENSE) |
| `Socket-Firewall-Enterprise` | `sfw-ent` 标签含该二进制，未找到再分发许可；仅限不含 `sfw-ent` 的标签 | [原文](https://github.com/docker-hardened-images/catalog) |
| `SteamCMD` | 禁止复制和分发 | [原文](https://store.steampowered.com/subscriber_agreement/) |
| `UniFi` | Ubiquiti 专有软件，禁止再分发 | [原文](https://www.ui.com/eula/) |
| `Unity-Editor` | 专有软件，许可不可转授，仅限授权用户 | [原文](https://unity.com/legal/editor-terms-of-service/software) |
| `VS-Code` | 微软官方构建为专有许可，禁止再分发；Code OSS 构建不受限 | [原文](https://code.visualstudio.com/license) |
| `Widevine-CDM` | 内置 CDM 密钥，未找到分发授权 | [原文](https://github.com/music-assistant/server/blob/HEAD/Dockerfile.base) |
| `Windows` | Windows 基础层只能作为自己的合成镜像的一部分分发；仅限 Linux 标签 | [原文](https://learn.microsoft.com/en-us/virtualization/windowscontainers/images-eula) |

## 只有部分标签或用途可用的软件

| 名字 | 可用范围 | 依据 |
| --- | --- | --- |
| `Aerospike` | 仅限 `ce-` 标签，其余为企业版 | [原文](https://github.com/aerospike/aerospike-server/blob/HEAD/LICENSE) |
| `Airflow` | 仅限 2.0.2 及更早；之后的标签装有 Microsoft-ODBC | [原文1](https://github.com/apache/airflow/blob/HEAD/LICENSE)、[原文2](https://github.com/apache/airflow/blob/HEAD/Dockerfile) |
| `ArangoDB` | 仅限 3.11 及更早；3.12 起改用社区许可 | [原文](https://github.com/arangodb/arangodb/blob/v3.11.8/LICENSE) |
| `ArcReel` | 仅限不含 Claude-Code 二进制的旧标签 | [原文](https://github.com/ArcReel/ArcReel/blob/HEAD/LICENSE) |
| `Atlas` | 仅限 `-community` 后缀的标签；默认标签适用 Atlas EULA | [原文](https://github.com/ariga/atlas/blob/HEAD/LICENSE) |
| `Attu` | 仅限 2.5 及更早；2.6.0 起为专有许可，未授予再分发 | [原文](https://github.com/zilliztech/attu/blob/v2.5.10/LICENSE) |
| `AudioMuse-AI` | 不含 `-nvidia` 标签 | [原文](https://github.com/NeptuneHub/AudioMuse-AI/blob/HEAD/LICENSE) |
| `Autoware` | 不含 `-cuda` 标签 | [原文](https://github.com/autowarefoundation/autoware/blob/HEAD/LICENSE) |
| `Caffe` | 仅限 cpu 标签；gpu 标签含完整 CUDA SDK | [原文](https://docs.nvidia.com/cuda/eula/index.html) |
| `Chat2DB` | 仅限 5.3.0 之前；5.3.0 起（含 latest）禁止向外部分发镜像 | [原文](https://github.com/OtterMind/Chat2DB/blob/HEAD/LICENSE) |
| `Chatwoot` | 仅限 `-ce` 标签；默认标签含禁止分发的 enterprise 目录 | [原文](https://github.com/chatwoot/chatwoot/blob/HEAD/enterprise/LICENSE) |
| `Coder` | 企业功能代码按 Coder 企业许可分发 | [原文](https://github.com/coder/coder/blob/HEAD/LICENSE) |
| `CP2K` | 不含 cuda 标签，其最终层为完整 CUDA SDK | [原文](https://github.com/cp2k/cp2k-containers/blob/HEAD/toolchain/2024.1_mpich_generic_cuda_P100_psmp.Dockerfile) |
| `Crate` | 仅限 4.5 及以后；旧 4.x 含专有企业模块 | [原文](https://raw.githubusercontent.com/crate/crate/4.4.3/enterprise/LICENSE) |
| `EasyNode` | BUSL-1.1 只许个人非商业、教育研究和内部评估用途，仅限非商业分发 | [原文](https://github.com/chaos-zhu/easynode/blob/HEAD/LICENSE) |
| `ECK` | 仅限 1.9 及以后；更早版本适用 Elastic-1.0 | [原文](https://github.com/elastic/cloud-on-k8s/blob/v2.16.1/LICENSE.txt) |
| `Elastic-Stack` | Elasticsearch、Kibana、Logstash 仅限 7.11 及以后；6.3 至 7.10 适用 Elastic-1.0 | [原文](https://github.com/elastic/elasticsearch/blob/v8.18.8/LICENSE.txt) |
| `electron-builder` | 不含 wine-chrome 系列标签 | [原文](https://github.com/electron-userland/electron-builder/blob/HEAD/LICENSE) |
| `Frigate` | 不含 `-rk`、`-jetson`、`-tensorrt` 等标签，其内含 Rockchip 或 NVIDIA 组件 | [原文](https://github.com/blakeblackshear/frigate/blob/HEAD/LICENSE) |
| `gsm-sip-bridge` | 免责声明禁止商业部署 | [原文1](https://github.com/selvakn/gsm-sip-bridge/blob/HEAD/LICENSE)、[原文2](https://github.com/selvakn/gsm-sip-bridge/blob/HEAD/DISCLAIMER.md) |
| `Immich-imagegenius` | 含仅限非商业分发的 restic-proxy | [原文1](https://github.com/imagegenius/docker-immich/blob/HEAD/LICENSE)、[原文2](https://github.com/futo-org/backups/blob/HEAD/LICENSE) |
| `InfluxDB` | 不含 data、meta、enterprise 标签 | [原文](https://github.com/influxdata/influxdb/blob/HEAD/LICENSE-MIT) |
| `JumpServer` | 不含带 Oracle-Instant-Client 19.10 的旧版 core 标签 | [原文](https://raw.githubusercontent.com/jumpserver/jumpserver/v3.0.0/Dockerfile) |
| `Kata-Deploy` | 含 NVIDIA 组件，须按 NVIDIA 条款分发 | [原文](https://github.com/kata-containers/kata-containers/blob/HEAD/LICENSE) |
| `Liquibase` | 仅限 5.x；4.x 含 liquibase-commercial.jar，其 Pro EULA 禁止转让和再许可 | [原文](https://raw.githubusercontent.com/liquibase/liquibase/master/LICENSE.txt) |
| `llama-swap` | 仅限 cpu、vulkan 标签 | [原文](https://github.com/mostlygeek/llama-swap/blob/HEAD/LICENSE.md) |
| `llama.cpp` | 不含 cuda、intel 等厂商 SDK 标签 | [原文](https://github.com/ggml-org/llama.cpp/blob/HEAD/LICENSE) |
| `LocalStack` | 仅限 4.12.0 及更早；现行统一镜像为专有版 | [原文](https://github.com/localstack/localstack/blob/v4.12.0/LICENSE.txt) |
| `Maven` | 不含 ibmjava 标签 | [原文](https://github.com/carlossg/docker-maven/blob/HEAD/LICENSE) |
| `Meilisearch-Enterprise` | 含 BUSL-1.1 代码，仅限非生产用途的分发和使用；社区版无此限制 | [原文](https://raw.githubusercontent.com/meilisearch/meilisearch/HEAD/LICENSE-EE) |
| `Monibuca` | 不含 v5、v6 标签，其 FFmpeg 为 nonfree 编译 | [原文](https://github.com/langhuihui/monibuca/blob/v5/LICENSE) |
| `neko` | 仅限 firefox 标签 | [原文](https://github.com/m1k1o/neko/blob/HEAD/LICENSE) |
| `Neo4j` | 仅限 community 标签；enterprise 标签禁止提供给第三方 | [原文](https://neo4j.com/legal-terms/software-agreement/) |
| `Netmaker` | 不含 `-ee` 标签 | [原文](https://github.com/gravitl/netmaker/blob/HEAD/LICENSE.md) |
| `Nexus` | 仅限 Nexus Repository OSS 2.x；nexus3 为专有的 Community Edition | [原文](https://github.com/sonatype/nexus-public/blob/nexus-2.x/LICENSE.txt) |
| `Open-Terminal` | 仅限 `-slim`、`-alpine` 标签 | [原文](https://github.com/open-webui/open-terminal/blob/HEAD/LICENSE) |
| `Open-WebUI-Pipelines` | 不含 `-cuda` 标签 | [原文](https://github.com/open-webui/pipelines/blob/HEAD/LICENSE) |
| `OpenClaw` | 不含 `-browser` 标签，其 amd64 版内置 Google-Chrome | [原文](https://github.com/openclaw/openclaw/blob/HEAD/LICENSE) |
| `OpenInsight-Demo` | 不含 `frontend-tests` 标签，其内置 Google-Chrome 和 Microsoft Edge | [原文1](https://github.com/openinsight-proj/opentelemetry-demo/blob/HEAD/LICENSE)、[原文2](https://github.com/openinsight-proj/opentelemetry-demo/blob/HEAD/src/frontend/Dockerfile.cypress) |
| `OpenTelemetry-Demo-Elastic` | 不含 frontend-tests 标签 | [原文](https://github.com/elastic/opentelemetry-demo/blob/HEAD/LICENSE) |
| `PCL-env` | 仅限 Ubuntu 标签 | [原文](https://github.com/PointCloudLibrary/pcl/blob/HEAD/LICENSE.txt) |
| `Playwright` | 仅限 1.56 及更早；1.57 起内置 Google-Chrome | [原文](https://github.com/microsoft/playwright/blob/HEAD/LICENSE) |
| `PyTorch` | 不含 `-devel` 标签，其含完整 CUDA Toolkit | [原文](https://github.com/pytorch/pytorch/blob/HEAD/LICENSE) |
| `RAGFlow` | 旧版标签内置 Microsoft-ODBC 和 Chrome for Testing，只能作为应用的一部分原样分发 | [原文](https://raw.githubusercontent.com/infiniflow/ragflow/v0.20.0/Dockerfile) |
| `Redash` | 仅限 8.0 及更早；新版装有 Microsoft-ODBC | [原文](https://github.com/getredash/redash/blob/v8.0.0/LICENSE) |
| `RedisInsight` | 仅限 2.x 及以后；1.x 未公开源码 | [原文](https://github.com/RedisInsight/RedisInsight/blob/HEAD/LICENSE) |
| `Restate` | 不得用作公共 Restate 平台服务 | [原文](https://github.com/restatedev/restate/blob/HEAD/LICENSE) |
| `SonarQube` | 仅限 community 标签（含 SSAL 分析器，限非竞争用途）；developer、enterprise、datacenter 标签为商业版 | [原文](https://github.com/SonarSource/sonarqube/blob/master/LICENSE.txt) |
| `speaches` | 仅限 `-cpu` 标签 | [原文](https://github.com/speaches-ai/speaches/blob/HEAD/LICENSE) |
| `Stirling-PDF` | 仅限 1.0 之前；1.0 起含专有目录 | [原文](https://github.com/Stirling-Tools/Stirling-PDF/blob/v0.46.2/LICENSE) |
| `VictoriaMetrics` | 不含 enterprise 标签，其为商业版 | [原文](https://github.com/VictoriaMetrics/VictoriaLogs/blob/HEAD/LICENSE) |
| `Weaviate` | 仅限 1.40 之前；1.40 起服务端编入企业许可代码 | [原文](https://github.com/weaviate/weaviate/blob/v1.39.0/LICENSE) |

## 不收录的软件

专有软件、企业版，或含有禁止再分发代码的镜像。

| 名字 | 条件或限制 | 依据 |
| --- | --- | --- |
| `115-Client` | 镜像安装 115 官方专有客户端；115 协议：仅可为非商业目的使用，未经书面许可任何人不得分发、复制 | [原文](https://115.com/agreement.html) |
| `AI-Dock` | 分发镜像需作者明确授权 | [原文](https://github.com/ai-dock/comfyui/blob/main/LICENSE.md) |
| `AlloyDB-Omni` | google/alloydbomni 条款 3.2: you will not sell, resell, sublicense, transfer, or distribute any or all of the Software | [原文](https://cloud.google.com/terms/alloydb-omni-marketplace-terms) |
| `Appsmith-EE` | 企业版镜像，未能取得其分发许可文本 | [原文](https://hub.docker.com/r/appsmith/appsmith-ee) |
| `Atlas-EULA` | atlas 默认标签和 atlas-agent 适用，未取得原文 | [原文](https://atlasgo.io/community-edition) |
| `Atlassian` | Jira、Confluence 等为商业软件；协议写明 you will not ... rent, lease, distribute, sell, sublicense, transfer, or provide access to the Software to a third party | [原文](https://www.atlassian.com/legal/archives/software-license-agreement/software-license-agreement08012023) |
| `authentik-Enterprise` | server 镜像含 `authentik/enterprise` 代码：it is forbidden to copy, merge, publish, distribute | [原文](https://github.com/goauthentik/authentik/blob/HEAD/authentik/enterprise/LICENSE) |
| `Automatisch-Enterprise` | 镜像 COPY 全仓库，含 .ee. 企业版文件；其许可 it is forbidden to copy, merge, publish, distribute, sublicense, and/or sell the Software | [原文](https://github.com/automatisch/automatisch/blob/HEAD/LICENSE.enterprise) |
| `Baserow-Premium` | 镜像含 premium 与 enterprise 目录；PE 许可 it is forbidden to copy, merge, publish, distribute, sublicense, and/or sell the Software | [原文](https://github.com/baserow/baserow/blob/HEAD/premium/LICENSE) |
| `Budibase-SQS` | 镜像内置 Structured Query Server；其许可 shall not permit sub-licensing, resale or transfer of the Product to third parties | [原文](https://github.com/Budibase/budibase/blob/HEAD/SQS_LICENSE) |
| `Bytebase-Enterprise` | 二进制编入 backend/enterprise 代码；企业许可 it is forbidden to copy, merge, publish, distribute, sublicense, and/or sell the Software | [原文](https://github.com/bytebase/bytebase/blob/HEAD/LICENSE.enterprise) |
| `Calico-Enterprise` | calico-enterprise 为商业软件，禁止分发 | [原文](https://www.tigera.io/legal/subscription-agreement/) |
| `CloudDrive2` | 闭源软件，EULA 规定 The user shall not ... copy, or distribute CloudDrive in any way | [原文](https://www.clouddrive2.com/eula.html) |
| `Cloudflare-One-Client` | cloudflare/mesh 是运行专有 Cloudflare One Client 的节点镜像，应用条款仅授予 personal, revocable, non-transferable license | [原文](https://www.cloudflare.com/application/terms/) |
| `Conduktor` | conduktor-console、conduktor-gateway 为商业软件，EULA 规定不得 sublicense, sell, distribute | [原文](https://www.conduktor.io/legal/eula) |
| `Confluent-Enterprise` | cp-server、cp-enterprise-* 为商业组件，Confluent 许可协议仅授予 non-sublicensable, non-transferable 的使用权，未授予分发权；社区版镜像可以 | [原文](https://www.confluent.io/legal/confluent-license-agreement/) |
| `Couchbase-Enterprise` | latest 与 enterprise 标签为企业版，协议禁止 transfer, sell, rent, lease, lend, distribute, or sublicense the Software to any third party | [原文](https://scancode-licensedb.aboutcode.org/couchbase-enterprise.LICENSE) |
| `Datadog` | 部分镜像受 Datadog EULA 限制，禁止分发 | [原文](https://datadoghq.com/legal/eula) |
| `DataEase-xpack` | 专有的 xpack 许可校验器和 sqlbot-xpack，找不到再分发许可 | [原文](https://github.com/dataease/SQLBot/blob/HEAD/Dockerfile-base) |
| `Dataiku-DSS` | 商业软件，许可条款禁止 provide access to, distribute, sell or sublicense the Software to a third party | [原文](https://downloads.dataiku.com/publicdocs/Dataiku_License_Terms.pdf) |
| `DataStax-DSE` | dse-server、dse-studio、dse-opscenter 许可写明 without the right to re-distribute to any third party | [原文](https://github.com/datastax/docker-images/blob/HEAD/LICENSE) |
| `DevDocs` | 打包了非开源许可的文档（如 Tailwind CSS） | [原文](https://github.com/tailwindlabs/tailwindcss.com#license) |
| `Dify-Enterprise` | langgenius/dify-ee-api 等为 Dify 企业版，EULA 禁止未经书面同意 lease, license ... sublicense, distribute | [原文](https://dify.ai/legal/end-user-license-agreement) |
| `Dokploy-Proprietary` | dokploy/dokploy 含 proprietary 目录代码，其许可写明 it is forbidden to copy, merge, publish, distribute, sublicense, and/or sell | [原文](https://github.com/Dokploy/dokploy/blob/HEAD/LICENSE_PROPRIETARY.md) |
| `DPanel` | 自定义协议：未获商业授权之前，不得将本软件用于商业用途，且未授予再分发权 | [原文](https://github.com/donknap/dpanel/blob/HEAD/LICENSE) |
| `Dragonfly` | Dragonfly 源码可得许可：只能作为自有应用的一部分分发，且不得作为独立数据库分发(not distributed or made available as a standalone database) | [原文](https://github.com/dragonflydb/dragonfly/blob/HEAD/LICENSE.md) |
| `DynamoDB-Local` | amazon/dynamodb-local 的 LICENSE.txt 写明 You may not ... sell, rent, lease, lend, loan, distribute ... the Software | [原文](https://d1ni2b6xgvw0s0.cloudfront.net/v2.x/dynamodb_local_latest.tar.gz) |
| `Dynatrace` | Dynatrace 订阅条款禁止分发 | [原文](https://assets.dynatrace.com/global/legal/Online-SA-April-2023-English.pdf) |
| `Flowise-Enterprise` | 镜像整库构建，含 enterprise 目录；其商业许可：it is forbidden to copy, merge, publish, distribute, sublicense, and/or sell | [原文](https://github.com/FlowiseAI/Flowise/blob/HEAD/packages/server/src/enterprise/LICENSE.md) |
| `GeneMarkS` | 镜像内置 GeneMarkS+；许可规定 Users may not Sublicense or otherwise transfer the Product | [原文](https://github.com/ncbi/pgap/blob/HEAD/GeneMarkS_Software_License.txt) |
| `GitLab-EE` | gitlab/gitlab-ee 为企业版，EE License: it is forbidden to copy, merge, publish, distribute, sublicense, and/or sell the Software | [原文](https://gitlab.com/gitlab-org/gitlab/-/raw/master/ee/LICENSE) |
| `Grafana-Enterprise` | grafana/grafana-enterprise 适用 Grafana Labs License,1.2 禁止 transfer, sell, rent, lease, distribute, sublicense | [原文](https://grafana.com/legal/grafana-labs-license/) |
| `GreptimeDB-Enterprise` | greptime-ent-cloud-dev、enterprise-dashboard 为企业版，未找到再分发授权 | [原文](https://raw.githubusercontent.com/GreptimeTeam/greptimedb/HEAD/README.md) |
| `Harness-Self-Managed` | `*-signed` 自托管专有服务镜像，订阅条款 1.3: will not resell or sublicense | [原文](https://www.harness.io/legal/subscription-terms) |
| `HashiCorp-Enterprise` | vault-enterprise consul-enterprise 等企业版；评估条款：not sublicense, sell, rent, lease, transfer, assign, or distribute the Software to third parties | [原文](https://hashicorp.com/en/terms-of-evaluation) |
| `HiveMQ-Enterprise` | hivemq4 为专有企业版；订阅协议 5.3: Customer may only access, use, download and make copies in accordance with this Agreement and an Order | [原文](https://www.hivemq.com/static/legal/2w3VvUUbs2/enterprise-subscription-agreement-inc.pdf) |
| `IB-Gateway` | 盈透 IB Gateway 客户端，依据 IB 客户协议；安装时的 EULA 未取到 | [原文](https://www.lynxbroker.com/media/doc/ib_clientagreement.pdf) |
| `Joplin-Server` | Joplin Server Personal Use License 只授予访问和使用权，限个人非商业，禁止为商业目的 copying ... distributing，未授予再分发权 | [原文](https://raw.githubusercontent.com/laurent22/joplin/HEAD/packages/server/LICENSE.md) |
| `JuiceFS-Enterprise` | juicedata/mount 的 ee 标签含 JuiceFS 企业版专有客户端，服务条款写明不得 reproduce, duplicate, copy, sell, resell any portion of the Service | [原文](https://juicefs.com/term/service) |
| `Keep-EE` | 含 ee/ 代码，EE 许可禁止分发 | [原文](https://github.com/keephq/keep/blob/HEAD/ee/LICENSE) |
| `Kong-Enterprise` | kong/kong-gateway 为 Kong 企业版，协议 4(v) 禁止 distribute, sell, or license the Software to third parties | [原文](https://konghq.com/legal/enterprise-software-license) |
| `Langfuse-EE` | 构建未剔除 ee 目录 EE 许可禁止复制和分发 | [原文](https://raw.githubusercontent.com/langfuse/langfuse/main/ee/LICENSE) |
| `Lightstreamer` | 包内许可协议 2.4: 仅可为备份复制，Licensee shall not make any other copies；1.5 不可转让或再许可 | [原文](https://lightstreamer.com/distros/ls-server/7.4.9/Lightstreamer-7.4.9.tar.gz) |
| `LiteLLM-Enterprise` | 含 litellm-enterprise 企业代码，其许可禁止复制和分发 | [原文](https://pypi.org/project/litellm-enterprise/0.1.97/) |
| `LunaFox-Agent` | 闭源 Agent；声明不授予 public/third-party redistribution, external registry forwarding | [原文](https://github.com/yyhuni/lunafox/blob/HEAD/NOTICE-CLOSED-ARTIFACTS.md) |
| `MapTiler` | maptiler/server 与 maptiler/engine 为专有软件；条款：You may not resell or redistribute, rent, lease, lend, sell or sublicense our Products | [原文](https://www.maptiler.com/terms/) |
| `MariaDB-Enterprise` | mariadb/mariadb-enterprise-operator-* 镜像：条款禁止 distribute, redistribute, rent, lease, lend or sublicense | [原文](https://legal.mariadb.com/agreements/enterprise/MariaDB_Enterprise_Operator_License_Terms_2025-02-13.pdf) |
| `Metabase-Enterprise` | metabase/metabase-enterprise 二进制按 Metabase Commercial License 发布 | [原文](https://github.com/metabase/metabase/blob/HEAD/LICENSE.txt) |
| `MinIO-AIStor` | aistor 为商业软件，禁止再分发 | [原文](https://www.min.io/legal/aistor-free-agreement) |
| `Mirantis-Docker-Enterprise` | mirantis/ucp 与 dtr 系列为商业版 Docker Enterprise；协议禁止 distribute, license, sublicense, lease, rent, loan, or otherwise transfer the Licensed Software to any third party | [原文](https://a.storyblok.com/f/189401/x/f949e7cfc0/docker-software-end-user-agreement_april-2019.pdf) |
| `mirrord-Operator` | 含闭源的 operator，条款禁止分发 | [原文](https://metalbear.com/legal/terms/) |
| `MT-Photos` | 专有软件；用户协议：不得对本软件进行任何形式的复制、出租、出售、分发、再许可 | [原文](https://mtmt.tech/docs/guide/user_agreement/) |
| `Music-Tag-Web` | README 附加协议：禁止任何形式的商业用途，不得使用本代码进行任何形式的牟利/贩卖/传播，且声明与 GPL 冲突时以附加协议为准 | [原文](https://github.com/xhongc/music-tag-web/blob/HEAD/README.md) |
| `n8n-EE` | `.ee` 企业代码：it is forbidden to copy, merge, publish, distribute, sublicense, and/or sell the Software | [原文](https://github.com/n8n-io/n8n/blob/HEAD/LICENSE_EE.md) |
| `Nexus-Community-Edition` | nexus3 为 Community Edition，受专有 EULA 约束：non-sublicensable，且不得 market, sell, resell, rent, sublicense, distribute or lease the Product | [原文](https://www.sonatype.com/dnt/usage/community-edition-eula) |
| `NGINX-Plus` | nginxinc/ingress-demo 镜像层从 pkgs.nginx.com/plus 安装 nginx-plus；官方文档写明 Never upload your NGINX Plus images to a public repository such as Docker Hub. Doing so violates your license agreement | [原文](https://docs.nginx.com/nginx/admin-guide/installing-nginx/installing-nginx-docker/) |
| `ONLYOFFICE-Enterprise` | onlyoffice/documentserver-ee 等企业版镜像受 EULA 约束：You shall not copy or reproduce in any other way ONLYOFFICE except for backup or archival purposes | [原文](https://origin2.cdn.componentsource.com/sites/default/files/resources/onlyoffice/910901/onlyoffice-docs-enterprise-edition-eula.pdf) |
| `Open-WebUI-Terminals` | terminals 使用企业许可，禁止分发 | [原文](https://github.com/open-webui/terminals/blob/HEAD/LICENSE) |
| `OpenFaaS-CE` | OpenFaaS CE EULA 禁止分发 | [原文](https://github.com/openfaas/faas/blob/master/EULA.md) |
| `Pangolin-EE` | fosrl/pangolin 的 ee 标签为 Fossorial Commercial 构建；商业许可文件：Unauthorized use, copying, modification, or distribution is strictly prohibited | [原文](https://github.com/fosrl/pangolin/blob/HEAD/LICENSE) |
| `Portainer-BE` | portainer/portainer-ee 为商业版，EULA 禁止 market, sell, resell, rent, distribute or lease the Products | [原文](https://www.portainer.io/legal/business-edition-end-user-license-agreement) |
| `PVS-Studio` | clickhouse/pvs-test 安装了专有商业软件 PVS-Studio（需 LICENCE_KEY 的 pvs-studio deb 包），无再分发授权 | [原文](https://github.com/ClickHouse/ClickHouse/blob/v21.8.15.7-lts/docker/test/pvs/Dockerfile) |
| `Redis-Enterprise` | redislabs/redis、redis/rdi-* 按 Redis Software 协议授权，禁止 sell, sublicense, rent, lease, distribute | [原文](https://redis.io/legal/software-agreement/) |
| `Redpanda-Community` | 现行社区版协议写明 You will not distribute ... or otherwise make the Software available to any person outside Your Legal Entity | [原文](https://www.redpanda.com/legal/redpanda-community-edition-license) |
| `Retool` | Retool 专有软件；客户条款仅授予 non-sublicensable, non-transferable 许可且 solely as necessary to use the Retool Platform | [原文](https://docs.retool.com/legal/customer-terms-of-service) |
| `Rocket.Chat-EE` | 官方镜像的发行包含 ee/packages 代码（如 presence）；EE 许可写明 forbidden to copy, merge, publish, distribute | [原文](https://github.com/RocketChat/Rocket.Chat/blob/develop/apps/meteor/ee/LICENSE) |
| `RustDesk-Server-Pro` | 专有软件，条款写明 You are not allowed to rent, lease, lend, sell, redistribute, or sublicense the Software | [原文](https://rustdesk.com/terms) |
| `Siemens-Developer-Portal` | developer-portal-partners 许可限定用途 | [原文](https://github.com/siemens/developer-portal-partners/blob/HEAD/LICENSE.md) |
| `SigNoz-EE` | Makefile 指定 signoz/signoz 为企业版构建；ee 许可原文 it is forbidden to copy, merge, publish, distribute, sublicense, and/or sell the Software | [原文](https://github.com/SigNoz/signoz/blob/HEAD/ee/LICENSE) |
| `Solace-PubSub` | 专有软件；原文 Licensee will not: assign, sublicense, sell, rent, lease or distribute the Software | [原文](https://solace.com/wp-content/uploads/2025/08/Solace-Non-Production-Software-License-v1.0-21Aug2025.pdf) |
| `Sourcegraph-Enterprise` | sourcegraph/server 等含企业版代码；原文 it is forbidden to copy, merge, publish, distribute, sublicense, and/or sell the Software | [原文](https://github.com/sourcegraph/sourcegraph-public-snapshot/blob/HEAD/LICENSE.enterprise) |
| `StreamNative` | sn-platform 与 StreamNative operator 镜像为商业产品；原文 will require a valid StreamNative subscription | [原文](https://hub.docker.com/r/streamnative/sn-platform) |
| `SuperTokens-EE` | 镜像含 ee/ 代码，EE 许可禁止分发 | [原文](https://github.com/supertokens/supertokens-core/blob/master/ee/LICENSE.md) |
| `SurrealDB-Enterprise` | surrealdb-enterprise 为企业版，未找到再分发授权 | [原文](https://github.com/surrealdb/surrealdb/blob/HEAD/LICENSE) |
| `Tabby-EE` | 默认构建含 `ee/`: it is forbidden to copy, merge, publish, distribute, sublicense, and/or sell the Software | [原文](https://github.com/TabbyML/tabby/blob/HEAD/ee/LICENSE) |
| `TDengine-Enterprise` | idmp-ee 与 tsdb-ee 等为企业版；原文 TDengine IDMP Enterprise Edition is proprietary software | [原文](https://hub.docker.com/r/tdengine/idmp-ee) |
| `TeamCity` | jetbrains/teamcity-server 为专有软件，协议 3(e)(vi) 禁止 resell or otherwise provide TeamCity ... to any third party | [原文](https://www.jetbrains.com/legal/docs/teamcity/license/) |
| `TeamSpeak` | 专有软件，条款仅授予使用权（free of charge 版 exclusively available to non-commercial groupings and consumers），无任何再分发授权 | [原文](https://github.com/TeamSpeak-Systems/teamspeak-linux-docker-images/blob/master/LICENSE) |
| `Tectonic` | CoreOS Tectonic 商业产品镜像，未找到再分发授权 | [原文](https://quay.io/api/v1/repository?namespace=coreos&public=true) |
| `TiDB-Enterprise` | pingcap/tidb-enterprise 等企业版镜像；订阅条款禁止 providing Subscription services (in whole or in part) to third parties 及 any redistribution of software | [原文](https://www.pingcap.com/legal/online-transactional-pingcap-master-agreement-schedule-a-tidb-enterprise-subscription/) |
| `tinyMediaManager` | v4 标签打包了 tinyMediaManager 4.x，EULA 写明 not to lease, rent, loan, redistribute, sublease, sublicense the Software | [原文](https://www.tinymediamanager.org/eula/) |
| `VerneMQ` | vernemq/vernemq 官方二进制镜像受 EULA 约束：You must not ... distribute, publish, transfer, or otherwise make available the Software to any Third Party | [原文](https://vernemq.com/end-user-license-agreement) |
| `VictoriaMetrics-Enterprise` | vmanomaly、vmgateway、vmbackupmanager 及各仓库 -enterprise 标签为企业版；ESA 仅允许订阅客户为使用功能而分发 | [原文](https://victoriametrics.com/legal/esa/) |
| `WandB-Server` | wandb/local 等为 W&B 专有服务端；条款禁止 resell, distribute, sub-license or rent the W&B Assets | [原文](https://site.wandb.ai/terms/) |
| `Weaviate-Enterprise` | 1.40 起服务端编入 `wl` 目录的企业许可代码，保留所有权利，须另行取得企业许可 | [原文](https://github.com/weaviate/weaviate/blob/HEAD/wl/LICENSE-WEAVIATE) |
| `Zabbix-Bridge-Adapter` | zabbix/zabbix-bridge-adapter 为专有软件；EULA：you shall not copy, reproduce, distribute, sell, lease, rent, sublicense | [原文](https://www.zabbix.com/mobile_app_eula) |
| `Zend-Server` | 镜像含完整专有 Zend Server；EULA 仅许可分发的前提是 does not distribute the entire Zend Server Software program | [原文](https://www.zend.com/system/files?file=2025-05/zend-eula.pdf) |
| `ZFile-Pro` | 收费专业版(开源版 MIT 不覆盖)，未找到其再分发条款 | [原文](https://hub.docker.com/r/zhaojun1998/zfile-pro) |

## 状态

| 名字 | 含义 |
| --- | --- |
| `Build-Script-Unlicensed` | 内含软件的许可证已核实，但构建脚本仓库没有 LICENSE |
| `Layers-Unchecked` | 按许可证和 Dockerfile 判断，没有逐层检查镜像内的软件 |
| `No-License-Found` | 找不到源码仓库、许可证或公开源码，不收录 |
| `Not-Enumerable` | 仓库列表无法列全或任何人都可发布，不能整体放行，只能逐个镜像加入 |
| `Not-Found` | 镜像或命名空间已失效、为空或不公开 |
| `Org-License` | 没有找到镜像自己的许可证，按同组织主仓库或其他仓库的许可证处理 |
| `Owner-Authorized` | 由镜像的版权方或维护者自行发布 |
| `See-Link` | 页面未给出标准许可证标识，复审未见禁止再分发的内容，以链接为准 |
| `Third-Party-Repack` | 转存或重打包他人镜像，原始条款不明 |
| `Unverified` | 构建来源、内含组件或再分发条款无法确认，核实后可改为放行 |
| `Upstream-Unlicensed` | fork 仓库补充了 LICENSE，但原仓库没有许可证，原始代码未见原作者授权 |
