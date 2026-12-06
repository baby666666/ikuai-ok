# iKuai 4.0.318 · 插件与本地授权

更新日期：**2026-12-05** · 基础构建：**Build202611301429**

10001、10002 均包含本地授权、控制面板和插件市场，云端远程控制默认关闭。[查看 Release](https://github.com/baby666666/ikuai-ok/releases/tag/v4.0.318-plugins-localauth)。

## 一键安装

在要重装的 **x86_64 Linux 服务器上，以 root 身份**执行对应命令。目标系统需要 **至少 4GB 内存**。**安装会清空系统盘，包括现有分区和数据。** 上游脚本识别并选择系统盘，请先备份。准备完成后，按提示手动执行 `reboot`，重启后开始安装。

### 10001 · 国内

```bash
curl -fL https://cnb.cool/bin456789/reinstall/-/git/raw/main/reinstall.sh -o reinstall.sh && bash reinstall.sh dd --img 'https://ghfast.top/https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-plugins-localauth/iKuai8_x64_4.0.318_ID10001_Plugins_LocalAuth_Build202611301429_EFI_eth0-WAN-Web.img.gz'
```

### 10001 · 国外

```bash
curl -fL https://raw.githubusercontent.com/bin456789/reinstall/main/reinstall.sh -o reinstall.sh && bash reinstall.sh dd --img 'https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-plugins-localauth/iKuai8_x64_4.0.318_ID10001_Plugins_LocalAuth_Build202611301429_EFI_eth0-WAN-Web.img.gz'
```

### 10002 · 国内

```bash
curl -fL https://cnb.cool/bin456789/reinstall/-/git/raw/main/reinstall.sh -o reinstall.sh && bash reinstall.sh dd --img 'https://ghfast.top/https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-plugins-localauth/iKuai8_x64_4.0.318_ID10002_Plugins_LocalAuth_Build202611301429_EFI_eth0-WAN-Web.img.gz'
```

### 10002 · 国外

```bash
curl -fL https://raw.githubusercontent.com/bin456789/reinstall/main/reinstall.sh -o reinstall.sh && bash reinstall.sh dd --img 'https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-plugins-localauth/iKuai8_x64_4.0.318_ID10002_Plugins_LocalAuth_Build202611301429_EFI_eth0-WAN-Web.img.gz'
```

国内命令通过 **ghfast.top 第三方中转**下载 GitHub 镜像；国外命令直接下载 GitHub 镜像。连接可用性取决于实际网络。

## 首次登录

- 新装默认 eth0 → wan1，DHCP 获取地址，WAN Web 开启；管理地址 `https://服务器IP/`。
- 默认账号和密码为 `admin/admin`；首次登录按页面要求设置新密码。
- 首次网络向导可选“稍后配置”使用预设 DHCP WAN；使用提示点“我知道了”继续。云管理绑定提示可关闭，本地授权无需绑定。
- 静态 IP、特殊 VPS 网络或多网卡顺序需通过控制台按实际环境配置。

## 升级与其他下载

| 固件 ID | 原生升级 BIN | 独立 IMG.GZ | 离线包（高级选项） |
| --- | --- | --- | --- |
| 10001 | [下载 BIN](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-plugins-localauth/iKuai8_x64_4.0.318_ID10001_Plugins_LocalAuth_Build202611301429.bin) | [下载 IMG.GZ](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-plugins-localauth/iKuai8_x64_4.0.318_ID10001_Plugins_LocalAuth_Build202611301429_EFI_eth0-WAN-Web.img.gz) | [下载 TAR.GZ](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-plugins-localauth/iKuai_4.0.318_ID10001_OneClick_Install.tar.gz) |
| 10002 | [下载 BIN](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-plugins-localauth/iKuai8_x64_4.0.318_ID10002_Plugins_LocalAuth_Build202611301429.bin) | [下载 IMG.GZ](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-plugins-localauth/iKuai8_x64_4.0.318_ID10002_Plugins_LocalAuth_Build202611301429_EFI_eth0-WAN-Web.img.gz) | [下载 TAR.GZ](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-plugins-localauth/iKuai_4.0.318_ID10002_OneClick_Install.tar.gz) |

[SHA256SUMS](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-plugins-localauth/SHA256SUMS) · [安装说明](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-plugins-localauth/INSTALL.txt) · [构建与验证报告](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-plugins-localauth/BUILD_REPORT.json)

已有爱快系统升级：先备份配置，在原生升级页面上传与当前 `firmwareid` 相同的 BIN。10001、10002 不可通过改文件名混用。4.0.318 官方提示不支持直接回退旧版；如需保留回退能力，升级前先在「系统设置 → 版本快照」创建快照。

TAR.GZ 是 Live/救援环境离线安装的高级选项，具体操作见包内说明；独立 IMG.GZ 与 TAR 内镜像相同。下载文件可按 SHA256SUMS 核对，Linux 使用 `sha256sum -c SHA256SUMS`。

## 验证结果与限制

10001：4GB 隔离虚拟机中，4.0.317→4.0.318 原生升级、LAN/WAN/DHCP及插件源配置保留、UEFI新装启动、本地授权、插件API、真实登录、插件页面、样式、控制面板和插件市场均通过；刷新首次通过。

10002：4GB 隔离虚拟机中，4.0.317→4.0.318 原生升级、LAN/WAN/DHCP及插件源配置保留、UEFI新装启动、本地授权、插件API、真实登录、插件页面、样式、控制面板和插件市场均通过；刷新首次通过。

已修复318首次恢复默认设置删除旧初始化脚本导致新装WAN未配置的问题；使用独立初始化脚本名并保留官方清理行为。另为官方首次引导定时器补上节点存在性和当前页面检查，避免重复删除节点的removeChild异常及过期回调造成页面回跳，同时保留原页面正常的引导状态清理。修复前的记录已保留，最终镜像另行验证且浏览器JavaScript错误为0。两种原生升级验证均对应最终BIN哈希，测试后的源镜像未被改动。

以上为本次4.0.318验证结果，不继承4.0.317的浏览器结论。官方提示4.0.318不能直接回退，升级前如需回退能力请先创建版本快照。

四条在线命令调用上游脚本；TAR 内脚本的哈希保护、拒绝路径和 dry-run 检查不代表上游直接命令已验收。公开直接命令的在线端到端重装、实体硬件写盘、外部插件源下载和长期路由稳定性尚未测试。
