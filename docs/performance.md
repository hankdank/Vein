# Performance

## Vein 0.4.1

The portable Windows x64 executable is **640,000 bytes** (640 KB or 625 KiB), including its icons. The download is compressed.

| Launch with a 100 MB file | Time |
| --- | ---: |
| Median of 11 runs | **97.53 ms** |
| Fastest | 92.90 ms |
| Slowest | 100.65 ms |

These are warm-cache measurements from a single Windows environment. Storage speed, background activity, security scanning and hardware all affect the result. The test measures when the window responds to a message. First visible paint and keyboard-to-screen latency are separate measurements.

### Method

1. Write a UTF-8 file named `million.txt` containing 1,000,000 repetitions of 99 ASCII `#` characters and one LF. This produces exactly 100,000,000 bytes.
2. Use a fresh Vein preferences directory. Run once to warm the cache and discard that result.
3. Start a high-resolution timer immediately before creating a new Vein process with the file path as its argument.
4. Poll for the process's `VeinBlood` window until its title contains the filename. Send `WM_NULL` using `SendMessageTimeoutW` and stop the timer when the window replies.
5. Close the window without editing, wait for the process to exit and repeat for 11 timed launches.

Raw milliseconds, in order

```text
99.24  97.53  100.65  97.47  100.35  93.64  92.90  99.12  97.79  97.22  97.12
```

## In-memory benchmarks

Run `.\build.ps1 -Benchmark` from the repository root. [The benchmark source](../app/checks.blood) measures creating 200 small documents, switching tab state and checking contents, indexing a synthetic 100 MB buffer, then seeking and making 1,000 adjacent edits. These operations exclude file reads and window painting. They answer different questions from the launch test.
