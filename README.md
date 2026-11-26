# 兆能 ZN-M2 OpenWrt 固件

无 WiFi / 无 USB / 弱电箱专用 · 内核 4.4.60 · 推荐内存 512M+

感谢 [sdf8057](https://github.com/sdf8057/ipq6000) 大佬的 IPQ6000 源码贡献。

已反向移植：
- `kmod-ipt-socket` / `iptables-mod-socket` — Passwall 4.66-8+ 依赖
- `kmod-netlink-diag` — Passwall 4.70+ SingBox 依赖

已合并到 [sdf8057/ipq6000](https://github.com/openwrt-fork/sdf8057-ipq6000)。

---

## 固件

每次构建产出 **一个固件**，直接发布到 GitHub Release。产物即 OpenWrt 原生文件名，不做变体后缀：

| 文件 | 场景 |
|------|------|
| `openwrt-ipq60xx-generic-zn_m2-squashfs-nand-factory.ubi` | uboot 刷机（约 63-65 MB） |
| `openwrt-ipq60xx-generic-zn_m2-squashfs-nand-sysupgrade.bin` | 系统升级（约 61-63 MB） |
| `openwrt-ipq60xx-generic-device-zn-m2.manifest` | 软件包清单（核对精确版本） |
| `openwrt-ipq60xx-generic-zn_m2-fit-uImage.itb` | 单独的内核镜像，普通刷机用不到 |

另外还会带 `profiles.json`、`sha256sums`。

---

## 自动构建 & 更新

- **手动触发**：Actions 页面运行 `zn-m2 build`
- **自动触发**：每天 03:23（CST）检测上游 [Passwall](https://github.com/Openwrt-Passwall/openwrt-passwall) 是否有新 Release、以及 [passwall-packages](https://github.com/Openwrt-Passwall/openwrt-passwall-packages) 是否有新提交，有变化才构建
- **Release Tag** 与上游 Passwall 版本号一致（如 `26.7.16-1`）

---

## 集成软件

| 分类 | 软件 |
|------|------|
| 科学上网 | Passwall（Haproxy / Hysteria / SingBox / Xray / Xray-Plugin）、ChinaDNS-NG、pdnsd |
| VPN | WireGuard（kmod + wg 命令 + LuCI 协议可建接口）、OpenVPN（命令行，无 Web 界面） |
| DDNS | ddns-scripts（阿里云 / DNSPod） |
| 管理 | LuCI（Argon / Design 主题）、bash、curl、htop、unzip |
| 网络 | UPnP、ARP 绑定、bonding 链路聚合、etherwake 网络唤醒（命令） |
| 测试 | coremark、stress-ng、tcping |

未集成：ttyd（网页终端）、Lucky / NPS（内网穿透）、网页文件传输、WOL 图形界面。

---

## 刷机 & 升级

- 控制台：`192.168.1.1`
- 默认密码：空（OpenWrt 默认）。首次登录 LuCI 会提示设置密码，设置前切勿暴露在公网

---

## 手动构建

1. Fork 本仓库
2. Actions 页面选择 `zn-m2 build` → `Run workflow`
3. 等待约 2-3 小时，构建产物自动发布到 Release
