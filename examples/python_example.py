"""
BlueEagle AI Gateway - Python Example
蓝鹰AI网关 Python 调用示例

Requirements: pip install openai
"""

from openai import OpenAI

# Initialize client with BlueEagle Gateway
client = OpenAI(
    api_key="YOUR_API_KEY",  # Replace with your BlueEagle API Key
    base_url="https://ahg.codes/v1"
)


def chat_completion_example():
    """Basic chat completion example"""
    response = client.chat.completions.create(
        model="gpt-4o",
        messages=[
            {"role": "system", "content": "You are a helpful assistant."},
            {"role": "user", "content": "Hello, BlueEagle!"}
        ],
        max_tokens=1024,
        temperature=0.7
    )
    print("Response:", response.choices[0].message.content)
    print("Tokens used:", response.usage)
    return response


def streaming_example():
    """Streaming chat completion example"""
    stream = client.chat.completions.create(
        model="gpt-4o",
        messages=[
            {"role": "user", "content": "Explain quantum computing in simple terms."}
        ],
        stream=True
    )
    print("Streaming response:")
    for chunk in stream:
        if chunk.choices[0].delta.content:
            print(chunk.choices[0].delta.content, end="", flush=True)
    print()


def claude_example():
    """Anthropic Claude example via BlueEagle Gateway"""
    response = client.chat.completions.create(
        model="claude-3-5-sonnet-20241022",
        messages=[
            {"role": "user", "content": "What are the key principles of software engineering?"}
        ],
        max_tokens=2048
    )
    print("Claude Response:", response.choices[0].message.content)


def gemini_example():
    """Google Gemini example via BlueEagle Gateway"""
    response = client.chat.completions.create(
        model="gemini-2.5-pro",
        messages=[
            {"role": "user", "content": "Explain the theory of relativity."}
        ],
        max_tokens=2048
    )
    print("Gemini Response:", response.choices[0].message.content)


def list_models_example():
    """List available models"""
    models = client.models.list()
    print("Available models:")
    for model in models.data:
        print(f"  - {model.id}")


if __name__ == "__main__":
    print("=" * 60)
    print("BlueEagle AI Gateway - Python Examples")
    print("=" * 60)

    # Uncomment to run examples:
    # chat_completion_example()
    # streaming_example()
    # claude_example()
    # gemini_example()
    # list_models_example()

    print("\nGet your API key at: https://ahg.codes")
    print("Replace YOUR_API_KEY above with your actual key.")
