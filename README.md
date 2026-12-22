# iKuai 4.0.318 · 10001 / 10002

## 升级包和安装包

| 固件 ID | 系统升级 | 一键安装镜像 |
| --- | --- | --- |
| 10001 | [下载 BIN](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10001_Build202611301429.bin) | [IMG.GZ](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10001_Build202611301429.img.gz) |
| 10002 | [下载 BIN](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10002_Build202611301429.bin) | [IMG.GZ](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10002_Build202611301429.img.gz) |

**升级只选与设备 ID 一致的 BIN，下载后可直接在固件升级页选择。** 两份 BIN 均与上一版菜单修订版完全相同。请先备份配置和容器数据，勿跨 ID 刷写。

已有菜单修订版无需重复刷机。要更新 Docker 入口，在「插件管理 → 插件市场 → 手动安装插件」安装 [Docker 安装助手 1.0.3](https://baby666666.github.io/plugins_v4/ipk/plugin-dockerentry-x86_64-v1.0.3-Build202612221625.ipk)，然后刷新整个管理页面。已有 Docker 容器 1.1.26 可直接使用。尚未安装时，打开「扩展服务 → Docker」，按提示安装或选择 [本地容器 IPK](https://baby666666.github.io/plugins_v4/ipk/plugin-docker-x86_64-v1.1.26-Build202612162030.ipk)。

## 国内一键安装

**仅用于全新安装，会清空目标盘。** 请先备份并核对目标盘。在 x86_64 Linux 的 root 交互终端复制对应 ID 的一整行。使用 UEFI、512 字节逻辑扇区、至少 4 GB 内存，准备 Bash 4 以上、curl 和 sha256sum。

国内和国外都使用 [bin456789/reinstall](https://github.com/bin456789/reinstall)。国内命令下载[已核对的 GitHub 原版脚本](https://github.com/bin456789/reinstall/blob/f34723233e315b88db0e8e79bd830740743f8bc0/reinstall.sh)，依次尝试两条加速线路和直连。脚本和镜像均通过 SHA-256 校验后，直接运行 `reinstall.sh dd`。上游参数 `--force-cn` 跳过外部定位，后续引导文件由安装器使用国内源下载。

### 10001 · 国内

```bash
(set -o pipefail; for p in https://gh-proxy.com/ https://gh-proxy.org/ ''; do img="${p}https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10001_Build202611301429.img.gz"; curl -qfL --connect-timeout 10 --max-time 60 "${p}https://raw.githubusercontent.com/bin456789/reinstall/f34723233e315b88db0e8e79bd830740743f8bc0/reinstall.sh" -o reinstall.sh && echo 'b7d63b59f95ea8ec1f62ee83bf25e91630bae4ad1294de44bcb9ae3c7d5e0033  reinstall.sh' | sha256sum -c - || continue; curl -qfL --connect-timeout 10 --max-time 1200 -A Wget/1.21.4 "$img" | sha256sum | grep -q '^027e802ccfa1ccf1a39c95f113e8fd8954244e880a2e59202ea8e182bae1925c ' || continue; bash reinstall.sh dd --force-cn --img "$img"; exit $?; done; echo '下载或校验失败，安装已停止。' >&2; exit 1)
```

### 10002 · 国内

```bash
(set -o pipefail; for p in https://gh-proxy.com/ https://gh-proxy.org/ ''; do img="${p}https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10002_Build202611301429.img.gz"; curl -qfL --connect-timeout 10 --max-time 60 "${p}https://raw.githubusercontent.com/bin456789/reinstall/f34723233e315b88db0e8e79bd830740743f8bc0/reinstall.sh" -o reinstall.sh && echo 'b7d63b59f95ea8ec1f62ee83bf25e91630bae4ad1294de44bcb9ae3c7d5e0033  reinstall.sh' | sha256sum -c - || continue; curl -qfL --connect-timeout 10 --max-time 1200 -A Wget/1.21.4 "$img" | sha256sum | grep -q '^5a33fa06c2adeaaac895c959e4eabe296cf5d9cbe6670d4106ad03fe0b469c9a ' || continue; bash reinstall.sh dd --force-cn --img "$img"; exit $?; done; echo '下载或校验失败，安装已停止。' >&2; exit 1)
```

预检会读取完整镜像，无需另存镜像。安装器在重启后从选定地址重新下载，不会重新选线或复核整包摘要。请仅在信任该线路且重启后网络可用时使用。两版镜像使用 MBR 分区表，遇到 UEFI 兼容性提示且不能确认时请停止。

## GitHub 直连安装

### 10001

```bash
curl -fL https://raw.githubusercontent.com/bin456789/reinstall/main/reinstall.sh -o reinstall.sh && bash reinstall.sh dd --img 'https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10001_Build202611301429.img.gz'
```

### 10002

```bash
curl -fL https://raw.githubusercontent.com/bin456789/reinstall/main/reinstall.sh -o reinstall.sh && bash reinstall.sh dd --img 'https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10002_Build202611301429.img.gz'
```

整盘安装后默认开启 WAN 管理。首次启动请先在隔离网络内改密并限制管理来源，等待插件加载后再刷新管理页。

## AI 复现包

[下载双版 AI 复现包](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai_4.0.318_AI_Reproduce_10001_10002.zip) · [查看发布记录和 SHA-256](https://github.com/baby666666/ikuai-ok/releases/tag/v4.0.318-docker-direct)
