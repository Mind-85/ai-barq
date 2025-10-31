import asyncio

async def call_with_retry(prompt: str, retries: int = 3):
    for attempt in range(retries):
        try:
            return await fake_llm_call(prompt)
        except Exception:
            await asyncio.sleep(0.5)
    return "Fallback response"

async def fake_llm_call(prompt: str):
    await asyncio.sleep(0.2)
    return f"Response to: {prompt}"
