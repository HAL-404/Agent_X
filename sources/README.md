# Initial source inventory

Imported December 22, 2026 from researcher-supplied PDF copies. Author on each title page: OpenAI. Original PDF bytes and filenames are preserved; no PDF has been edited. These are source materials, not results of Agent_X. The claimed results are not independently verified.

| Target | Original file | Pages | Bytes | Upstream reference |
| --- | --- | ---: | ---: | --- |
| AX-0001 | [1stproof_oai.pdf](openai/1stproof_oai.pdf) | 67 | 791858 | [First Proof submissions](https://openai.com/index/first-proof-submissions/) |
| AX-0002 | [cdc_proof.pdf](openai/cdc_proof.pdf) | 3 | 325198 | [OpenAI math](https://github.com/openai/math) |
| AX-0002 duplicate | [cdc_proof(1).pdf](openai/cdc_proof%281%29.pdf) | 3 | 325198 | Byte-identical duplicate of cdc_proof.pdf |
| AX-0003 | [ten-proofs-oai.pdf](openai/ten-proofs-oai.pdf) | 253 | 2487031 | [Ten Advances](https://openai.com/index/ten-advances-in-mathematics/) |
| AX-0004 | [On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q.pdf](openai/On%20the%20Birch%20and%20Swinnerton-Dyer%20Conjecture%20for%20elliptic%20curves%20over%20Q.pdf) | 896 | 4767165 | [OpenAI math](https://github.com/openai/math) |

A second upload of the Birch and Swinnerton-Dyer manuscript under the same filename was confirmed byte-identical and is represented by the single file above.

## Integrity

The hashes in [SHA256SUMS](openai/SHA256SUMS) were computed from the original uploaded bytes. To check integrity:

```sh
cd sources/openai
sha256sum -c SHA256SUMS
```

These checks establish file integrity, not mathematical correctness.

## Attribution and rights

The manuscripts are attributed to OpenAI, not Agent_X. Their inclusion does not transfer authorship or grant rights beyond any applicable original terms. Public upstream links are provided; the exact upstream revision and redistribution license of each uploaded copy have not yet been established. Any source-specific notices in the PDFs are retained. Contact repository maintainers for provenance corrections.
