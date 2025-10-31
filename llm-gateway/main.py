import asyncio
from llm_gateway.retry import call_with_retry
from llm_gateway.metrics import record_usage

async def call_llm(prompt: str, tenant_id: str):
    response = await call_with_retry(prompt)
    tokens_used = len(prompt.split()) + len(response.split())
    record_usage(tenant_id, tokens_used)
    return response
