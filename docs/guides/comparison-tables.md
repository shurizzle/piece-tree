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
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.4) | 0.3 (0.3) | 0.3 (0.5) | piece-tree | 3.00x |
| line() random, loaded | **30.7 (32.8)** | 467 (529) | 703 (766) | 656 (744) | piece-tree | 15.20x |
| typing 10k chars in 1MB | **13.0 (13.4)** | 136 (144) | 48.4 (51.2) | 11 899 (12 149) | piece-tree | 3.72x |
| typing 10k, clone per key | **67.1 (80.3)** | 479 (741) | 479 (596) | 15 824 (36 670) | piece-tree | 7.14x |
| line() all, after typing | **5.2 (5.4)** | 192 (195) | 232 (237) | 175 (177) | piece-tree | 33.65x |
| line() 10x50 windows, typed | **5.7 (5.8)** | 197 (201) | 251 (254) | 194 (203) | piece-tree | 34.00x |
| backspace 10k | **17.4 (18.2)** | 184 (191) | 76.2 (79.9) | 12 908 (13 307) | piece-tree | 4.38x |
| offset_to_line random, typed | **12.7 (13.2)** | 114 (116) | 67.6 (69.7) | 43.4 (44.6) | piece-tree | 3.42x |
| paste mid-piece 1k on 10MB | **344 (358)** | 1 115 (1 203) | 691 (924) | 18 450 (20 046) | piece-tree | 2.01x |
| random edits 1k+1k on 10MB | **319 (338)** | 990 (1 247) | 608 (771) | 18 002 (20 492) | piece-tree | 1.91x |
| line() all, after edits | **14.9 (15.4)** | 198 (200) | 256 (260) | 202 (208) | piece-tree | 13.31x |
| batch 1k edits, one pass, 10MB | **92.7 (98.4)** | 714 (766) | 503 (525) | 6 313 (7 095) | piece-tree | 5.43x |

### Synthetic corpus, mimalloc as global allocator of the whole binary (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.4) | 0.2 (0.2) | 0.2 (0.4) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.2)** | 0.4 (0.4) | 0.2 (0.2) | 0.2 (0.4) | piece-tree | 2.00x |
| line() random, loaded | **28.2 (35.8)** | 454 (534) | 749 (771) | 644 (681) | piece-tree | 16.09x |
| typing 10k chars in 1MB | **12.6 (13.3)** | 137 (143) | 48.1 (49.7) | 10 757 (11 077) | piece-tree | 3.82x |
| typing 10k, clone per key | **47.7 (65.4)** | 435 (627) | 261 (466) | 13 514 (17 449) | piece-tree | 5.47x |
| line() all, after typing | **5.4 (5.6)** | 194 (204) | 224 (234) | 172 (178) | piece-tree | 31.83x |
| line() 10x50 windows, typed | **5.6 (5.9)** | 201 (210) | 249 (254) | 195 (201) | piece-tree | 34.80x |
| backspace 10k | **17.3 (17.9)** | 186 (192) | 77.2 (79.0) | 11 878 (12 247) | piece-tree | 4.46x |
| offset_to_line random, typed | **12.7 (13.2)** | 116 (120) | 66.7 (70.2) | 38.4 (40.3) | piece-tree | 3.02x |
| paste mid-piece 1k on 10MB | **321 (354)** | 1 011 (1 163) | 605 (845) | 17 107 (18 767) | piece-tree | 1.88x |
| random edits 1k+1k on 10MB | **318 (330)** | 920 (1 143) | 700 (803) | 18 076 (18 760) | piece-tree | 2.20x |
| line() all, after edits | **15.9 (16.2)** | 203 (208) | 245 (249) | 198 (205) | piece-tree | 12.48x |
| batch 1k edits, one pass, 10MB | **82.3 (90.6)** | 634 (700) | 460 (628) | 5 195 (5 784) | piece-tree | 5.59x |

## Rust sources corpus

### Rust sources corpus, System allocator (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.3 (0.4) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.3) | 0.4 (0.5) | piece-tree | 2.00x |
| line() random, loaded | **29.0 (37.7)** | 455 (521) | 726 (799) | 652 (714) | piece-tree | 15.69x |
| typing 10k chars in 1MB | **13.1 (13.2)** | 137 (140) | 50.7 (52.7) | 10 014 (10 182) | piece-tree | 3.87x |
| typing 10k, clone per key | **65.8 (83.3)** | 502 (716) | 488 (584) | 13 505 (19 094) | piece-tree | 7.41x |
| line() all, after typing | **5.3 (5.4)** | 172 (178) | 226 (234) | 148 (151) | piece-tree | 27.92x |
| line() 10x50 windows, typed | **5.5 (5.8)** | 179 (184) | 246 (253) | 167 (177) | piece-tree | 30.38x |
| backspace 10k | **17.3 (18.2)** | 192 (199) | 87.4 (89.1) | 11 000 (11 210) | piece-tree | 5.05x |
| offset_to_line random, typed | **13.0 (13.5)** | 101 (104) | 66.6 (67.9) | 43.9 (45.1) | piece-tree | 3.38x |
| paste mid-piece 1k on 10MB | **341 (368)** | 904 (1 077) | 721 (840) | 18 644 (20 590) | piece-tree | 2.12x |
| random edits 1k+1k on 10MB | **320 (348)** | 924 (1 151) | 705 (862) | 18 090 (19 584) | piece-tree | 2.20x |
| line() all, after edits | **14.1 (14.5)** | 184 (185) | 246 (248) | 176 (178) | piece-tree | 12.50x |
| batch 1k edits, one pass, 10MB | **93.9 (98.9)** | 660 (712) | 502 (593) | 5 937 (6 692) | piece-tree | 5.35x |

### Rust sources corpus, mimalloc as global allocator of the whole binary (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.3 (0.4) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.3) | 0.3 (0.4) | piece-tree | 2.00x |
| line() random, loaded | **27.9 (35.6)** | 477 (506) | 749 (802) | 667 (712) | piece-tree | 17.10x |
| typing 10k chars in 1MB | **12.7 (13.3)** | 134 (139) | 50.5 (52.3) | 9 118 (9 523) | piece-tree | 3.98x |
| typing 10k, clone per key | **59.5 (66.4)** | 442 (607) | 263 (500) | 11 640 (15 748) | piece-tree | 4.41x |
| line() all, after typing | **5.3 (5.5)** | 174 (178) | 223 (230) | 149 (152) | piece-tree | 28.06x |
| line() 10x50 windows, typed | **5.5 (5.7)** | 178 (184) | 238 (248) | 167 (175) | piece-tree | 30.40x |
| backspace 10k | **17.1 (17.5)** | 191 (202) | 88.8 (91.5) | 10 087 (10 222) | piece-tree | 5.19x |
| offset_to_line random, typed | **12.7 (13.2)** | 99.7 (101) | 66.5 (67.9) | 40.3 (41.8) | piece-tree | 3.17x |
| paste mid-piece 1k on 10MB | **320 (365)** | 909 (954) | 650 (758) | 17 016 (18 591) | piece-tree | 2.03x |
| random edits 1k+1k on 10MB | **308 (348)** | 907 (1 043) | 681 (751) | 18 067 (19 426) | piece-tree | 2.21x |
| line() all, after edits | **15.1 (15.2)** | 186 (188) | 237 (239) | 176 (180) | piece-tree | 11.68x |
| batch 1k edits, one pass, 10MB | **81.4 (88.8)** | 607 (671) | 468 (566) | 5 329 (6 006) | piece-tree | 5.75x |

## CJK corpus

### CJK corpus, System allocator (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.3 (0.4) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.4) | 0.2 (0.3) | 0.4 (0.6) | piece-tree | 2.00x |
| line() random, loaded | **27.6 (30.0)** | 462 (541) | 715 (819) | 673 (720) | piece-tree | 16.74x |
| typing 10k chars in 1MB | **13.1 (13.3)** | 132 (140) | 48.1 (48.7) | 10 697 (11 007) | piece-tree | 3.67x |
| typing 10k, clone per key | **66.1 (81.4)** | 619 (734) | 470 (485) | 13 988 (19 252) | piece-tree | 7.12x |
| line() all, after typing | **5.3 (5.5)** | 194 (197) | 235 (239) | 184 (187) | piece-tree | 34.77x |
| line() 10x50 windows, typed | **5.6 (5.9)** | 198 (202) | 253 (259) | 202 (212) | piece-tree | 35.39x |
| backspace 10k | **17.1 (17.9)** | 176 (180) | 80.2 (83.0) | 11 625 (11 956) | piece-tree | 4.69x |
| offset_to_line random, typed | **11.9 (12.4)** | 106 (109) | 66.0 (69.5) | 43.3 (44.8) | piece-tree | 3.64x |
| paste mid-piece 1k on 10MB | **326 (342)** | 922 (1 102) | 703 (763) | 18 836 (20 826) | piece-tree | 2.16x |
| random edits 1k+1k on 10MB | **322 (336)** | 853 (1 156) | 670 (782) | 18 713 (19 796) | piece-tree | 2.08x |
| line() all, after edits | **16.4 (16.8)** | 205 (209) | 246 (250) | 216 (217) | piece-tree | 12.51x |
| batch 1k edits, one pass, 10MB | **87.1 (94.4)** | 692 (725) | 522 (544) | 5 851 (6 642) | piece-tree | 6.00x |

### CJK corpus, mimalloc as global allocator of the whole binary (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.3 (0.3) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.2 (0.3) | piece-tree | 2.00x |
| line() random, loaded | **25.4 (34.2)** | 473 (553) | 705 (757) | 615 (675) | piece-tree | 18.63x |
| typing 10k chars in 1MB | **12.8 (13.1)** | 136 (140) | 46.8 (48.1) | 9 563 (9 811) | piece-tree | 3.66x |
| typing 10k, clone per key | **53.1 (63.8)** | 432 (595) | 253 (459) | 12 226 (16 138) | piece-tree | 4.76x |
| line() all, after typing | **5.4 (5.6)** | 196 (198) | 226 (228) | 183 (188) | piece-tree | 33.83x |
| line() 10x50 windows, typed | **5.7 (5.9)** | 199 (211) | 247 (254) | 208 (212) | piece-tree | 34.96x |
| backspace 10k | **17.1 (17.3)** | 179 (185) | 79.5 (81.3) | 10 693 (11 137) | piece-tree | 4.65x |
| offset_to_line random, typed | **11.8 (12.4)** | 106 (108) | 67.2 (68.6) | 38.2 (40.2) | piece-tree | 3.24x |
| paste mid-piece 1k on 10MB | **311 (344)** | 904 (1 010) | 595 (701) | 17 512 (20 898) | piece-tree | 1.91x |
| random edits 1k+1k on 10MB | **305 (316)** | 883 (985) | 605 (679) | 17 676 (19 904) | piece-tree | 1.99x |
| line() all, after edits | **17.7 (18.3)** | 208 (212) | 234 (243) | 213 (216) | piece-tree | 11.72x |
| batch 1k edits, one pass, 10MB | **74.3 (77.3)** | 633 (758) | 467 (506) | 5 095 (5 578) | piece-tree | 6.29x |
