# iKuai 4.0.318 · 10001 / 10002

## 升级包和安装包

| 固件 ID | 系统升级 | 一键安装镜像 | 离线整盘安装 |
| --- | --- | --- | --- |
| 10001 | [下载 BIN](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10001_Build202611301429.bin) | [IMG.GZ](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10001_Build202611301429.img.gz) | [TAR.GZ](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10001_Build202611301429.tar.gz) |
| 10002 | [下载 BIN](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10002_Build202611301429.bin) | [IMG.GZ](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10002_Build202611301429.img.gz) | [TAR.GZ](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10002_Build202611301429.tar.gz) |

**升级只选与设备 ID 一致的 BIN，下载后可直接在固件升级页选择。** 两份 BIN 均与上一版菜单修订版完全相同。请先备份配置和容器数据，勿跨 ID 刷写。

已有菜单修订版无需重复刷机。要更新 Docker 入口，在「插件管理 → 插件市场 → 手动安装插件」安装 [Docker 安装助手 1.0.3](https://baby666666.github.io/plugins_v4/ipk/plugin-dockerentry-x86_64-v1.0.3-Build202612221625.ipk)，然后刷新整个管理页面。已有 Docker 容器 1.1.26 可直接使用。尚未安装时，打开「扩展服务 → Docker」，按提示安装或选择 [本地容器 IPK](https://baby666666.github.io/plugins_v4/ipk/plugin-docker-x86_64-v1.1.26-Build202612162030.ipk)。

## 国内一键安装

**仅用于全新安装，会清空目标盘。** 在 x86_64 Linux 的 root 交互终端中复制对应 ID 的一整行。使用 UEFI、512 字节逻辑扇区、至少 4 GB 内存，准备 Bash 4 以上、curl、sha256sum 和 120 MiB 临时空间。

### 10001 · 国内

```bash
(id=10001; f=$(mktemp) || exit 1; trap 'rm -f "$f"' EXIT; for p in https://gh-proxy.com/ https://gh-proxy.org/ ''; do if curl -qfsSL --proto '=https' --proto-redir '=https' --connect-timeout 10 --max-time 45 --max-filesize 65536 -o "$f" "${p}https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/install-cn.sh" && printf '%s  %s\n' de3cfa326174384dc72c5d59f42d066d1e82ed2b2364893be7933c64310e7ae1 "$f" | sha256sum -c -; then bash "$f" "$id"; exit $?; fi; done; echo '安装脚本下载或校验失败，请使用离线包。' >&2; exit 1)
```

### 10002 · 国内

```bash
(id=10002; f=$(mktemp) || exit 1; trap 'rm -f "$f"' EXIT; for p in https://gh-proxy.com/ https://gh-proxy.org/ ''; do if curl -qfsSL --proto '=https' --proto-redir '=https' --connect-timeout 10 --max-time 45 --max-filesize 65536 -o "$f" "${p}https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/install-cn.sh" && printf '%s  %s\n' de3cfa326174384dc72c5d59f42d066d1e82ed2b2364893be7933c64310e7ae1 "$f" | sha256sum -c -; then bash "$f" "$id"; exit $?; fi; done; echo '安装脚本下载或校验失败，请使用离线包。' >&2; exit 1)
```

命令会校验[国内安装脚本](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/install-cn.sh)，使用 CNB 获取安装程序，依次尝试两条加速线路和直连。镜像首段及全量校验均通过后才会调用安装程序。只测试下载时，把命令中的 `bash "$f" "$id"` 改为 `bash "$f" "$id" --check`。

请核对目标盘和启动方式。这两版使用 MBR 分区表，部分 UEFI 主机会收到启动兼容性提示。不能确认兼容时请停止。上游[安装器](https://github.com/bin456789/reinstall)重启后会从选中地址再次下载镜像，届时不会重新选线或复核完整摘要。加速线路由第三方提供，网络不稳定或不信任来源时请使用离线包。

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
