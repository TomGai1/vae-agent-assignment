# CSYE 7380 · Assignment III — The VAE Meets the Agent

| File | What it is |
|---|---|
| [`Assignment3_VAE_Agent.ipynb`](Assignment3_VAE_Agent.ipynb) | the notebook, with all outputs saved |
| [`Assignment3_VAE_Agent.html`](Assignment3_VAE_Agent.html) | HTML export of the same notebook |
| [`reports/`](reports/) | reports the agent published to this repo (one folder per run) |

**Part 1** trains β-VAEs on MNIST (β ∈ {0, 0.5, 1, 4} at latent_dim 2, and β = 1 at latent_dim 20). It then holds out the digit 0 and uses reconstruction error as an anomaly score.

**Part 2** is a Gemini tool-calling agent with four tools: `score_batch`, `save_contact_sheet`, `rescore_sampled` and `publish_report`. It runs in a handwritten loop, audits a batch of 200 images and commits its report here.

The reports in `reports/` come from three runs:

* `q2b_main`: the main run.
* `q2c_before_v1`: the prompt-injection failure.
* `q2c_after_v2`: the run after the fix.

## Reproduce

```bash
python -m venv .venv && .venv/bin/pip install -r requirements.txt
export GEMINI_API_KEY=...        # never committed
export GITHUB_TOKEN=...          # fine-grained, Contents read/write on this repo
export GITHUB_REPO=owner/vae-agent-assignment
./run_all.sh                     # executes the notebook in place and exports HTML
```

On Colab, store the same three names as Colab secrets instead. The notebook reads environment variables first, then Colab secrets.
