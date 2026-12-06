# 已核实的迁移差异（2026-12-06）

证据：[发布包完整性检查](https://github.com/baby666666/ikuai-ok/actions/runs/47635919062)、[参考源码契约检查](https://github.com/baby666666/ikuai-ok/actions/runs/47636128724)、[目标构建报告](https://github.com/baby666666/ikuai-ok/blob/main/BUILD_REPORT.json)。

- 参考 Release 标签 v1.0，压缩包 SHA256 为 e5143e12fbc8eaccaeab89fae07b36c3b68714ccb19d74975b49d078e4ff40c5；包内 README/BUILD 记录 NativeRouting 1.0.3，包含 WG1360/TUN4064 和 DNS 超时响应修复。不要仅按发布标签判断实际代码版本；最终以固定输入和清单核验。
- 目标 4.0.318、Build202611301429、内核 5.10.194、10001/10002；目标发布包下载及四个 BIN/IMG.GZ 的 SHA256 检查通过。

| 模块 | 实际对比 | 处理 |
|---|---|---|
| init_plugins.sh | 两边 SHA256 相同 | 保留目标版本 |
| plugin_pgstore.sh | 两边 SHA256 相同 | 保留目标版本 |
| plugin_ctpanel.sh | 目标 7627 字节，参考 9534 字节 | 逐函数、API 和页面行为比较；仅合并功能差异，保留目标安全与权限逻辑 |
| plugins.sh | 目标 530 字节，参考 444 字节 | 比较入口和调用方式，不直接覆盖 |
| 原生网页 | 参考为旧版 Vue/webpack 活动资源；目标报告记录 index-DlW6M3iE.js、workspace-tHE-Mqug.js | 适配原生新版组件和实际 API，不复制旧入口/manifest/menu.json |
| 分流 | stream_domain、stream_ipport、stream_layer7、stream_updown、native_* 脚本和测试 | 核对目标 API、标记、配置字段和防火墙兼容性后迁移 |
| WG | wireguard.sh、wg_native_role、wg_native_direction、wg_client_endpoint 等实现 | 三种用途及方向保护按参考行为迁移；保留用户已保存的 MTU |
| DNS | 上游超时返回 SERVFAIL，保持正常 DNS 语义 | 验证正常 A/AAAA/PTR、NXDOMAIN/NODATA、超时和恢复 |
| 旧构建工具 | 固定 3.7.27 输入、3.7.27 EFI 模板 | 不能当作 4.0.318 打包器；需目标版本对应的合法构建输入和工具 |

参考分流顺序：显式域名 → 适用的未匹配流量规则 → 端口 → 协议 → 系统默认路由。同类按 ID 降序；编辑/启停不改变排序；过滤不改变执行顺序；源地址与接入接口仅为匹配条件；线路绑定断线阻断，不回落。WG 默认 1360，sing-box router-wg 不超过 1360 且尊重已保存接口 MTU，phone-tun 4064；现有已显式保存的 MTU 不在升级时覆盖。

## 移动端适配代码
`dev/mobile-adapter/ik-mobile.css` 是实际可复用样式模块，而非完成的固件补丁。仅在已授权、当前激活的原生组件上绑定 data 属性；不另建路由或改变后端权限，不显示原生隐藏的菜单项。必须在识别真实 4.0.318 DOM 与组件后接入，解决原生 JS 可能存在的溢出折叠逻辑。暂时没有真实页面结构，禁止全局猜测选择器并发布。

`fixture.html` 与 `test_adapter.py` 提供独立回归。2026-12-06 本地 Chromium 实测 320/375/390/430/767/768/1280 CSS px 全部通过：手机菜单两列，10 个模拟功能显示，字体16px、触摸高度至少44px、无页面横向溢出、隐藏入口不显示、长标签可读、按钮切换和弹窗正常；桌面仍为原有布局。此结果不证明真实固件或 iOS Safari 已通过。

当前未生成任何候选固件。原生页面探测工作流提交被工具拦截。下一步需取得 4.0.318 的实际合法前端开发材料和打包流程，完成组件绑定、后端移植及真实 VM 测试，不用旧报告替代新测试。
