/- Snaky in 16 Maker moves. Submitted by Luka Spinoti (@LSpinoti) with AI assistance.
OpenAI Codex completed the search, assembled the certificate and adapted the Lean proof.
The new strategy shortens the four adjacent opening branches of Alex Lipkinz's
17-move strategy (pumpkinhe4d/snaky-17, 71da1e95), retaining the fifth move J13.
This builds on work by Nándor Sieben, Trevor Morris, MultiAgency swarm and
Max Petersen. See README.md and upstream/NOTICE.md for provenance. -/
import Submission.SnakyStatement
import Submission.PlaneBound

/-- Maker forces a Snaky by her 16th claim against every legal Breaker sequence. -/
theorem Race.bound : BigOSpeedrun.Snaky.Bound 16 := Snaky.race_bound_16
