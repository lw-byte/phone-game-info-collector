# 📱 手机游戏体验信息搜索 Skill

根据指定手机品牌，自动搜索并整理其游戏体验优化新特性信息。

## 📁 文件结构

```
phone-game-info-collector/
├── phone-game-search.md          # Skill 功能说明文档
├── phone-game-search-skill.json  # Skill 元数据定义
├── phone-game-search.sh          # 自动化搜索脚本
├── IQOO15Ultra_GameOptimization.json  # iQOO 15 Ultra 示例数据
└── README.md                     # 本文档
```

## 🚀 快速开始

### 使用 Skill

```
用户：搜索 iQOO 15 Ultra 的游戏优化信息
助手：调用 phone-game-search(brand="iQOO", model="15 Ultra")
```

### 使用命令行脚本

```bash
# 搜索指定品牌型号
./phone-game-search.sh --brand iQOO --model "15 Ultra"

# 搜索品牌最新机型
./phone-game-search.sh --brand 红魔

# 指定输出目录
./phone-game-search.sh --brand 小米 --model "15" --output-dir ./output
```

## 📊 采集维度

| 维度 | 说明 |
|------|------|
| **上市时间** | 产品发布时间线 |
| **硬件配置** | 处理器、内存、屏幕、电池 |
| **游戏性能** | 跑分、游戏帧率表现 |
| **续航散热** | 电池容量、散热系统、温度控制 |
| **网络触控** | 触控采样率、网络优化、信号增强 |
| **视听触震动** | 扬声器、马达、振动反馈 |
| **游戏魔盒** | 游戏工具、辅助功能 |
| **游戏合作** | 适配游戏列表、光效联动 |
| **游戏直播** | 直播功能、投屏质量 |

## 🔍 搜索平台

- ✅ Google - 综合搜索
- ✅ B站 (bilibili) - 视频评测
- ✅ 微博 (weibo) - 官方动态
- ⚠️ 小红书 - 用户体验（需登录）
- ✅ 品牌官网 - 官方参数

## 📋 输出示例

```json
{
  "brand": "iQOO",
  "model": "15 Ultra",
  "releaseDate": "2026-02-04",
  "hardware": {
    "processor": {
      "name": "第五代骁龙8至尊版",
      "process": "3nm"
    },
    ...
  },
  "gameOptimization": {
    "gamingChip": {
      "name": "自研电竞芯片Q3",
      "features": ["全场景光追", "超分", "超帧"]
    },
    ...
  },
  ...
}
```

## 📝 示例数据

### iQOO 15 Ultra
- 文件：`IQOO15Ultra_GameOptimization.json`
- 包含：所有采集维度的详细数据
- 来源：vivo官网、IT之家、什么值得买、爱搞机

### 红魔11S Pro / 11S Pro+
- 文件：`Redmagic11sPro_GameOptimization.json`
- 包含：所有采集维度的详细数据
- 来源：安兔兔、搜狐科技、中关村在线、知乎、B站评测等
- 特点：全球首发骁龙8至尊版 Gen5 领先版，风水双冷散热系统，PC模拟器Steam互通