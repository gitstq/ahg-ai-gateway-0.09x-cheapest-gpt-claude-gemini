/**
 * BlueEagle AI Gateway - Node.js Example
 * 蓝鹰AI网关 Node.js 调用示例
 *
 * Requirements: npm install openai
 */

import OpenAI from "openai";

// Initialize client with BlueEagle Gateway
const client = new OpenAI({
  apiKey: "YOUR_API_KEY", // Replace with your BlueEagle API Key
  baseURL: "https://ahg.codes/v1",
});

// Example 1: Basic Chat Completion
async function chatCompletion() {
  const response = await client.chat.completions.create({
    model: "gpt-4o",
    messages: [
      { role: "system", content: "You are a helpful assistant." },
      { role: "user", content: "Hello, BlueEagle!" },
    ],
    max_tokens: 1024,
    temperature: 0.7,
  });

  console.log("Response:", response.choices[0].message.content);
  console.log("Tokens used:", response.usage);
}

// Example 2: Streaming Chat Completion
async function streamingChat() {
  const stream = await client.chat.completions.create({
    model: "gpt-4o",
    messages: [
      { role: "user", content: "Explain quantum computing in simple terms." },
    ],
    stream: true,
  });

  console.log("Streaming response:");
  for await (const chunk of stream) {
    const content = chunk.choices[0]?.delta?.content;
    if (content) {
      process.stdout.write(content);
    }
  }
  console.log();
}

// Example 3: Claude via BlueEagle
async function claudeExample() {
  const response = await client.chat.completions.create({
    model: "claude-3-5-sonnet-20241022",
    messages: [
      {
        role: "user",
        content: "What are the key principles of software engineering?",
      },
    ],
    max_tokens: 2048,
  });

  console.log("Claude Response:", response.choices[0].message.content);
}

// Example 4: Gemini via BlueEagle
async function geminiExample() {
  const response = await client.chat.completions.create({
    model: "gemini-2.5-pro",
    messages: [
      { role: "user", content: "Explain the theory of relativity." },
    ],
    max_tokens: 2048,
  });

  console.log("Gemini Response:", response.choices[0].message.content);
}

// Example 5: List Models
async function listModels() {
  const models = await client.models.list();
  console.log("Available models:");
  for (const model of models.data) {
    console.log(`  - ${model.id}`);
  }
}

// Main
console.log("=".repeat(60));
console.log("BlueEagle AI Gateway - Node.js Examples");
console.log("=".repeat(60));

// Uncomment to run examples:
// await chatCompletion();
// await streamingChat();
// await claudeExample();
// await geminiExample();
// await listModels();

console.log("\nGet your API key at: https://ahg.codes");
console.log("Replace YOUR_API_KEY above with your actual key.");
