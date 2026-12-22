# iKuai 4.0.318 · 10001 / 10002

## 一键安装

**仅用于新装，会清空目标盘。** 已有系统请使用下方同 ID 的升级包，先备份配置和容器数据。

x86_64 Linux · UEFI · 至少 4 GB 内存 · 512 字节逻辑扇区。以 root 运行，核对目标盘后按提示重启。默认开启 WAN 管理，请先在隔离网络改密、限制管理来源。首次启动请等容器插件和助手加载完毕，再刷新管理页。

两种命令均从 GitHub Releases 下载镜像。设备无法访问 GitHub 时，请在其他电脑下载对应 ID 的离线 TAR.GZ。

### 10001 · 国内脚本（CNB）

```bash
curl -fL https://cnb.cool/bin456789/reinstall/-/git/raw/main/reinstall.sh -o reinstall.sh && bash reinstall.sh dd --img 'https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10001_Build202611301429.img.gz'
```

### 10001 · GitHub 脚本

```bash
curl -fL https://raw.githubusercontent.com/bin456789/reinstall/main/reinstall.sh -o reinstall.sh && bash reinstall.sh dd --img 'https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10001_Build202611301429.img.gz'
```

### 10002 · 国内脚本（CNB）

```bash
curl -fL https://cnb.cool/bin456789/reinstall/-/git/raw/main/reinstall.sh -o reinstall.sh && bash reinstall.sh dd --img 'https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10002_Build202611301429.img.gz'
```

### 10002 · GitHub 脚本

```bash
curl -fL https://raw.githubusercontent.com/bin456789/reinstall/main/reinstall.sh -o reinstall.sh && bash reinstall.sh dd --img 'https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10002_Build202611301429.img.gz'
```

## 升级包和安装包

| 固件 ID | 组合升级 | 一键安装镜像 | 离线整盘安装 |
| --- | --- | --- | --- |
| 10001 | [升级 ZIP](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10001_Build202611301429.zip) | [新装 IMG.GZ](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10001_Build202611301429.img.gz) | [离线 TAR.GZ](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10001_Build202611301429.tar.gz) |
| 10002 | [升级 ZIP](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10002_Build202611301429.zip) | [新装 IMG.GZ](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10002_Build202611301429.img.gz) | [离线 TAR.GZ](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai8_x64_4.0.318_ID10002_Build202611301429.tar.gz) |

已有 4.0.318 菜单修订版与 Docker 容器 1.1.26 时，只需在「插件管理 → 插件市场 → 手动安装插件」更新 [Docker 安装助手 1.0.3](https://baby666666.github.io/plugins_v4/ipk/plugin-dockerentry-x86_64-v1.0.3-Build202612221625.ipk)，完成后刷新整个管理页。

升级 ZIP 请先解压。包内同 ID 的 BIN 与上一版菜单修订版相同，Docker 更新由两个 IPK 提供。固件升级页只接受兼容的 BIN。打开「扩展服务 → Docker」，缺少容器插件时可在助手里选择本地大包。

## AI 复现包

[下载 4.0.318 · 10001 / 10002 AI 复现包（ZIP）](https://github.com/baby666666/ikuai-ok/releases/download/v4.0.318-docker-direct/iKuai_4.0.318_AI_Reproduce_10001_10002.zip)
