# iKuai 4.0.318 · 10001 / 10002

## 升级包和安装包

| 固件 ID | 系统升级 | 一键安装镜像 |
| --- | --- | --- |
| 10001 | [下载 BIN](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10001_Build202611301429.bin) | [IMG.GZ](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10001_Build202611301429.img.gz) |
| 10002 | [下载 BIN](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10002_Build202611301429.bin) | [IMG.GZ](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10002_Build202611301429.img.gz) |

**升级只选与设备 ID 一致的 BIN，下载后可直接在固件升级页选择。** 两份 BIN 均与上一版菜单修订版完全相同。请先备份配置和容器数据，勿跨 ID 刷写。

**修复 Docker「前往设置」404，无需重刷。** 10001、10002 的安装镜像预装了旧版插件。请先备份配置和容器数据，在「插件管理 → 插件市场」更新软件源，安装或更新 [Docker 安装助手 1.0.4](https://baby666666.github.io/plugins_v4/ipk/plugin-dockerentry-x86_64-v1.0.4-Build202612221940.ipk) 并整页刷新。停用容器和 Docker 服务后，从「插件管理」打开助手，点「更新 Docker」，或选择 [Docker 容器 1.1.27 本地 IPK](https://baby666666.github.io/plugins_v4/ipk/plugin-docker-x86_64-v1.1.27-Build202612221940.ipk)。更新后刷新管理页。只更新助手不会修复旧链接。

没有工作盘时，点「前往设置」进入「系统管理 → 磁盘管理 → 磁盘分区」。已有普通存储分区可直接在 Docker「服务设置」选择，请勿格式化有数据的盘。设置好工作盘并开启服务后，返回应用市场重新选择应用。

## 国内一键安装

**仅用于全新安装，会清空目标盘。** 请先备份并核对目标盘。在 x86_64 Linux 的 root 交互终端复制对应 ID 的一整行。使用 UEFI、512 字节逻辑扇区、至少 4 GB 内存，准备 Bash 4 以上、curl 和 sha256sum。

国内和国外都运行 [bin456789/reinstall 原版安装脚本](https://github.com/bin456789/reinstall/blob/f34723233e315b88db0e8e79bd830740743f8bc0/reinstall.sh)。国内命令会核对脚本的 SHA-256，使用 `--force-cn` 获取引导文件。

**快速安装**会同时测试两条加速线路和 GitHub 直连。每条线路最多取镜像开头 1 MiB，核对分段范围、总大小和该段的 SHA-256，选用最先通过的线路。**这只验证了开头一段。** 如需在重启前核对整个镜像，请展开下方的完整预检命令。

两种方式都会在重启后从选定的地址下载完整镜像并写盘。此时原版安装器不会换线或复核完整摘要，请确认信任所选线路且重启后网络可用。两版镜像使用 MBR 分区表，遇到 UEFI 兼容性提示且不能确认时请停止。

### 10001 · 国内快速安装

```bash
(set -o pipefail; src=https://raw.githubusercontent.com/bin456789/reinstall/f34723233e315b88db0e8e79bd830740743f8bc0/reinstall.sh; img=https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10001_Build202611301429.img.gz; paths=(https://gh-proxy.com/ https://gh-proxy.org/ ''); fetch(){ curl -qfsSL --proto '=https' --connect-timeout 5 "$@"; }; probe(){ t=$(mktemp) || return 1; trap 'rm -f -- "$t"' EXIT; fetch --http1.1 -A Wget/1.21.4 -m 25 -r 0-1048575 --max-filesize 1048576 -D - -o "$t" "$1" | grep -i '^content-range: *bytes 0-1048575/110226576[[:space:]]*$' >/dev/null && sha256sum "$t" | grep -q '^01d4a1323a9e0dc5ae7d222524539a98bbcb8934b569897a13c7122ce1fecfdb ' || return 1; rm -f -- "$t"; trap - EXIT; echo "$1"; }; f=$(mktemp) || exit 1; trap 'rm -f -- "$f"' EXIT; echo 'ID10001 正在并行测速，仅核对镜像前 1 MiB，整盘安装会清空目标盘。'; for p in "${paths[@]}"; do fetch -m 12 --max-filesize 262144 -o "$f" "$p$src" && sha256sum "$f" | grep -q '^b7d63b59f95ea8ec1f62ee83bf25e91630bae4ad1294de44bcb9ae3c7d5e0033 ' || continue; read -r -u 3 url || { echo '没有通过分段校验的线路。' >&2; exit 1; }; echo "已选 $url"; bash "$f" dd --force-cn --img "$url" 3<&-; exit $?; done 3< <(for p in "${paths[@]}"; do probe "$p$img" & done; wait); echo '原版安装脚本下载或校验失败。' >&2; exit 1)
```

### 10002 · 国内快速安装

```bash
(set -o pipefail; src=https://raw.githubusercontent.com/bin456789/reinstall/f34723233e315b88db0e8e79bd830740743f8bc0/reinstall.sh; img=https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10002_Build202611301429.img.gz; paths=(https://gh-proxy.com/ https://gh-proxy.org/ ''); fetch(){ curl -qfsSL --proto '=https' --connect-timeout 5 "$@"; }; probe(){ t=$(mktemp) || return 1; trap 'rm -f -- "$t"' EXIT; fetch --http1.1 -A Wget/1.21.4 -m 25 -r 0-1048575 --max-filesize 1048576 -D - -o "$t" "$1" | grep -i '^content-range: *bytes 0-1048575/110226509[[:space:]]*$' >/dev/null && sha256sum "$t" | grep -q '^92bb8fe1dee4d9e3b470a3ba7e0ef31d5d24a4bcd4dc93ff11d5a0b760c08433 ' || return 1; rm -f -- "$t"; trap - EXIT; echo "$1"; }; f=$(mktemp) || exit 1; trap 'rm -f -- "$f"' EXIT; echo 'ID10002 正在并行测速，仅核对镜像前 1 MiB，整盘安装会清空目标盘。'; for p in "${paths[@]}"; do fetch -m 12 --max-filesize 262144 -o "$f" "$p$src" && sha256sum "$f" | grep -q '^b7d63b59f95ea8ec1f62ee83bf25e91630bae4ad1294de44bcb9ae3c7d5e0033 ' || continue; read -r -u 3 url || { echo '没有通过分段校验的线路。' >&2; exit 1; }; echo "已选 $url"; bash "$f" dd --force-cn --img "$url" 3<&-; exit $?; done 3< <(for p in "${paths[@]}"; do probe "$p$img" & done; wait); echo '原版安装脚本下载或校验失败。' >&2; exit 1)
```

<details>
<summary>国内完整预检安装 · 10001 / 10002（重启前额外下载约 105 MiB）</summary>

依次尝试两条加速线路和 GitHub 直连，完整下载并校验镜像 SHA-256 后才启动原版安装器。整盘安装会清空目标盘。

### 10001 · 国内完整预检

```bash
(set -o pipefail; for p in https://gh-proxy.com/ https://gh-proxy.org/ ''; do img="${p}https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10001_Build202611301429.img.gz"; curl -qfL --connect-timeout 10 --max-time 60 "${p}https://raw.githubusercontent.com/bin456789/reinstall/f34723233e315b88db0e8e79bd830740743f8bc0/reinstall.sh" -o reinstall.sh && echo 'b7d63b59f95ea8ec1f62ee83bf25e91630bae4ad1294de44bcb9ae3c7d5e0033  reinstall.sh' | sha256sum -c - || continue; curl -qfL --connect-timeout 10 --max-time 1200 -A Wget/1.21.4 "$img" | sha256sum | grep -q '^027e802ccfa1ccf1a39c95f113e8fd8954244e880a2e59202ea8e182bae1925c ' || continue; bash reinstall.sh dd --force-cn --img "$img"; exit $?; done; echo '下载或校验失败，安装已停止。' >&2; exit 1)
```

### 10002 · 国内完整预检

```bash
(set -o pipefail; for p in https://gh-proxy.com/ https://gh-proxy.org/ ''; do img="${p}https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10002_Build202611301429.img.gz"; curl -qfL --connect-timeout 10 --max-time 60 "${p}https://raw.githubusercontent.com/bin456789/reinstall/f34723233e315b88db0e8e79bd830740743f8bc0/reinstall.sh" -o reinstall.sh && echo 'b7d63b59f95ea8ec1f62ee83bf25e91630bae4ad1294de44bcb9ae3c7d5e0033  reinstall.sh' | sha256sum -c - || continue; curl -qfL --connect-timeout 10 --max-time 1200 -A Wget/1.21.4 "$img" | sha256sum | grep -q '^5a33fa06c2adeaaac895c959e4eabe296cf5d9cbe6670d4106ad03fe0b469c9a ' || continue; bash reinstall.sh dd --force-cn --img "$img"; exit $?; done; echo '下载或校验失败，安装已停止。' >&2; exit 1)
```

</details>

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
