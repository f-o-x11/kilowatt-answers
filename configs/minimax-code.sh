#!/usr/bin/env bash
# Add Kilowatt as a BYOK OpenAI-compatible provider in MiniMax Code (mcode)
# Export KILOWATT_API_KEY first; keeps MiniMax credentials separate.
mcode provider add   --name kilowatt   --base-url https://api.kilowatt.sh/v1   --api-format openai-completions   --model auto   --api-key-env KILOWATT_API_KEY
