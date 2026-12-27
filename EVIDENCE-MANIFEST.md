# Evidence inventory

MANIFEST.sha256 identifies the current distributed files. The earlier source packages below remain private. These SHA-256 values identify versions for audit and do not verify the mathematical claims.

| Version | SHA-256 of earlier archive | Contents used |
|---|---|---|
| Initial | `5bf9e184d793c55561aadc74a25a66fb2d73bfba3b60d7b2755e1e8d86c75248` | Draft, discovery summary, independent checks, Lean and Python code |
| RC2 | `89fd0e685037c850bb097a13f4d804f53eeaf7dfd48395f8c9e3b96e347f7d30` | Layer and input clarification, depth-five comparison, binary correction proof |
| RC3 | `364a951127130f2b3a306bbfe3380906d0e255e87bedec69527cb9bd12ced5df` | Accepted baseline comparison and independent binary tests |
| RC4 | `8f5868f0d6c2d5c81c48906227db3d11603b62db34c3ecf20dca020ae9da5c29` | Proof clarifications and independent determinant index test |

Additional preserved evidence includes early source fragments with filesystem metadata, a later command recording, failed and corrected binary proof records, an audit event index, and review notes. Matching early files were byte-compared with their counterparts in the initial archive. The command recording covers only a later audit window. An event index alone cannot supply missing tool outputs.

The public evidence comprises the manuscript and source, finite verification code and logs, auxiliary Lean source and compilation reports, comparison, and documentation. See CLAIM-TO-EVIDENCE.md for the division of work between proof and computation. The discovery session before the earliest retained drafts is incomplete.

## Selected earlier files

UTC modification metadata, SHA-256 and archive-relative path.

```
2026-12-26T03:27:06.032406+00:00 422ec3ef38e7dd3f65623d80925b427b0e5282b84453969b446c3153478bc2d8 early/det.tex
2026-12-26T03:27:15.772518+00:00 7406aa4f72a948fe07bb817b8805a82af48794b835ee8ffa131f5282d7c71193 early/literature.md
2026-12-26T03:27:49.412464+00:00 ebca2eaa61c45992bc3a5965940d4f596d382a5daec0311fb8765db009f8e518 early/wild.tex
2026-12-26T03:27:58.438518+00:00 5db1f16c59e3eaaf2032f97ad112216f400bc30d3f60874a8f5faa9c1b548537 early/audit-sharp.md
2026-12-26T03:28:12.780943+00:00 099535805c8ecc9dc97cc770e0479c66c4fd1eba1d418aac061218baed94f533 early/formal/Precision.lean
2026-12-26T03:28:15.656956+00:00 6557860e612209d82eff1b3069e30298c0b903301b693047b8c6b73f028bb330 early/formal/build.log
2026-12-26T03:28:28.803804+00:00 768c1bd2eff64b54dd564dba9058fc7287c1872816423563abd66659283b6010 early/formal/README.md
2026-12-26T03:28:46.876417+00:00 47e1a3db459117d438f621851ed2d1c20a32fa9fc146b581421c4dd707e408a7 early/check_marked.py
2026-12-26T03:28:47.001094+00:00 c2551b27a3016c3912d31dac5bb7b720f71deeec1bf19de37ba43dc67ba0b5f1 early/marked.log
2026-12-26T03:30:24.810339+00:00 582334a28a20b10734967f420b0650ed3136d66eda9067b725fc398803300b3a early/audit-residue.md
2026-12-26T03:30:51.771246+00:00 db9d240abe40311a0c3c7c7de1ab792acb38b957cd4190a02dbe69d9e6199e50 early/residue.py
2026-12-26T03:30:54.542610+00:00 cebba39ed577c63f268f7fbd498d1a4efa9ccc394dd4c15b9f488e8272a0a85c early/residue.log
2026-12-26T03:32:06.252921+00:00 556c2415c320a09a201c8ab69ee2675482ab71fc1c26eea0becbc4ea4f3e1a29 early/verify.py
2026-12-26T03:32:11.467284+00:00 334a71f537bcb803f37eac10e6cf9e7d2dfa0128cb54052869e15cdd68010aa2 early/verify.log
2026-12-26T03:32:35.623006+00:00 160d5af31f268fb139a0c3ffcf1f26eed348c87b660c8ffe0f0012796a4fdca5 early/start.tex
2026-12-26T03:33:10.403682+00:00 78c50a0d4533467c440523189cec9ee4b322490920b52ab22d4dca49c3372638 early/precision.tex
2026-12-26T03:34:17.144537+00:00 607ca213444bf5f13063187d223d04e61a5101bad9eff9b2e74bcf41ee7f6227 early/global.tex
2026-12-26T03:36:10.168502+00:00 ee2b9b855894bca9f85b232d55b613040091ed75b2b1c07754f3fdce6bef28f8 early/init.log
2026-12-26T03:36:10.168502+00:00 243f04f7b3aea82fc1c9be35bfbd0cbe2ef80074894b147698ad7d26b6f44ba8 early/pdflatex.log
2026-12-26T03:36:53.768654+00:00 1faac84bf6a1d48a36d3cb1a8714985a981a86f9200a94f148cb15af990f8378 early/formal/Determinant.lean
2026-12-26T03:36:56.208663+00:00 3518ac050c169399b523689c43d531e1f83172cb6341b453b125c5670420430b early/formal/determinant.log
2026-12-26T03:36:56.216662+00:00 8fc89a00f832c7d6ff81fec2dd7723d22e77f3b5941498f5f98f9d8b97738e84 early/formal/det.md
2026-12-26T03:38:08.496851+00:00 0bc227b9735daeefb29c8477cc590ef6a1fde23518241eef74e245f9ad54e243 early/extra.tex
2026-12-26T03:38:08.712852+00:00 dad1c5a801795e94cdf68b3242fadda240faab5d5ce37bd6dc2d0582d93ee9e3 early/res.tex
2026-12-26T03:38:08.718986+00:00 5cdfadb2079788bd1be494f138ee9eafac7e132d111618692695bf5ca83218cc early/marked.tex
2026-12-26T03:38:08.720614+00:00 4d8c4ff04954b434aea8d46c8e8f04587a198202ade5aa57e5fb55e29e5b132c early/spin.tex
2026-12-26T03:38:12.869752+00:00 e1c1715c4fe9fa74165c50078a7984ef1d79e3f54be4227663b81f9d5f25db4a early/end.tex
2026-12-26T03:38:12.871300+00:00 21bb471e77e48b524e2bb09aa44db9b17d56cf83b440073080e7a50d48799cd7 early/PC5626.tex
2026-12-26T03:38:19.472876+00:00 d31d25329f2977bb62f30edc5331675b526a82235145a376c6af856e26ce89e7 early/PC5626.log
2026-12-26T03:38:19.472876+00:00 5fc73ba1120806a5b598dadf65e16415452cff3b40a93538c6131566dd361f9a early/build-pdf.log
2026-12-26T03:39:02.024965+00:00 144b6cfd0ee706785c4116b4c0cde0d391b80e29b16c1a178033033c6199c869 early/formal/recheck.log
2026-12-26T03:39:32.620466+00:00 3699b438a0007c429e904d7fac3816ad106eb3cc388b0a465ba3fac5b1aa03fa early/comparison.md
2026-12-26T03:39:49.969059+00:00 1179be76c962e7e04a076d50c469af711a8bafcb9039906a81cc168440a2cd15 early/decide.py
2026-12-26T03:39:52.909065+00:00 382f20e5cdc655386ee3168244adab9e8ff94d7e72c5d685ec405a17c7acb79a early/decide.log
2026-12-26T03:40:08.949098+00:00 0b016ca55a03c474a2e4abcaf2c5e5ab13b516c6720b3725fa3d9cb42cfe3a71 early/replay.log
2026-12-26T03:40:40.017110+00:00 b842eac7394ae9f900da749e4c8d609ade36652177c625b3eab93346c290a533 early/Discovery.md
2026-12-26T03:40:40.246201+00:00 d956bcd0be33ebfe1377717c5eeac14fbac4c42bc15732b609845adab1deaec3 early/Audit.md
2026-12-26T03:41:34.745226+00:00 0e181813cbf948c541d5db3f3456829e15f7fc0f29ccffc901c86966a0509708 early/PC5626-KO.md
2026-12-26T03:41:34.962290+00:00 a2332f65f1975284c6b18e99cced11b32971b657e3d976a426da87b592c22514 early/README.md
```
