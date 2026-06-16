<p align="center">
  <img src="https://img.shields.io/badge/Price-0.09x%20Official%20Cost-brightgreen?style=for-the-badge" alt="0.09x Price">
  <img src="https://img.shields.io/badge/Top_Up-1%3A1%20CNY%3AUSD-blue?style=for-the-badge" alt="1:1 Top Up">
  <img src="https://img.shields.io/badge/Pool-100%25%20Native%20Official-orange?style=for-the-badge" alt="100% Native">
  <img src="https://img.shields.io/badge/API-OpenAI%20Compatible-purple?style=for-the-badge" alt="OpenAI Compatible">
  <img src="https://img.shields.io/badge/Trial-Free%20Test%20Credits-success?style=for-the-badge" alt="Free Trial">
</p>

<h1 align="center">🦅 蓝鹰AI网关 | BlueEagle AI Gateway</h1>

<p align="center">
  <strong>One Gateway, All Models — 0.09x Cost, 100% Native</strong><br>
  一个网关，全部模型 — 0.09倍成本，100%原生
</p>

<p align="center">
  <a href="https://ahg.codes">🌐 Official Website</a> •
  <a href="https://ahg.codes">📝 Register Now</a> •
  <a href="#-quick-start">🚀 Quick Start</a>
</p>

---

## 📖 项目简介 | About

**蓝鹰AI网关（BlueEagle AI Gateway）** 是一个全球顶尖大模型统一API网关，提供一站式接入所有主流AI模型的能力。

通过蓝鹰，你可以用 **仅官方9%的价格** 使用GPT-4o、Claude 3.5 Sonnet、Gemini 1.5 Pro等顶级模型，且所有请求均由 **100%原生官方号池** 处理，零掺假、零共享、零二次中转。

> **BlueEagle AI Gateway** is a unified API gateway for the world's leading AI models. Access GPT-4o, Claude 3.5 Sonnet, Gemini 1.5 Pro and more at just **9% of official pricing**, with a **100% native official account pool** — no mixing, no sharing, no double-proxying.

---

## ✨ 核心优势 | Key Advantages

| 优势 | 详情 |
|------|------|
| 💰 **0.09x 超低倍率** | 仅为官方定价的9%，极致性价比 |
| 💵 **1:1 充值比例** | 充1元人民币 = 1美元官方额度，无汇率溢价 |
| 🏦 **100%原生官方号池** | 无掺假、无共享、无二次中转，品质保证 |
| 🎁 **免费测试额度** | 注册即送测试额度，零门槛体验 |
| ⚖️ **智能负载均衡** | 多账号智能调度，毫秒级自动故障切换 |
| 🔌 **OpenAI兼容接口** | 完全兼容OpenAI API规范，零代码迁移 |
| ♾️ **额度永久有效** | 按量计费，用多少付多少，额度永不清零 |

---

## 📋 支持模型 | Supported Models

| 模型系列 | 支持模型 | 状态 |
|----------|----------|------|
| **OpenAI GPT** | GPT-4o, GPT-4o-mini, GPT-4-Turbo, GPT-4, GPT-3.5-Turbo, o1, o1-mini, o3-mini | ✅ 已支持 |
| **Anthropic Claude** | Claude 4 Opus, Claude 4 Sonnet, Claude 3.5 Sonnet, Claude 3.5 Haiku, Claude 3 Opus | ✅ 已支持 |
| **Google Gemini** | Gemini 2.5 Pro, Gemini 2.5 Flash, Gemini 1.5 Pro, Gemini 1.5 Flash | ✅ 已支持 |
| **Antigravity** | Antigravity 全系列 | ✅ 已支持 |
| **DeepSeek** | DeepSeek V3, DeepSeek R1 | 🔜 即将支持 |
| **通义千问** | Qwen-Max, Qwen-Plus | 🔜 即将支持 |
| **Meta Llama** | Llama 3, Llama 3.1 | 🔜 即将支持 |

> 📌 持续更新中，更多模型敬请期待！模型列表以官网为准。

---

## 🚀 快速开始 | Quick Start

### 1. 注册获取API Key

前往 [https://ahg.codes](https://ahg.codes) 注册账号，即可获得专属API Key和免费测试额度。

### 2. 调用API

将 `base_url` 设置为 `https://ahg.codes/v1`，其余参数与OpenAI API完全一致。

#### cURL 示例

```bash
curl https://ahg.codes/v1/chat/completions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_API_KEY" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {"role": "user", "content": "Hello, BlueEagle!"}
    ]
  }'
```

#### Python 示例

```python
from openai import OpenAI

client = OpenAI(
    api_key="YOUR_API_KEY",
    base_url="https://ahg.codes/v1"
)

response = client.chat.completions.create(
    model="gpt-4o",
    messages=[
        {"role": "user", "content": "Hello, BlueEagle!"}
    ]
)

print(response.choices[0].message.content)
```

#### Node.js 示例

```javascript
import OpenAI from "openai";

const client = new OpenAI({
  apiKey: "YOUR_API_KEY",
  baseURL: "https://ahg.codes/v1",
});

const response = await client.chat.completions.create({
  model: "gpt-4o",
  messages: [
    { role: "user", content: "Hello, BlueEagle!" },
  ],
});

console.log(response.choices[0].message.content);
```

> 💡 **提示**：只需将你现有代码中的 `api_key` 和 `base_url` 替换即可，无需修改任何其他逻辑。

---

## 💰 充值与计费 | Pricing & Billing

### 充值比例

| 充值金额（CNY） | 获得额度（USD） | 等效倍率 |
|-----------------|-----------------|----------|
| ¥10 | $10 | 0.09x |
| ¥100 | $100 | 0.09x |
| ¥1000 | $1000 | 0.09x |

### 计费示例

以 GPT-4o 为例（官方定价 $5/1M input tokens）：

| 使用量 | 官方费用 | 蓝鹰费用 | 节省 |
|--------|----------|----------|------|
| 1M input tokens | $5.00 | **$0.45** | 91% |
| 10M input tokens | $50.00 | **$4.50** | 91% |
| 100M input tokens | $500.00 | **$45.00** | 91% |

> 💡 额度永久有效，按量扣费，用多少付多少，不使用不扣费。

---

## ⚔️ 竞品对比 | Comparison

| 特性 | 蓝鹰AI网关 | 其他中转站 | 官方直连 |
|------|-----------|-----------|---------|
| **价格倍率** | **0.09x** | 0.3x ~ 1.0x | 1.0x |
| **充值比例** | **1:1 CNY:USD** | 1:5 ~ 1:8 | 需外币信用卡 |
| **号池质量** | **100%原生官方** | 混合/共享/二次中转 | 原生 |
| **故障切换** | **毫秒级自动** | 手动/无 | 无 |
| **免费测试** | **✅ 注册即送** | ❌ | ❌ |
| **OpenAI兼容** | **✅ 完全兼容** | 部分兼容 | ✅ |
| **额度有效期** | **永久有效** | 30天~1年 | 按月计费 |
| **支付方式** | **支付宝/微信** | 加密货币等 | 外币信用卡 |

---

## 📞 联系与支持 | Contact & Support

- 🌐 **官方网站**：[https://ahg.codes](https://ahg.codes)
- 📧 **邮箱支持**：通过官网联系
- 💬 **在线客服**：官网在线客服系统

---

## ⚠️ 免责声明 | Disclaimer

本项目仅提供AI模型API统一接入服务。用户需遵守相关法律法规及AI模型提供商的使用条款。本服务不对用户通过API生成的任何内容承担责任。请合理使用AI服务，不要用于违法用途。

> This project provides unified AI model API access services only. Users must comply with applicable laws and the terms of service of AI model providers. We are not responsible for any content generated through our API.

---

<p align="center">
  <sub>Built with ❤️ by BlueEagle Team | <a href="https://ahg.codes">ahg.codes</a></sub>
</p>
