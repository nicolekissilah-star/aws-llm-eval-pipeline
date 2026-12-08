# AWS LLM Evaluation & Analytics Pipeline

An automated cloud pipeline for evaluating multi-turn LLM interaction logs on **groundedness**, **sycophancy**, and **preference consistency** using Amazon S3, Amazon Bedrock, and Amazon Athena.

## Architecture
1. **Ingest:** Raw multi-turn conversation logs (`JSONL`) are stored in Amazon S3.
2. **Evaluate:** `src/evaluate.py` pulls logs from S3 (or local disk), runs structured rubric evaluations via Amazon Bedrock, and writes scored results back to S3 as JSON/Parquet.
3. **Analyze:** Amazon Athena queries scored outputs to surface regression trends, hallucination rates, and prompt-sensitivity edge cases.

## Quickstart

```bash
pip install -r requirements.txt

# Run locally in mock mode (no AWS credentials required)
python src/evaluate.py --local --input data/sample_logs.jsonl --output results.jsonl

# Run against AWS S3 + Bedrock
python src/evaluate.py --bucket your-eval-bucket --prefix raw/ --output-prefix scored/
```
