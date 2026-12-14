# Cross-library comparison tables

**Regenerate with every performance-relevant change** (rule in AGENTS.md): in the harness repository `piece-tree-bench`, `PIECE_TREE_PATH=<checkout>/crates/piece-tree tools/run.sh <dir>` with nothing else running (~25 minutes), then `python3 -I tools/tables.py <dir> <path of this file>`.

The full results of the last cross-library run, one section per corpus, for every library and both allocators. Nothing here is a claim by itself: the reading, the noise and the history are in [benchmarks.md](benchmarks.md).

**What was run**: the harness `piece-tree-bench` (a separate repository, not part of this workspace; four libraries in one binary, fat LTO, `codegen-units = 1`): piece-tree (this tree, with `Text::insert_mut` for the typing row, D19), ropey 1.6.1, ropey 2.0.0-beta.1, and Zed's `Rope` on `sum_tree` (`77228009dd267dcf8ab9a20eef5802b2a8ea4afa`). Apple M1 Pro, macOS, 3 runs per corpus and allocator, alternating the system-allocator and the mimalloc build. Each cell is **ns/op, the minimum over the 3 runs of each run's minimum of 7**, followed by the median over the 3 runs of each run's median in parentheses; bold marks the best library of the row (ties within the printed digit are both bold). "lead" is the second best over the best. Per-corpus texts: `synthetic` (generated source-like lines), `rust` (~64 MB of Rust sources from the cargo registry, wrapped when shorter than requested), `cjk` (CJK-heavy synthetic).

Reading hints (from the noise section of benchmarks.md): reads and loads repeat within a few percent; the edit rows (typing with clone per key, paste, random edits, batch) can differ 10-20% between runs of the same binary, and 5-10% between two builds of the same code. Differences under ~10% are not established.

## Synthetic corpus

### Synthetic corpus, System allocator (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.4) | 0.2 (0.2) | 0.3 (0.5) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.4) | 0.2 (0.3) | 0.4 (0.5) | piece-tree | 2.00x |
| line() random, loaded | **30.4 (34.3)** | 465 (520) | 769 (805) | 717 (765) | piece-tree | 15.29x |
| typing 10k chars in 1MB | **12.9 (13.4)** | 135 (137) | 50.5 (51.2) | 11 680 (12 300) | piece-tree | 3.91x |
| typing 10k, clone per key | **69.1 (83.2)** | 463 (652) | 478 (501) | 16 251 (24 017) | piece-tree | 6.69x |
| line() all, after typing | **5.3 (5.5)** | 192 (196) | 233 (238) | 172 (178) | piece-tree | 32.51x |
| line() 10x50 windows, typed | **5.8 (6.0)** | 198 (203) | 247 (253) | 198 (202) | piece-tree | 34.21x |
| backspace 10k | **17.9 (18.6)** | 184 (192) | 75.5 (80.4) | 12 626 (13 282) | piece-tree | 4.22x |
| offset_to_line random, typed | **12.7 (13.5)** | 113 (115) | 66.2 (68.3) | 42.9 (45.3) | piece-tree | 3.38x |
| paste mid-piece 1k on 10MB | **355 (389)** | 1 066 (1 116) | 690 (744) | 18 293 (19 598) | piece-tree | 1.94x |
| random edits 1k+1k on 10MB | **320 (371)** | 916 (1 071) | 657 (815) | 18 806 (20 195) | piece-tree | 2.05x |
| line() all, after edits | **14.8 (15.2)** | 199 (202) | 258 (260) | 201 (205) | piece-tree | 13.47x |
| batch 1k edits, one pass, 10MB | **95.1 (99.8)** | 707 (769) | 506 (529) | 6 409 (7 047) | piece-tree | 5.32x |

### Synthetic corpus, mimalloc as global allocator of the whole binary (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.4) | 0.2 (0.2) | 0.2 (0.3) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.4) | 0.2 (0.3) | 0.3 (0.4) | piece-tree | 2.00x |
| line() random, loaded | **31.2 (39.2)** | 487 (509) | 734 (805) | 660 (708) | piece-tree | 15.62x |
| typing 10k chars in 1MB | **12.8 (13.7)** | 137 (149) | 48.0 (50.2) | 10 725 (10 983) | piece-tree | 3.75x |
| typing 10k, clone per key | **50.0 (73.5)** | 497 (643) | 264 (474) | 13 361 (19 008) | piece-tree | 5.29x |
| line() all, after typing | **5.4 (5.9)** | 196 (200) | 222 (225) | 172 (176) | piece-tree | 31.83x |
| line() 10x50 windows, typed | **5.7 (5.9)** | 205 (211) | 244 (251) | 196 (200) | piece-tree | 34.46x |
| backspace 10k | **18.0 (18.4)** | 182 (194) | 77.1 (79.8) | 11 788 (12 322) | piece-tree | 4.28x |
| offset_to_line random, typed | **12.6 (13.6)** | 116 (117) | 67.8 (69.2) | 38.8 (39.9) | piece-tree | 3.08x |
| paste mid-piece 1k on 10MB | **325 (359)** | 970 (1 104) | 678 (801) | 17 563 (18 997) | piece-tree | 2.09x |
| random edits 1k+1k on 10MB | **307 (333)** | 949 (1 072) | 647 (787) | 17 608 (19 681) | piece-tree | 2.11x |
| line() all, after edits | **15.9 (16.3)** | 203 (204) | 246 (247) | 200 (201) | piece-tree | 12.58x |
| batch 1k edits, one pass, 10MB | **79.4 (87.3)** | 627 (648) | 469 (483) | 5 531 (5 912) | piece-tree | 5.91x |

## Rust sources corpus

### Rust sources corpus, System allocator (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.3 (0.4) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.4) | 0.2 (0.3) | 0.4 (0.6) | piece-tree | 2.00x |
| line() random, loaded | **31.0 (34.9)** | 478 (532) | 758 (784) | 707 (734) | piece-tree | 15.42x |
| typing 10k chars in 1MB | **12.7 (13.0)** | 135 (139) | 50.2 (52.5) | 9 940 (10 180) | piece-tree | 3.95x |
| typing 10k, clone per key | **64.7 (82.8)** | 497 (650) | 479 (518) | 14 055 (26 315) | piece-tree | 7.40x |
| line() all, after typing | **5.2 (5.4)** | 173 (174) | 229 (232) | 149 (152) | piece-tree | 28.69x |
| line() 10x50 windows, typed | **5.7 (5.8)** | 176 (183) | 245 (251) | 167 (177) | piece-tree | 29.30x |
| backspace 10k | **17.4 (17.9)** | 192 (199) | 88.1 (91.0) | 10 958 (11 511) | piece-tree | 5.06x |
| offset_to_line random, typed | **12.8 (13.1)** | 99.7 (103) | 65.7 (67.3) | 43.6 (46.6) | piece-tree | 3.41x |
| paste mid-piece 1k on 10MB | **335 (370)** | 946 (1 187) | 692 (743) | 19 355 (21 221) | piece-tree | 2.07x |
| random edits 1k+1k on 10MB | **328 (379)** | 924 (1 035) | 594 (757) | 19 388 (20 618) | piece-tree | 1.81x |
| line() all, after edits | **14.1 (14.5)** | 184 (185) | 248 (249) | 178 (180) | piece-tree | 12.65x |
| batch 1k edits, one pass, 10MB | **95.7 (99.2)** | 653 (677) | 504 (533) | 6 192 (6 928) | piece-tree | 5.27x |

### Rust sources corpus, mimalloc as global allocator of the whole binary (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.3 (0.3) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.3) | 0.3 (0.4) | piece-tree | 2.00x |
| line() random, loaded | **32.7 (40.7)** | 480 (511) | 732 (755) | 650 (702) | piece-tree | 14.69x |
| typing 10k chars in 1MB | **12.9 (13.2)** | 134 (140) | 50.0 (50.7) | 9 153 (9 366) | piece-tree | 3.88x |
| typing 10k, clone per key | **52.5 (66.4)** | 447 (626) | 260 (473) | 12 123 (17 545) | piece-tree | 4.96x |
| line() all, after typing | **5.4 (5.5)** | 174 (178) | 219 (221) | 148 (154) | piece-tree | 27.43x |
| line() 10x50 windows, typed | **5.5 (5.7)** | 178 (182) | 242 (247) | 170 (175) | piece-tree | 30.96x |
| backspace 10k | **17.1 (17.9)** | 193 (196) | 87.1 (91.2) | 10 147 (10 708) | piece-tree | 5.09x |
| offset_to_line random, typed | **12.7 (13.2)** | 99.7 (102) | 65.1 (67.6) | 40.1 (41.5) | piece-tree | 3.16x |
| paste mid-piece 1k on 10MB | **337 (359)** | 901 (1 080) | 620 (714) | 17 439 (18 747) | piece-tree | 1.84x |
| random edits 1k+1k on 10MB | **310 (331)** | 867 (1 011) | 639 (731) | 18 148 (19 666) | piece-tree | 2.06x |
| line() all, after edits | **15.2 (15.6)** | 186 (187) | 236 (239) | 177 (179) | piece-tree | 11.67x |
| batch 1k edits, one pass, 10MB | **85.0 (91.5)** | 592 (665) | 472 (501) | 5 395 (5 675) | piece-tree | 5.55x |

## CJK corpus

### CJK corpus, System allocator (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.4 (0.5) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.3) | 0.4 (0.5) | piece-tree | 2.00x |
| line() random, loaded | **28.0 (31.4)** | 496 (540) | 763 (802) | 710 (764) | piece-tree | 17.71x |
| typing 10k chars in 1MB | **12.6 (13.0)** | 134 (139) | 46.6 (47.6) | 10 636 (11 019) | piece-tree | 3.70x |
| typing 10k, clone per key | **65.8 (81.6)** | 600 (664) | 502 (588) | 14 692 (23 278) | piece-tree | 7.63x |
| line() all, after typing | **5.4 (5.6)** | 193 (197) | 235 (242) | 183 (189) | piece-tree | 33.89x |
| line() 10x50 windows, typed | **5.7 (6.0)** | 196 (201) | 251 (258) | 200 (222) | piece-tree | 34.39x |
| backspace 10k | **17.3 (18.3)** | 175 (185) | 82.0 (82.5) | 11 590 (12 182) | piece-tree | 4.74x |
| offset_to_line random, typed | **12.1 (12.5)** | 105 (107) | 66.6 (68.0) | 42.8 (44.4) | piece-tree | 3.54x |
| paste mid-piece 1k on 10MB | **345 (363)** | 926 (1 203) | 730 (814) | 19 046 (21 797) | piece-tree | 2.12x |
| random edits 1k+1k on 10MB | **317 (351)** | 952 (1 172) | 730 (792) | 18 925 (19 645) | piece-tree | 2.30x |
| line() all, after edits | **16.1 (16.5)** | 206 (208) | 248 (250) | 216 (220) | piece-tree | 12.83x |
| batch 1k edits, one pass, 10MB | **87.6 (92.7)** | 687 (782) | 516 (547) | 6 165 (6 606) | piece-tree | 5.89x |

### CJK corpus, mimalloc as global allocator of the whole binary (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.2 (0.4) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.2 (0.4) | piece-tree | 2.00x |
| line() random, loaded | **26.7 (29.4)** | 513 (530) | 748 (783) | 674 (720) | piece-tree | 19.21x |
| typing 10k chars in 1MB | **12.6 (12.8)** | 135 (139) | 45.9 (47.1) | 9 545 (9 853) | piece-tree | 3.64x |
| typing 10k, clone per key | **50.9 (63.6)** | 415 (591) | 263 (474) | 12 497 (16 690) | piece-tree | 5.17x |
| line() all, after typing | **5.4 (5.5)** | 197 (200) | 228 (233) | 182 (187) | piece-tree | 33.72x |
| line() 10x50 windows, typed | **5.6 (5.7)** | 200 (203) | 245 (252) | 205 (214) | piece-tree | 35.70x |
| backspace 10k | **17.1 (17.6)** | 176 (180) | 78.6 (82.0) | 10 595 (11 190) | piece-tree | 4.60x |
| offset_to_line random, typed | **11.8 (12.5)** | 105 (107) | 66.5 (68.6) | 38.2 (39.5) | piece-tree | 3.24x |
| paste mid-piece 1k on 10MB | **315 (349)** | 972 (1 018) | 643 (697) | 17 566 (19 316) | piece-tree | 2.04x |
| random edits 1k+1k on 10MB | **309 (348)** | 900 (1 056) | 628 (726) | 18 194 (19 320) | piece-tree | 2.03x |
| line() all, after edits | **17.8 (18.2)** | 209 (210) | 238 (239) | 214 (216) | piece-tree | 11.75x |
| batch 1k edits, one pass, 10MB | **74.0 (76.8)** | 634 (780) | 471 (562) | 5 323 (5 887) | piece-tree | 6.37x |
