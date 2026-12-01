# Cross-library comparison tables

**Regenerate with every performance-relevant change** (rule in AGENTS.md): in the harness repository `piece-tree-bench`, `PIECE_TREE_PATH=<checkout>/crates/piece-tree tools/run.sh <dir>` with nothing else running (~25 minutes), then `python3 -I tools/tables.py <dir> <path of this file>`.

The full results of the last cross-library run, one section per corpus, for every library and both allocators. Nothing here is a claim by itself: the reading, the noise and the history are in [benchmarks.md](benchmarks.md).

**What was run**: the harness `piece-tree-bench` (a separate repository, not part of this workspace; four libraries in one binary, fat LTO, `codegen-units = 1`): piece-tree (this tree, with `Text::insert_mut` for the typing row, D19), ropey 1.6.1, ropey 2.0.0-beta.1, and Zed's `Rope` on `sum_tree` (`77228009dd267dcf8ab9a20eef5802b2a8ea4afa`). Apple M1 Pro, macOS, 3 runs per corpus and allocator, alternating the system-allocator and the mimalloc build. Each cell is **ns/op, the minimum over the 3 runs of each run's minimum of 7**, followed by the median over the 3 runs of each run's median in parentheses; bold marks the best library of the row (ties within the printed digit are both bold). "lead" is the second best over the best. Per-corpus texts: `synthetic` (generated source-like lines), `rust` (~64 MB of Rust sources from the cargo registry, wrapped when shorter than requested), `cjk` (CJK-heavy synthetic).

Reading hints (from the noise section of benchmarks.md): reads and loads repeat within a few percent; the edit rows (typing with clone per key, paste, random edits, batch) can differ 10-20% between runs of the same binary, and 5-10% between two builds of the same code. Differences under ~10% are not established.

## Synthetic corpus

### Synthetic corpus, System allocator (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.3 (0.3) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.4) | **0.1 (0.2)** | 0.2 (0.4) | piece-tree = ropey 2 beta | 1.00x |
| line() random, loaded | **27.4 (27.8)** | 446 (486) | 687 (731) | 663 (714) | piece-tree | 16.26x |
| typing 10k chars in 1MB | **12.7 (13.0)** | 134 (138) | 46.8 (47.7) | 11 324 (11 515) | piece-tree | 3.69x |
| typing 10k, clone per key | **68.2 (80.6)** | 450 (705) | 464 (496) | 15 169 (16 776) | piece-tree | 6.60x |
| line() all, after typing | **5.1 (5.2)** | 184 (185) | 223 (226) | 167 (171) | piece-tree | 32.73x |
| line() 10x50 windows, typed | **5.4 (5.4)** | 192 (193) | 240 (242) | 192 (198) | piece-tree | 35.48x |
| backspace 10k | **16.8 (16.9)** | 179 (183) | 74.0 (74.6) | 12 260 (12 532) | piece-tree | 4.40x |
| offset_to_line random, typed | **12.2 (12.4)** | 110 (111) | 65.3 (65.7) | 42.0 (42.7) | piece-tree | 3.44x |
| paste mid-piece 1k on 10MB | **337 (347)** | 1 011 (1 044) | 656 (752) | 18 343 (20 013) | piece-tree | 1.95x |
| random edits 1k+1k on 10MB | **314 (317)** | 878 (998) | 607 (836) | 17 668 (18 942) | piece-tree | 1.93x |
| line() all, after edits | **14.3 (14.6)** | 191 (192) | 248 (249) | 193 (197) | piece-tree | 13.38x |
| batch 1k edits, one pass, 10MB | **90.2 (94.2)** | 676 (752) | 468 (518) | 5 843 (6 766) | piece-tree | 5.19x |

### Synthetic corpus, mimalloc as global allocator of the whole binary (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.2 (0.2) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.3) | 0.2 (0.3) | piece-tree | 2.00x |
| line() random, loaded | **26.8 (29.3)** | 441 (490) | 669 (735) | 604 (671) | piece-tree | 16.44x |
| typing 10k chars in 1MB | **12.6 (12.7)** | 133 (136) | 46.8 (48.0) | 10 358 (10 648) | piece-tree | 3.71x |
| typing 10k, clone per key | **44.1 (61.6)** | 444 (586) | 275 (450) | 12 916 (17 946) | piece-tree | 6.24x |
| line() all, after typing | **5.2 (5.3)** | 184 (188) | 214 (216) | 166 (168) | piece-tree | 31.88x |
| line() 10x50 windows, typed | **5.5 (5.5)** | 191 (198) | 237 (238) | 189 (191) | piece-tree | 34.40x |
| backspace 10k | **17.1 (17.1)** | 180 (189) | 73.9 (74.6) | 11 315 (11 625) | piece-tree | 4.32x |
| offset_to_line random, typed | **12.5 (12.6)** | 111 (113) | 65.0 (65.2) | 37.6 (38.4) | piece-tree | 3.01x |
| paste mid-piece 1k on 10MB | **322 (341)** | 925 (1 059) | 558 (631) | 16 255 (18 141) | piece-tree | 1.73x |
| random edits 1k+1k on 10MB | **303 (312)** | 868 (996) | 580 (646) | 16 358 (18 478) | piece-tree | 1.91x |
| line() all, after edits | **15.2 (15.6)** | 189 (193) | 235 (237) | 191 (193) | piece-tree | 12.43x |
| batch 1k edits, one pass, 10MB | **83.0 (88.1)** | 605 (645) | 458 (492) | 4 852 (5 690) | piece-tree | 5.51x |

## Rust sources corpus

### Rust sources corpus, System allocator (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.3 (0.4) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.3) | **0.1 (0.2)** | 0.3 (0.4) | piece-tree = ropey 2 beta | 1.00x |
| line() random, loaded | **29.9 (33.3)** | 433 (478) | 673 (760) | 647 (706) | piece-tree | 14.49x |
| typing 10k chars in 1MB | **12.7 (13.5)** | 129 (129) | 51.9 (52.5) | 10 189 (10 447) | piece-tree | 4.09x |
| typing 10k, clone per key | **67.6 (77.6)** | 422 (652) | 482 (537) | 13 882 (20 517) | piece-tree | 6.24x |
| line() all, after typing | **5.1 (5.1)** | 172 (176) | 222 (224) | 150 (151) | piece-tree | 29.33x |
| line() 10x50 windows, typed | **5.4 (5.5)** | 177 (179) | 237 (243) | 173 (179) | piece-tree | 32.00x |
| backspace 10k | **16.8 (17.1)** | 170 (173) | 88.6 (89.2) | 11 238 (11 478) | piece-tree | 5.27x |
| offset_to_line random, typed | **11.1 (11.2)** | 97.2 (99.2) | 65.1 (66.3) | 42.6 (44.0) | piece-tree | 3.84x |
| paste mid-piece 1k on 10MB | **333 (344)** | 950 (1 096) | 606 (761) | 19 644 (20 545) | piece-tree | 1.82x |
| random edits 1k+1k on 10MB | **316 (390)** | 840 (1 261) | 588 (738) | 18 648 (20 442) | piece-tree | 1.86x |
| line() all, after edits | **13.4 (13.6)** | 179 (180) | 240 (243) | 173 (174) | piece-tree | 12.91x |
| batch 1k edits, one pass, 10MB | **95.5 (99.9)** | 652 (726) | 501 (524) | 5 954 (7 084) | piece-tree | 5.25x |

### Rust sources corpus, mimalloc as global allocator of the whole binary (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.2 (0.3) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.2 (0.3) | piece-tree | 2.00x |
| line() random, loaded | **26.8 (32.1)** | 442 (470) | 676 (732) | 617 (663) | piece-tree | 16.49x |
| typing 10k chars in 1MB | **12.6 (12.7)** | 127 (128) | 51.6 (54.2) | 9 140 (9 289) | piece-tree | 4.10x |
| typing 10k, clone per key | **43.8 (61.5)** | 424 (551) | 291 (480) | 11 805 (12 908) | piece-tree | 6.63x |
| line() all, after typing | **5.3 (5.4)** | 173 (176) | 214 (217) | 149 (152) | piece-tree | 28.19x |
| line() 10x50 windows, typed | **5.5 (5.8)** | 178 (179) | 234 (240) | 171 (174) | piece-tree | 31.05x |
| backspace 10k | **16.8 (17.2)** | 172 (173) | 88.8 (89.4) | 10 178 (10 325) | piece-tree | 5.29x |
| offset_to_line random, typed | **11.0 (11.5)** | 97.5 (99.0) | 64.5 (64.7) | 38.8 (40.1) | piece-tree | 3.53x |
| paste mid-piece 1k on 10MB | **323 (354)** | 878 (960) | 569 (649) | 18 204 (19 095) | piece-tree | 1.76x |
| random edits 1k+1k on 10MB | **304 (314)** | 821 (904) | 580 (654) | 17 212 (17 902) | piece-tree | 1.91x |
| line() all, after edits | **14.4 (14.6)** | 179 (180) | 231 (232) | 172 (173) | piece-tree | 11.94x |
| batch 1k edits, one pass, 10MB | **89.5 (98.0)** | 612 (645) | 481 (517) | 5 103 (5 740) | piece-tree | 5.37x |

## CJK corpus

### CJK corpus, System allocator (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.3 (0.3) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.3) | **0.1 (0.2)** | 0.3 (0.4) | piece-tree = ropey 2 beta | 1.00x |
| line() random, loaded | **26.7 (29.2)** | 454 (521) | 690 (760) | 664 (697) | piece-tree | 16.99x |
| typing 10k chars in 1MB | **12.7 (12.9)** | 131 (136) | 45.1 (45.9) | 10 336 (10 645) | piece-tree | 3.55x |
| typing 10k, clone per key | **62.8 (77.5)** | 430 (671) | 471 (553) | 14 264 (15 143) | piece-tree | 6.85x |
| line() all, after typing | **5.1 (5.2)** | 185 (187) | 227 (228) | 177 (181) | piece-tree | 34.65x |
| line() 10x50 windows, typed | **5.5 (5.7)** | 192 (198) | 244 (247) | 197 (199) | piece-tree | 34.96x |
| backspace 10k | **16.8 (17.2)** | 173 (177) | 77.1 (77.6) | 11 355 (11 512) | piece-tree | 4.59x |
| offset_to_line random, typed | **11.6 (11.7)** | 102 (104) | 65.2 (65.6) | 41.3 (42.5) | piece-tree | 3.56x |
| paste mid-piece 1k on 10MB | **339 (392)** | 934 (1 009) | 621 (674) | 18 293 (20 064) | piece-tree | 1.83x |
| random edits 1k+1k on 10MB | **306 (310)** | 895 (1 032) | 567 (763) | 18 049 (20 458) | piece-tree | 1.85x |
| line() all, after edits | **15.8 (16.0)** | 197 (199) | 238 (240) | 209 (210) | piece-tree | 12.49x |
| batch 1k edits, one pass, 10MB | **86.2 (91.9)** | 666 (780) | 479 (546) | 5 899 (6 349) | piece-tree | 5.55x |

### CJK corpus, mimalloc as global allocator of the whole binary (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.2 (0.2) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.2 (0.2) | piece-tree | 2.00x |
| line() random, loaded | **25.9 (28.7)** | 440 (465) | 667 (745) | 606 (658) | piece-tree | 17.00x |
| typing 10k chars in 1MB | **12.6 (12.7)** | 130 (130) | 45.0 (46.5) | 9 247 (9 429) | piece-tree | 3.57x |
| typing 10k, clone per key | **52.9 (61.7)** | 383 (536) | 269 (456) | 11 847 (13 841) | piece-tree | 5.08x |
| line() all, after typing | **5.3 (5.4)** | 186 (188) | 219 (221) | 176 (178) | piece-tree | 33.25x |
| line() 10x50 windows, typed | **5.6 (5.6)** | 192 (201) | 242 (246) | 196 (200) | piece-tree | 34.21x |
| backspace 10k | **17.1 (17.1)** | 173 (177) | 77.2 (77.9) | 10 143 (10 348) | piece-tree | 4.51x |
| offset_to_line random, typed | **11.7 (11.9)** | 102 (104) | 64.8 (65.5) | 37.3 (38.2) | piece-tree | 3.19x |
| paste mid-piece 1k on 10MB | **311 (323)** | 869 (1 024) | 556 (622) | 17 805 (19 330) | piece-tree | 1.79x |
| random edits 1k+1k on 10MB | **292 (296)** | 834 (1 049) | 560 (634) | 18 519 (19 473) | piece-tree | 1.92x |
| line() all, after edits | **17.1 (17.2)** | 197 (200) | 229 (231) | 207 (208) | piece-tree | 11.54x |
| batch 1k edits, one pass, 10MB | **76.9 (79.4)** | 624 (710) | 485 (517) | 4 999 (5 924) | piece-tree | 6.31x |
