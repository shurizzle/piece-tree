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
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.4) | **0.1 (0.3)** | 0.3 (0.4) | piece-tree = ropey 2 beta | 1.00x |
| line() random, loaded | **28.2 (28.7)** | 442 (483) | 689 (719) | 658 (702) | piece-tree | 15.66x |
| typing 10k chars in 1MB | **13.1 (13.3)** | 136 (137) | 49.0 (49.8) | 11 683 (11 882) | piece-tree | 3.74x |
| typing 10k, clone per key | **68.3 (81.5)** | 698 (723) | 476 (550) | 15 056 (16 467) | piece-tree | 6.96x |
| line() all, after typing | **5.2 (5.3)** | 190 (192) | 228 (230) | 170 (171) | piece-tree | 32.69x |
| line() 10x50 windows, typed | **5.6 (5.6)** | 197 (200) | 247 (248) | 194 (196) | piece-tree | 34.70x |
| backspace 10k | **19.9 (21.2)** | 184 (188) | 76.4 (78.7) | 12 610 (12 847) | piece-tree | 3.84x |
| offset_to_line random, typed | **12.6 (12.8)** | 113 (114) | 66.1 (67.3) | 43.0 (43.4) | piece-tree | 3.41x |
| paste mid-piece 1k on 10MB | **352 (358)** | 1 049 (1 084) | 708 (767) | 17 489 (19 635) | piece-tree | 2.01x |
| random edits 1k+1k on 10MB | **318 (324)** | 909 (1 193) | 609 (719) | 17 730 (19 271) | piece-tree | 1.91x |
| line() all, after edits | **14.8 (14.9)** | 195 (197) | 251 (252) | 196 (200) | piece-tree | 13.16x |
| batch 1k edits, one pass, 10MB | **89.9 (93.9)** | 680 (779) | 464 (518) | 5 729 (6 626) | piece-tree | 5.17x |

### Synthetic corpus, mimalloc as global allocator of the whole binary (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.4) | 0.2 (0.2) | 0.2 (0.2) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.3) | **0.1 (0.2)** | 0.2 (0.3) | piece-tree = ropey 2 beta | 1.00x |
| line() random, loaded | **27.0 (31.1)** | 453 (532) | 682 (749) | 607 (630) | piece-tree | 16.76x |
| typing 10k chars in 1MB | **13.0 (13.1)** | 138 (143) | 48.6 (48.9) | 10 528 (10 666) | piece-tree | 3.74x |
| typing 10k, clone per key | **46.6 (64.6)** | 457 (635) | 298 (479) | 13 092 (13 573) | piece-tree | 6.40x |
| line() all, after typing | **5.3 (5.4)** | 188 (190) | 219 (221) | 168 (170) | piece-tree | 31.75x |
| line() 10x50 windows, typed | **5.6 (5.9)** | 197 (200) | 243 (246) | 193 (196) | piece-tree | 34.45x |
| backspace 10k | **19.6 (21.1)** | 183 (187) | 75.5 (77.6) | 11 507 (11 726) | piece-tree | 3.85x |
| offset_to_line random, typed | **12.6 (12.8)** | 113 (115) | 67.0 (67.6) | 38.3 (38.9) | piece-tree | 3.04x |
| paste mid-piece 1k on 10MB | **330 (355)** | 941 (1 074) | 616 (718) | 16 286 (16 933) | piece-tree | 1.87x |
| random edits 1k+1k on 10MB | **302 (311)** | 887 (1 009) | 591 (660) | 16 430 (17 638) | piece-tree | 1.96x |
| line() all, after edits | **15.7 (16.1)** | 193 (195) | 241 (242) | 194 (196) | piece-tree | 12.31x |
| batch 1k edits, one pass, 10MB | **76.9 (85.8)** | 618 (630) | 467 (516) | 4 954 (5 144) | piece-tree | 6.08x |

## Rust sources corpus

### Rust sources corpus, System allocator (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.3 (0.4) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.3) | **0.1 (0.3)** | 0.3 (0.4) | piece-tree = ropey 2 beta | 1.00x |
| line() random, loaded | **27.0 (30.7)** | 427 (439) | 675 (734) | 634 (725) | piece-tree | 15.82x |
| typing 10k chars in 1MB | **12.9 (13.2)** | 129 (131) | 53.9 (55.1) | 10 243 (10 457) | piece-tree | 4.18x |
| typing 10k, clone per key | **61.9 (79.6)** | 652 (664) | 465 (495) | 13 566 (14 078) | piece-tree | 7.51x |
| line() all, after typing | **5.2 (5.2)** | 174 (177) | 227 (229) | 152 (154) | piece-tree | 29.33x |
| line() 10x50 windows, typed | **5.5 (5.6)** | 181 (184) | 244 (247) | 176 (182) | piece-tree | 32.07x |
| backspace 10k | **19.6 (21.2)** | 174 (177) | 90.6 (92.9) | 11 237 (11 439) | piece-tree | 4.62x |
| offset_to_line random, typed | **11.3 (11.4)** | 99.1 (100) | 65.9 (67.2) | 43.1 (43.7) | piece-tree | 3.81x |
| paste mid-piece 1k on 10MB | **347 (354)** | 984 (1 012) | 600 (777) | 19 138 (20 628) | piece-tree | 1.73x |
| random edits 1k+1k on 10MB | **323 (326)** | 840 (969) | 704 (766) | 18 070 (19 274) | piece-tree | 2.18x |
| line() all, after edits | **13.6 (13.7)** | 182 (183) | 244 (246) | 176 (177) | piece-tree | 12.93x |
| batch 1k edits, one pass, 10MB | **94.3 (99.3)** | 685 (698) | 511 (548) | 6 018 (6 811) | piece-tree | 5.42x |

### Rust sources corpus, mimalloc as global allocator of the whole binary (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.2 (0.3) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.2 (0.3) | piece-tree | 2.00x |
| line() random, loaded | **26.5 (28.0)** | 436 (445) | 663 (690) | 586 (602) | piece-tree | 16.44x |
| typing 10k chars in 1MB | **12.9 (13.0)** | 129 (131) | 53.5 (54.2) | 9 182 (9 379) | piece-tree | 4.15x |
| typing 10k, clone per key | **44.4 (63.4)** | 437 (576) | 310 (465) | 11 627 (12 386) | piece-tree | 6.98x |
| line() all, after typing | **5.4 (5.4)** | 176 (178) | 217 (220) | 151 (154) | piece-tree | 27.93x |
| line() 10x50 windows, typed | **5.6 (5.8)** | 181 (183) | 239 (242) | 173 (181) | piece-tree | 30.84x |
| backspace 10k | **19.4 (21.1)** | 175 (177) | 90.5 (91.9) | 10 289 (10 511) | piece-tree | 4.66x |
| offset_to_line random, typed | **11.4 (11.7)** | 100 (100) | 65.0 (67.0) | 39.2 (40.1) | piece-tree | 3.44x |
| paste mid-piece 1k on 10MB | **332 (343)** | 906 (1 009) | 593 (683) | 17 393 (18 634) | piece-tree | 1.79x |
| random edits 1k+1k on 10MB | **307 (316)** | 835 (908) | 583 (654) | 16 922 (17 871) | piece-tree | 1.90x |
| line() all, after edits | **14.7 (14.8)** | 180 (182) | 233 (236) | 173 (175) | piece-tree | 11.76x |
| batch 1k edits, one pass, 10MB | **83.1 (84.4)** | 619 (654) | 498 (522) | 5 172 (5 417) | piece-tree | 5.99x |

## CJK corpus

### CJK corpus, System allocator (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.3 (0.3) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.3) | **0.1 (0.2)** | 0.3 (0.4) | piece-tree = ropey 2 beta | 1.00x |
| line() random, loaded | **25.8 (26.2)** | 439 (448) | 692 (733) | 647 (680) | piece-tree | 17.02x |
| typing 10k chars in 1MB | **12.9 (13.3)** | 132 (134) | 46.8 (47.7) | 10 396 (10 653) | piece-tree | 3.63x |
| typing 10k, clone per key | **65.7 (80.4)** | 641 (655) | 433 (468) | 13 402 (14 224) | piece-tree | 6.59x |
| line() all, after typing | **5.2 (5.3)** | 189 (192) | 229 (232) | 178 (181) | piece-tree | 34.15x |
| line() 10x50 windows, typed | **5.6 (5.7)** | 195 (198) | 248 (251) | 203 (204) | piece-tree | 34.79x |
| backspace 10k | **19.5 (21.2)** | 176 (180) | 78.6 (79.8) | 11 300 (11 442) | piece-tree | 4.03x |
| offset_to_line random, typed | **11.8 (11.9)** | 104 (105) | 65.8 (66.8) | 42.5 (43.3) | piece-tree | 3.60x |
| paste mid-piece 1k on 10MB | **345 (351)** | 969 (1 026) | 686 (714) | 18 290 (19 707) | piece-tree | 1.99x |
| random edits 1k+1k on 10MB | **307 (315)** | 853 (963) | 574 (660) | 17 706 (19 000) | piece-tree | 1.87x |
| line() all, after edits | **16.2 (16.4)** | 199 (202) | 239 (242) | 209 (211) | piece-tree | 12.27x |
| batch 1k edits, one pass, 10MB | **84.0 (89.8)** | 672 (724) | 422 (514) | 5 770 (5 970) | piece-tree | 5.02x |

### CJK corpus, mimalloc as global allocator of the whole binary (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.2 (0.2) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.2 (0.2) | piece-tree | 2.00x |
| line() random, loaded | **25.5 (26.7)** | 448 (465) | 664 (710) | 599 (634) | piece-tree | 17.58x |
| typing 10k chars in 1MB | **12.6 (12.9)** | 132 (132) | 45.2 (46.7) | 9 323 (9 532) | piece-tree | 3.59x |
| typing 10k, clone per key | **50.5 (62.4)** | 408 (562) | 244 (450) | 11 897 (13 635) | piece-tree | 4.83x |
| line() all, after typing | **5.3 (5.4)** | 186 (189) | 220 (226) | 179 (182) | piece-tree | 33.77x |
| line() 10x50 windows, typed | **5.6 (5.6)** | 193 (196) | 244 (253) | 202 (206) | piece-tree | 34.46x |
| backspace 10k | **19.4 (19.5)** | 174 (177) | 77.1 (79.7) | 10 208 (10 482) | piece-tree | 3.97x |
| offset_to_line random, typed | **11.8 (11.8)** | 102 (105) | 65.0 (67.3) | 38.0 (38.4) | piece-tree | 3.22x |
| paste mid-piece 1k on 10MB | **320 (327)** | 866 (930) | 627 (752) | 17 528 (18 296) | piece-tree | 1.96x |
| random edits 1k+1k on 10MB | **294 (297)** | 831 (916) | 576 (650) | 16 930 (17 494) | piece-tree | 1.96x |
| line() all, after edits | **17.5 (17.6)** | 198 (201) | 229 (234) | 208 (211) | piece-tree | 11.29x |
| batch 1k edits, one pass, 10MB | **70.8 (71.4)** | 650 (729) | 482 (523) | 5 055 (5 234) | piece-tree | 6.81x |
