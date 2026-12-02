# Cross-library comparison tables

**Regenerate with every performance-relevant change** (rule in AGENTS.md): in the harness repository `piece-tree-bench`, `PIECE_TREE_PATH=<checkout>/crates/piece-tree tools/run.sh <dir>` with nothing else running (~25 minutes), then `python3 -I tools/tables.py <dir> <path of this file>`.

The full results of the last cross-library run, one section per corpus, for every library and both allocators. Nothing here is a claim by itself: the reading, the noise and the history are in [benchmarks.md](benchmarks.md).

**What was run**: the harness `piece-tree-bench` (a separate repository, not part of this workspace; four libraries in one binary, fat LTO, `codegen-units = 1`): piece-tree (this tree, with `Text::insert_mut` for the typing row, D19), ropey 1.6.1, ropey 2.0.0-beta.1, and Zed's `Rope` on `sum_tree` (`77228009dd267dcf8ab9a20eef5802b2a8ea4afa`). Apple M1 Pro, macOS, 3 runs per corpus and allocator, alternating the system-allocator and the mimalloc build. Each cell is **ns/op, the minimum over the 3 runs of each run's minimum of 7**, followed by the median over the 3 runs of each run's median in parentheses; bold marks the best library of the row (ties within the printed digit are both bold). "lead" is the second best over the best. Per-corpus texts: `synthetic` (generated source-like lines), `rust` (~64 MB of Rust sources from the cargo registry, wrapped when shorter than requested), `cjk` (CJK-heavy synthetic).

Reading hints (from the noise section of benchmarks.md): reads and loads repeat within a few percent; the edit rows (typing with clone per key, paste, random edits, batch) can differ 10-20% between runs of the same binary, and 5-10% between two builds of the same code. Differences under ~10% are not established.

## Synthetic corpus

### Synthetic corpus, System allocator (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.4) | 0.2 (0.2) | 0.3 (0.3) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.3) | 0.3 (0.4) | piece-tree | 2.00x |
| line() random, loaded | **28.2 (32.3)** | 441 (465) | 702 (761) | 655 (718) | piece-tree | 15.63x |
| typing 10k chars in 1MB | **12.3 (12.6)** | 133 (138) | 47.0 (47.2) | 11 449 (11 652) | piece-tree | 3.82x |
| typing 10k, clone per key | **64.3 (77.5)** | 655 (711) | 425 (507) | 15 554 (19 768) | piece-tree | 6.61x |
| line() all, after typing | **5.1 (5.1)** | 186 (188) | 224 (226) | 167 (169) | piece-tree | 32.78x |
| line() 10x50 windows, typed | **5.4 (5.8)** | 194 (198) | 242 (246) | 190 (195) | piece-tree | 35.09x |
| backspace 10k | **17.0 (17.1)** | 179 (181) | 76.1 (78.6) | 12 331 (12 586) | piece-tree | 4.48x |
| offset_to_line random, typed | **12.3 (12.3)** | 110 (113) | 65.0 (65.8) | 41.5 (43.1) | piece-tree | 3.37x |
| paste mid-piece 1k on 10MB | **331 (338)** | 1 011 (1 154) | 662 (683) | 18 493 (20 233) | piece-tree | 2.00x |
| random edits 1k+1k on 10MB | **310 (313)** | 884 (1 142) | 613 (751) | 17 484 (19 503) | piece-tree | 1.98x |
| line() all, after edits | **14.3 (14.4)** | 191 (194) | 249 (250) | 194 (195) | piece-tree | 13.36x |
| batch 1k edits, one pass, 10MB | **90.3 (98.6)** | 663 (694) | 492 (522) | 5 671 (6 838) | piece-tree | 5.45x |

### Synthetic corpus, mimalloc as global allocator of the whole binary (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.2 (0.2) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.2 (0.3) | piece-tree | 2.00x |
| line() random, loaded | **26.6 (34.4)** | 460 (497) | 708 (761) | 610 (653) | piece-tree | 17.30x |
| typing 10k chars in 1MB | **12.4 (12.5)** | 133 (134) | 47.4 (48.8) | 10 322 (10 555) | piece-tree | 3.82x |
| typing 10k, clone per key | **45.0 (61.4)** | 430 (598) | 280 (463) | 12 779 (14 982) | piece-tree | 6.23x |
| line() all, after typing | **5.1 (5.3)** | 184 (186) | 215 (216) | 166 (169) | piece-tree | 32.53x |
| line() 10x50 windows, typed | **5.4 (5.6)** | 192 (197) | 237 (240) | 190 (193) | piece-tree | 35.17x |
| backspace 10k | **16.8 (17.1)** | 178 (184) | 74.3 (75.3) | 11 298 (11 592) | piece-tree | 4.42x |
| offset_to_line random, typed | **12.2 (12.5)** | 113 (115) | 65.0 (65.2) | 37.7 (38.0) | piece-tree | 3.09x |
| paste mid-piece 1k on 10MB | **315 (328)** | 921 (1 035) | 568 (635) | 17 142 (18 481) | piece-tree | 1.80x |
| random edits 1k+1k on 10MB | **293 (301)** | 949 (1 049) | 578 (652) | 16 529 (18 764) | piece-tree | 1.97x |
| line() all, after edits | **15.4 (15.5)** | 191 (192) | 237 (237) | 192 (193) | piece-tree | 12.39x |
| batch 1k edits, one pass, 10MB | **78.4 (85.2)** | 608 (628) | 464 (489) | 4 908 (5 450) | piece-tree | 5.92x |

## Rust sources corpus

### Rust sources corpus, System allocator (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.3 (0.3) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.3) | 0.3 (0.4) | piece-tree | 2.00x |
| line() random, loaded | **28.7 (31.3)** | 446 (513) | 689 (747) | 660 (686) | piece-tree | 15.52x |
| typing 10k chars in 1MB | **12.4 (12.8)** | 128 (129) | 51.9 (53.8) | 10 053 (10 250) | piece-tree | 4.19x |
| typing 10k, clone per key | **63.1 (80.7)** | 634 (645) | 492 (544) | 13 796 (16 414) | piece-tree | 7.79x |
| line() all, after typing | **5.1 (5.1)** | 173 (174) | 223 (226) | 149 (152) | piece-tree | 29.29x |
| line() 10x50 windows, typed | **5.4 (5.5)** | 177 (184) | 239 (250) | 171 (175) | piece-tree | 31.72x |
| backspace 10k | **17.1 (17.5)** | 170 (174) | 90.2 (93.5) | 11 010 (11 261) | piece-tree | 5.27x |
| offset_to_line random, typed | **11.2 (11.4)** | 97.1 (98.6) | 65.3 (67.0) | 42.2 (42.9) | piece-tree | 3.77x |
| paste mid-piece 1k on 10MB | **326 (358)** | 968 (1 183) | 656 (712) | 18 478 (20 146) | piece-tree | 2.01x |
| random edits 1k+1k on 10MB | **321 (362)** | 898 (1 142) | 587 (868) | 18 192 (19 884) | piece-tree | 1.83x |
| line() all, after edits | **13.4 (13.6)** | 179 (181) | 242 (243) | 173 (174) | piece-tree | 12.93x |
| batch 1k edits, one pass, 10MB | **95.0 (99.2)** | 649 (686) | 501 (517) | 5 909 (6 573) | piece-tree | 5.28x |

### Rust sources corpus, mimalloc as global allocator of the whole binary (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.2 (0.3) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.2 (0.3) | piece-tree | 2.00x |
| line() random, loaded | **26.2 (33.1)** | 440 (486) | 673 (734) | 591 (662) | piece-tree | 16.78x |
| typing 10k chars in 1MB | **12.4 (12.4)** | 127 (128) | 52.2 (53.0) | 9 153 (9 370) | piece-tree | 4.21x |
| typing 10k, clone per key | **43.3 (61.9)** | 436 (556) | 271 (454) | 11 698 (14 320) | piece-tree | 6.25x |
| line() all, after typing | **5.3 (5.3)** | 172 (175) | 215 (218) | 150 (152) | piece-tree | 28.23x |
| line() 10x50 windows, typed | **5.5 (5.7)** | 177 (179) | 235 (244) | 171 (173) | piece-tree | 31.15x |
| backspace 10k | **16.8 (17.1)** | 170 (174) | 88.8 (91.5) | 10 220 (10 535) | piece-tree | 5.29x |
| offset_to_line random, typed | **11.1 (11.3)** | 97.5 (98.9) | 64.6 (66.4) | 38.8 (39.5) | piece-tree | 3.50x |
| paste mid-piece 1k on 10MB | **312 (346)** | 879 (938) | 581 (667) | 16 757 (19 064) | piece-tree | 1.86x |
| random edits 1k+1k on 10MB | **297 (327)** | 832 (905) | 575 (659) | 17 284 (18 993) | piece-tree | 1.94x |
| line() all, after edits | **14.4 (14.5)** | 179 (180) | 231 (233) | 172 (173) | piece-tree | 11.97x |
| batch 1k edits, one pass, 10MB | **88.3 (93.1)** | 601 (739) | 476 (508) | 5 168 (5 530) | piece-tree | 5.39x |

## CJK corpus

### CJK corpus, System allocator (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.3 (0.3) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.3) | **0.1 (0.2)** | 0.3 (0.4) | piece-tree = ropey 2 beta | 1.00x |
| line() random, loaded | **26.7 (29.8)** | 448 (473) | 699 (769) | 685 (712) | piece-tree | 16.78x |
| typing 10k chars in 1MB | **12.3 (12.6)** | 131 (132) | 44.1 (45.8) | 10 340 (10 461) | piece-tree | 3.59x |
| typing 10k, clone per key | **63.7 (77.6)** | 606 (650) | 424 (538) | 14 239 (16 022) | piece-tree | 6.65x |
| line() all, after typing | **5.1 (5.2)** | 184 (187) | 227 (230) | 179 (181) | piece-tree | 35.16x |
| line() 10x50 windows, typed | **5.6 (5.7)** | 190 (192) | 244 (247) | 197 (203) | piece-tree | 34.02x |
| backspace 10k | **17.4 (17.4)** | 173 (174) | 79.2 (80.7) | 11 275 (11 611) | piece-tree | 4.55x |
| offset_to_line random, typed | **11.6 (11.8)** | 103 (104) | 64.8 (65.5) | 41.7 (42.6) | piece-tree | 3.59x |
| paste mid-piece 1k on 10MB | **324 (334)** | 1 002 (1 099) | 654 (683) | 18 377 (20 423) | piece-tree | 2.02x |
| random edits 1k+1k on 10MB | **301 (306)** | 838 (1 005) | 566 (679) | 18 936 (20 257) | piece-tree | 1.88x |
| line() all, after edits | **15.6 (15.9)** | 198 (200) | 240 (242) | 209 (210) | piece-tree | 12.70x |
| batch 1k edits, one pass, 10MB | **86.4 (91.0)** | 684 (803) | 504 (588) | 5 822 (6 483) | piece-tree | 5.83x |

### CJK corpus, mimalloc as global allocator of the whole binary (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.2 (0.2) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.2 (0.2) | piece-tree | 2.00x |
| line() random, loaded | **25.8 (27.8)** | 447 (461) | 679 (744) | 620 (687) | piece-tree | 17.32x |
| typing 10k chars in 1MB | **12.4 (12.4)** | 130 (132) | 45.0 (46.5) | 9 252 (9 426) | piece-tree | 3.63x |
| typing 10k, clone per key | **52.0 (61.1)** | 388 (547) | 254 (450) | 11 799 (15 064) | piece-tree | 4.89x |
| line() all, after typing | **5.2 (5.4)** | 185 (190) | 219 (222) | 176 (180) | piece-tree | 33.90x |
| line() 10x50 windows, typed | **5.5 (5.6)** | 192 (196) | 242 (247) | 197 (199) | piece-tree | 34.82x |
| backspace 10k | **16.7 (17.1)** | 173 (178) | 77.6 (81.1) | 10 230 (10 537) | piece-tree | 4.65x |
| offset_to_line random, typed | **11.6 (12.0)** | 103 (105) | 64.8 (66.9) | 37.3 (38.1) | piece-tree | 3.22x |
| paste mid-piece 1k on 10MB | **303 (314)** | 865 (984) | 572 (650) | 17 005 (18 902) | piece-tree | 1.89x |
| random edits 1k+1k on 10MB | **287 (311)** | 817 (904) | 565 (646) | 17 466 (18 880) | piece-tree | 1.97x |
| line() all, after edits | **17.1 (17.3)** | 198 (200) | 229 (232) | 207 (208) | piece-tree | 11.58x |
| batch 1k edits, one pass, 10MB | **77.5 (80.7)** | 625 (659) | 476 (508) | 5 095 (5 487) | piece-tree | 6.14x |
