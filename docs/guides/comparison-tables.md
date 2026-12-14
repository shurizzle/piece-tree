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
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.3) | 0.4 (0.5) | piece-tree | 2.00x |
| line() random, loaded | **31.3 (40.0)** | 481 (506) | 770 (791) | 713 (743) | piece-tree | 15.38x |
| typing 10k chars in 1MB | **12.6 (13.5)** | 133 (138) | 47.0 (47.9) | 11 567 (11 809) | piece-tree | 3.73x |
| typing 10k, clone per key | **67.2 (84.4)** | 693 (723) | 429 (482) | 16 037 (19 831) | piece-tree | 6.38x |
| line() all, after typing | **5.2 (5.5)** | 187 (192) | 226 (228) | 168 (173) | piece-tree | 32.23x |
| line() 10x50 windows, typed | **5.7 (5.9)** | 198 (205) | 241 (244) | 191 (199) | piece-tree | 33.51x |
| backspace 10k | **17.4 (18.1)** | 180 (188) | 74.0 (76.2) | 12 440 (12 868) | piece-tree | 4.25x |
| offset_to_line random, typed | **12.7 (13.5)** | 110 (112) | 65.2 (65.9) | 41.4 (42.6) | piece-tree | 3.26x |
| paste mid-piece 1k on 10MB | **388 (470)** | 1 036 (1 132) | 626 (775) | 19 260 (20 901) | piece-tree | 1.62x |
| random edits 1k+1k on 10MB | **359 (375)** | 1 045 (1 332) | 680 (758) | 19 169 (20 138) | piece-tree | 1.90x |
| line() all, after edits | **14.5 (15.0)** | 194 (198) | 249 (250) | 194 (196) | piece-tree | 13.39x |
| batch 1k edits, one pass, 10MB | **93.9 (98.9)** | 677 (723) | 501 (521) | 6 011 (6 675) | piece-tree | 5.34x |

### Synthetic corpus, mimalloc as global allocator of the whole binary (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.2 (0.3) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.4) | 0.2 (0.2) | 0.2 (0.3) | piece-tree | 2.00x |
| line() random, loaded | **29.6 (31.1)** | 507 (528) | 746 (780) | 663 (693) | piece-tree | 17.13x |
| typing 10k chars in 1MB | **12.4 (12.4)** | 134 (136) | 46.8 (47.5) | 10 594 (10 824) | piece-tree | 3.77x |
| typing 10k, clone per key | **44.0 (61.3)** | 462 (628) | 268 (480) | 13 287 (18 641) | piece-tree | 6.09x |
| line() all, after typing | **5.2 (5.3)** | 190 (194) | 216 (221) | 168 (170) | piece-tree | 32.38x |
| line() 10x50 windows, typed | **5.5 (5.7)** | 197 (207) | 238 (243) | 190 (194) | piece-tree | 34.56x |
| backspace 10k | **16.7 (17.2)** | 180 (191) | 74.0 (76.4) | 11 680 (11 984) | piece-tree | 4.43x |
| offset_to_line random, typed | **12.3 (12.6)** | 112 (117) | 65.9 (68.6) | 38.4 (39.3) | piece-tree | 3.12x |
| paste mid-piece 1k on 10MB | **308 (366)** | 990 (1 185) | 598 (716) | 17 986 (19 159) | piece-tree | 1.94x |
| random edits 1k+1k on 10MB | **298 (326)** | 966 (1 184) | 675 (751) | 18 299 (19 432) | piece-tree | 2.27x |
| line() all, after edits | **15.6 (15.7)** | 196 (201) | 239 (242) | 194 (197) | piece-tree | 12.44x |
| batch 1k edits, one pass, 10MB | **76.9 (85.5)** | 601 (696) | 458 (498) | 5 169 (5 790) | piece-tree | 5.96x |

## Rust sources corpus

### Rust sources corpus, System allocator (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.3 (0.3) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.3) | 0.4 (0.4) | piece-tree | 2.00x |
| line() random, loaded | **29.9 (32.9)** | 478 (500) | 746 (779) | 700 (719) | piece-tree | 15.98x |
| typing 10k chars in 1MB | **12.4 (13.9)** | 131 (134) | 49.7 (52.1) | 9 780 (10 068) | piece-tree | 4.01x |
| typing 10k, clone per key | **62.6 (80.7)** | 704 (748) | 426 (528) | 13 991 (22 509) | piece-tree | 6.81x |
| line() all, after typing | **5.1 (5.3)** | 167 (172) | 221 (227) | 145 (148) | piece-tree | 28.41x |
| line() 10x50 windows, typed | **5.4 (5.6)** | 170 (174) | 239 (248) | 168 (172) | piece-tree | 31.02x |
| backspace 10k | **16.8 (17.1)** | 185 (190) | 87.2 (88.0) | 10 754 (11 025) | piece-tree | 5.19x |
| offset_to_line random, typed | **12.5 (12.9)** | 96.6 (97.6) | 64.2 (65.8) | 43.3 (44.6) | piece-tree | 3.46x |
| paste mid-piece 1k on 10MB | **330 (359)** | 905 (990) | 600 (664) | 19 306 (20 815) | piece-tree | 1.82x |
| random edits 1k+1k on 10MB | **336 (394)** | 852 (1 013) | 589 (796) | 19 498 (20 574) | piece-tree | 1.76x |
| line() all, after edits | **13.8 (13.9)** | 179 (183) | 240 (243) | 173 (175) | piece-tree | 12.54x |
| batch 1k edits, one pass, 10MB | **92.3 (97.8)** | 639 (750) | 482 (522) | 5 760 (6 583) | piece-tree | 5.22x |

### Rust sources corpus, mimalloc as global allocator of the whole binary (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.2 (0.4) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.4) | 0.2 (0.3) | 0.2 (0.3) | piece-tree | 2.00x |
| line() random, loaded | **28.4 (33.7)** | 435 (508) | 712 (762) | 637 (673) | piece-tree | 15.32x |
| typing 10k chars in 1MB | **12.4 (12.6)** | 132 (134) | 48.8 (49.2) | 8 924 (9 216) | piece-tree | 3.94x |
| typing 10k, clone per key | **56.6 (61.3)** | 468 (602) | 265 (490) | 11 679 (14 469) | piece-tree | 4.69x |
| line() all, after typing | **5.1 (5.3)** | 169 (172) | 211 (215) | 144 (148) | piece-tree | 28.27x |
| line() 10x50 windows, typed | **5.4 (5.5)** | 174 (179) | 230 (237) | 165 (172) | piece-tree | 30.48x |
| backspace 10k | **17.1 (18.0)** | 187 (188) | 85.4 (86.2) | 9 873 (10 338) | piece-tree | 4.99x |
| offset_to_line random, typed | **12.5 (12.8)** | 97.5 (101) | 63.7 (66.3) | 38.8 (39.6) | piece-tree | 3.10x |
| paste mid-piece 1k on 10MB | **309 (321)** | 887 (1 073) | 674 (797) | 18 040 (19 400) | piece-tree | 2.18x |
| random edits 1k+1k on 10MB | **304 (316)** | 924 (1 046) | 629 (677) | 18 923 (19 753) | piece-tree | 2.07x |
| line() all, after edits | **14.8 (14.9)** | 179 (183) | 230 (232) | 172 (173) | piece-tree | 11.62x |
| batch 1k edits, one pass, 10MB | **79.8 (90.3)** | 591 (835) | 445 (477) | 5 494 (5 951) | piece-tree | 5.58x |

## CJK corpus

### CJK corpus, System allocator (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.3 (0.3) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.3) | 0.4 (0.5) | piece-tree | 2.00x |
| line() random, loaded | **28.1 (31.9)** | 463 (509) | 748 (796) | 720 (740) | piece-tree | 16.47x |
| typing 10k chars in 1MB | **12.4 (13.4)** | 130 (135) | 45.6 (47.2) | 10 403 (10 722) | piece-tree | 3.68x |
| typing 10k, clone per key | **64.7 (77.6)** | 443 (693) | 402 (484) | 14 512 (16 653) | piece-tree | 6.21x |
| line() all, after typing | **5.2 (5.3)** | 189 (191) | 229 (234) | 178 (181) | piece-tree | 34.21x |
| line() 10x50 windows, typed | **5.6 (5.6)** | 192 (202) | 246 (258) | 201 (207) | piece-tree | 34.29x |
| backspace 10k | **16.8 (17.7)** | 173 (181) | 77.2 (79.7) | 11 239 (11 418) | piece-tree | 4.60x |
| offset_to_line random, typed | **11.6 (11.9)** | 102 (106) | 65.0 (67.9) | 41.3 (43.2) | piece-tree | 3.56x |
| paste mid-piece 1k on 10MB | **324 (404)** | 922 (1 160) | 636 (742) | 19 041 (20 952) | piece-tree | 1.96x |
| random edits 1k+1k on 10MB | **303 (350)** | 862 (1 128) | 649 (846) | 19 558 (19 994) | piece-tree | 2.14x |
| line() all, after edits | **16.2 (16.4)** | 202 (203) | 241 (243) | 210 (211) | piece-tree | 12.44x |
| batch 1k edits, one pass, 10MB | **84.6 (91.5)** | 667 (764) | 498 (545) | 6 261 (6 666) | piece-tree | 5.88x |

### CJK corpus, mimalloc as global allocator of the whole binary (3 runs)

| scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | best | lead |
|---|---:|---:|---:|---:|---|---:|
| load 50MB from &str (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.2 (0.3) | piece-tree | 2.00x |
| load 50MB from String (per byte) | **0.1 (0.1)** | 0.3 (0.3) | 0.2 (0.2) | 0.2 (0.4) | piece-tree | 2.00x |
| line() random, loaded | **28.7 (34.9)** | 487 (544) | 755 (774) | 672 (702) | piece-tree | 16.97x |
| typing 10k chars in 1MB | **12.4 (12.9)** | 130 (138) | 45.2 (47.0) | 9 395 (9 640) | piece-tree | 3.65x |
| typing 10k, clone per key | **50.1 (64.8)** | 422 (578) | 257 (460) | 11 936 (14 803) | piece-tree | 5.12x |
| line() all, after typing | **5.4 (5.5)** | 192 (200) | 220 (224) | 178 (183) | piece-tree | 33.02x |
| line() 10x50 windows, typed | **5.6 (5.8)** | 197 (205) | 242 (245) | 202 (209) | piece-tree | 35.16x |
| backspace 10k | **17.2 (18.1)** | 172 (176) | 77.1 (77.4) | 10 342 (10 798) | piece-tree | 4.48x |
| offset_to_line random, typed | **11.6 (12.0)** | 102 (104) | 65.2 (66.1) | 38.2 (39.2) | piece-tree | 3.29x |
| paste mid-piece 1k on 10MB | **301 (313)** | 880 (1 009) | 619 (656) | 18 674 (19 572) | piece-tree | 2.05x |
| random edits 1k+1k on 10MB | **308 (366)** | 862 (1 114) | 684 (739) | 19 067 (20 214) | piece-tree | 2.22x |
| line() all, after edits | **17.4 (17.7)** | 204 (208) | 232 (234) | 208 (209) | piece-tree | 11.75x |
| batch 1k edits, one pass, 10MB | **71.3 (73.6)** | 614 (732) | 473 (564) | 5 225 (6 013) | piece-tree | 6.63x |
