//! Shared helpers for Rust solutions, mirroring utils/input.go.

use std::fs;

/// Reads a file and returns all lines.
pub fn read_lines(path: &str) -> Vec<String> {
    let text = fs::read_to_string(path).unwrap_or_else(|e| panic!("read {path}: {e}"));
    text.lines().map(String::from).collect()
}

/// Parses a string as an integer, panicking on error.
pub fn atoi(s: &str) -> i64 {
    s.trim()
        .parse()
        .unwrap_or_else(|e| panic!("atoi {s:?}: {e}"))
}

/// Parses comma-separated values from a string.
pub fn parse_csv(s: &str) -> Vec<&str> {
    s.split(',').map(str::trim).collect()
}

/// Parses a range string like "1-10" into two integers.
pub fn parse_range(r: &str) -> (i64, i64) {
    let (l, h) = r
        .split_once('-')
        .unwrap_or_else(|| panic!("invalid range {r:?}"));
    (atoi(l), atoi(h))
}

/// Counts the number of digits in an integer.
pub fn count_digits(n: i64) -> usize {
    n.to_string().len()
}

/// Reads a grid of bytes from a file, ensuring all rows have the same length.
pub fn read_grid(path: &str) -> Vec<Vec<u8>> {
    let lines = read_lines(path);
    let width = lines.first().unwrap_or_else(|| panic!("empty file {path}")).len();
    lines
        .into_iter()
        .enumerate()
        .map(|(i, line)| {
            assert_eq!(
                line.len(),
                width,
                "bad grid (line {i} has length {}, expected {width})",
                line.len()
            );
            line.into_bytes()
        })
        .collect()
}
