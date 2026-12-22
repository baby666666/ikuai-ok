# iKuai 4.0.318 · 10001 / 10002

## 一键安装

**仅用于新装，会清空目标盘。** 保留现有系统和数据时请勿运行以下命令。操作前请备份配置和容器数据。

x86_64 Linux · UEFI · 至少 4 GB 内存 · 512 字节逻辑扇区。以 root 运行，核对目标盘后按提示重启。默认开启 WAN 管理，请先在隔离网络改密、限制管理来源。首次启动请等容器插件和助手加载完毕，再刷新管理页。

## 国内安装

复制对应 ID 的整个代码块，在 Linux 的 Bash 中运行。[安装脚本](https://github.com/bin456789/reinstall)取自 CNB，镜像依次尝试两条加速地址和 GitHub 直连。请准备 120 MiB 临时空间和 sha256sum。只有下载完整且 SHA-256 匹配的线路才会交给安装程序。

预检和[重启后写盘](https://github.com/bin456789/reinstall/blob/main/trans.sh#L2874-L2879)会各下载一次镜像。重启后安装程序沿用选中的地址，不会再次选线或核对 SHA-256。加速地址由第三方提供，请仅在信任该来源时使用。如果无法保证重启后的网络可用，请选下方离线安装包。

### 10001 · 国内自动选线

```bash
(
  set -eu
  url='https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10001_Build202611301429.img.gz'
  sha='027e802ccfa1ccf1a39c95f113e8fd8954244e880a2e59202ea8e182bae1925c'
  dir=$(mktemp -d)
  trap 'rm -f -- "$dir/precheck.gz" "$dir/reinstall.sh"; rmdir -- "$dir"' EXIT
  curl -fSL --proto '=https' --proto-redir '=https' --retry 2 --connect-timeout 12 --max-time 90 https://cnb.cool/bin456789/reinstall/-/git/raw/main/reinstall.sh -o "$dir/reinstall.sh"
  bash -n "$dir/reinstall.sh"
  image=''
  for prefix in 'https://gh-proxy.com/' 'https://gh-proxy.org/' ''; do
    echo "正在检查 $prefix$url"
    if curl -fSL --proto '=https' --proto-redir '=https' --connect-timeout 12 --speed-time 30 --speed-limit 1024 --max-time 1200 --max-filesize 110226576 -o "$dir/precheck.gz" "$prefix$url" &&
       printf '%s  %s\n' "$sha" "$dir/precheck.gz" | sha256sum -c -; then
      image="$prefix$url"
      break
    fi
    echo '下载失败或文件校验不符，尝试下一条线路。' >&2
  done
  [ -n "$image" ] || { echo '没有通过验证的线路，已停止。' >&2; exit 1; }
  rm -f -- "$dir/precheck.gz"
  bash "$dir/reinstall.sh" dd --img "$image"
)
```

### 10002 · 国内自动选线

```bash
(
  set -eu
  url='https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10002_Build202611301429.img.gz'
  sha='5a33fa06c2adeaaac895c959e4eabe296cf5d9cbe6670d4106ad03fe0b469c9a'
  dir=$(mktemp -d)
  trap 'rm -f -- "$dir/precheck.gz" "$dir/reinstall.sh"; rmdir -- "$dir"' EXIT
  curl -fSL --proto '=https' --proto-redir '=https' --retry 2 --connect-timeout 12 --max-time 90 https://cnb.cool/bin456789/reinstall/-/git/raw/main/reinstall.sh -o "$dir/reinstall.sh"
  bash -n "$dir/reinstall.sh"
  image=''
  for prefix in 'https://gh-proxy.com/' 'https://gh-proxy.org/' ''; do
    echo "正在检查 $prefix$url"
    if curl -fSL --proto '=https' --proto-redir '=https' --connect-timeout 12 --speed-time 30 --speed-limit 1024 --max-time 1200 --max-filesize 110226509 -o "$dir/precheck.gz" "$prefix$url" &&
       printf '%s  %s\n' "$sha" "$dir/precheck.gz" | sha256sum -c -; then
      image="$prefix$url"
      break
    fi
    echo '下载失败或文件校验不符，尝试下一条线路。' >&2
  done
  [ -n "$image" ] || { echo '没有通过验证的线路，已停止。' >&2; exit 1; }
  rm -f -- "$dir/precheck.gz"
  bash "$dir/reinstall.sh" dd --img "$image"
)
```

## GitHub 直连安装

### 10001

```bash
curl -fL https://raw.githubusercontent.com/bin456789/reinstall/main/reinstall.sh -o reinstall.sh && bash reinstall.sh dd --img 'https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10001_Build202611301429.img.gz'
```

### 10002

```bash
curl -fL https://raw.githubusercontent.com/bin456789/reinstall/main/reinstall.sh -o reinstall.sh && bash reinstall.sh dd --img 'https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10002_Build202611301429.img.gz'
```

## 安装包

| 固件 ID | 一键安装镜像 | 离线整盘安装 |
| --- | --- | --- |
| 10001 | [新装 IMG.GZ](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10001_Build202611301429.img.gz) | [离线 TAR.GZ](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10001_Build202611301429.tar.gz) |
| 10002 | [新装 IMG.GZ](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10002_Build202611301429.img.gz) | [离线 TAR.GZ](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10002_Build202611301429.tar.gz) |

## 已安装的设备

目前没有包含本次 Docker 更新的独立升级 BIN。上版组合包中的 BIN 仅为原系统基线，单刷不会更新 Docker。不要将整盘镜像上传到升级页。已安装设备的 [Docker 安装助手 1.0.3](https://baby666666.github.io/plugins_v4/ipk/plugin-dockerentry-x86_64-v1.0.3-Build202612221625.ipk) 仍由 [plugins_v4](https://github.com/baby666666/plugins_v4) 提供。

## AI 复现包

[下载 4.0.318 · 10001 / 10002 AI 复现包（ZIP）](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai_4.0.318_AI_Reproduce_10001_10002.zip)
