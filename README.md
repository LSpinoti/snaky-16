# Snaky in 16 Maker moves

**Submitted by [Luka Spinoti](https://github.com/LSpinoti)** with AI assistance. OpenAI Codex completed the search, assembled the new certificate and adapted the Lean proof.

Maker can force a Snaky on the infinite square grid within **16 of her own moves**, including the winning move. The result is an upper bound. Whether 15 moves suffice is a separate question.

[Submission.lean](Submission.lean) states the theorem for the [pinned challenge definition](Submission/SnakyStatement.lean).

```lean
theorem Race.bound : BigOSpeedrun.Snaky.Bound 16 := Snaky.race_bound_16
```

**Verified locally.** Lean 4.34.1 built the proof and [the theorem and axiom audit passed](verification.log). The [certificate](strategy.txt) is complete. The search software and its intermediate results are unnecessary for verification.

## What changed in the opening

The [17-move certificate](https://github.com/pumpkinhe4d/snaky-17/tree/71da1e95621808c0743e6dfc696e972b4cbe438c) already wins by move 14 unless Breaker's first stone is orthogonally adjacent to Maker's. It suffices to handle one neighbor in 15 further moves and rotate the result. The new root does this for all four neighbors.

The critical line retains Alex Lipkinz's **J13**. The origin is K11. Columns A–U increase to the right and rows 1–21 increase upward.

| Turn | Maker | Breaker | Maker's card |
|---:|:---:|:---:|---:|
| 1 | K11 | L11 | 11655 |
| 2 | K10 | K9 | 11654 |
| 3 | H11 | I11 | 11653 |
| 4 | H10 | H9 | 11473 |
| 5 | **J13** | See below | 11384 |

Five replies to J13 were particularly hard to cover. For each of them the certificate now gives a win in at most 11 further Maker moves, counting the sixth move.

| Breaker 5 | Offset from K11 | Maker 6 | Card |
|:---:|:---:|:---:|---:|
| K12 | (0, 1) | J14 | 11383 |
| I13 | (−2, 2) | J14 | 9799 |
| J14 | (−1, 3) | H13 | 11067 |
| H13 | (−3, 2) | **L14** | 9071 |
| H12 | (−3, 1) | **L14** | 7609 |

H12 was the last unresolved reply. After L14 in this line, both K12 and K14 are met by L13. All deviations, including moves far outside the diagram, are covered by the same certificate.

## Why the certificate works

A Snaky is a translate, rotation or reflection of `{(0,0),(1,0),(2,0),(3,0),(3,1),(4,1)}`. Each card describes Maker stones that must already exist, a finite set of cells called its support that must be free of Breaker stones, a proposed move and an upper bound on the number of Maker moves left.

After the proposed move, either a Snaky is present or the card provides a smaller bound for every Breaker reply. A child may use only Maker stones already obtained. Its support lies inside the parent's support and avoids the new Breaker stone. A single default child handles all replies outside the support. The proof also handles already-owned target cells by allowing a fresh extra stone. Induction on the bound therefore works on the whole plane.

The search used this observation in reverse. A single continuation works for every reply outside its support. Once **no free cell lies in every candidate support**, each possible Breaker reply leaves at least one continuation intact. The solver expanded these sets of continuations into ordinary card entries for verification.

The root has 325 support cells in a 21 × 21 square. The certificate contains 11,656 cards, including 2,739 terminal cards and 110,616 checked transitions counting outside replies. Its SHA-256 is `d98905fca11f71e2e09f7895b57d1a91848f709d2625ae79c5414b16cc42c3b0`.

## Explore the strategy

Run `python3 tools/explorer.py` to make a standalone `explore.html` and open it in a browser. It starts after H12 and L14. Click **From start** to try any legal reply from the beginning. **Longest reply** picks an available child with maximum remaining card height. The board and move log follow one concrete path through the certificate. The Lean theorem allows a choice among valid card placements, so other valid paths may differ.

## Verify locally

From the directory containing this README, run the following with Python 3.10 or later and assertions enabled.

```sh
python3 tools/preflight.py
python3 tools/check_cards.py strategy.txt --profile
python3 tools/test_historical.py
```

The preflight verifies the certificate, statement and manifest hashes and checks module imports. The second command checks the card induction. The historical regression reproduces 78 Lean files from the earlier 18-move package.

For an independent comparison with the generated Lean data, run `node tools/audit-data.mjs` with Node.js 18 or later. It compares all 1,185,767 integers, 199 subtrees and the root header. The Python and Node.js checks use only standard libraries.

### Lean verification

The package pins Lean 4.34.1 and Mathlib commit `d13f23b723b8a846827a245b89c10fc7d3f11612`. With Elan, Git and Bash installed, fetch the pinned dependencies and run the build.

```sh
lake exe cache get
bash verify.sh
```

With dependencies already available, only the second command is needed. The script checks the frozen statement and manifest, builds `Submission` and runs [Audit.lean](Audit.lean). The audit checks the exact closed type of `Race.bound` and rejects any axiom beyond `propext`, `Classical.choice` and `Quot.sound`. The generated checks use `decide +kernel`.

### Rebuild the sources

The generated files are included. To regenerate them offline from the certificate and the pinned inputs in [upstream](upstream/) and [tools](tools/), run `python3 tools/generate.py` in a fresh copy. The generator writes 24 data modules and 270 proof modules covering 199 chunks, along with the tree, root and plane proofs.

## Prior work and changes

- Alex “pumpkinhe4d” Lipkinz, with OpenAI Codex, produced the [17-move strategy](https://github.com/pumpkinhe4d/snaky-17/tree/71da1e95621808c0743e6dfc696e972b4cbe438c). This work reuses many of its card proofs, the critical fifth move, and its packaging and audit tools. The new search replaces the four adjacent opening continuations, rebuilds the certificate, and adapts the Lean proof, checks and generation scripts for 16 moves.
- [Nándor Sieben](https://github.com/nandorsieben/Snaky) developed the underlying strategies. [Trevor Morris](https://github.com/gotrevor/snaky-15x15/blob/dd44b5443b94d0798b24b3cfa8e1c45e39161b53/tools/cards2lean.py) contributed the card machinery and Lean generator.
- The [18-move package](https://github.com/mvp593/math/tree/46856f1e37426281a9fd5d16842522111b473df1) supplies the shared proofs and the plane argument by MultiAgency swarm. Max Petersen assembled that package and ported it to the verifier’s Lean version. See the [original notice](upstream/NOTICE.md) for provenance, including OpenAI's model, and [LICENSE](LICENSE) for the Apache 2.0 license.
- [Big O Speedrun](https://bigospeedrun.com/other/snaky) provides the [verifier statement](https://github.com/bigospeedrun/verifier/blob/f8820f1322887e7369d7097e68af73be25d2a811/challenges/other-snaky/VerifierStatement.lean). Its SHA-256 is `49e630b3bab9a3d1006b373edd85cf196eba0f45bdb878e0126db16776ed780b`.
