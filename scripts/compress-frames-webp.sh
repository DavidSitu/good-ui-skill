#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage:
  compress-frames-webp.sh --input frames --output frames-webp [options]

Options:
  --input DIR         Input directory containing extracted frames. Required.
  --output DIR        Output directory for compressed WebP frames. Required.
  --pattern GLOB      Input filename glob for find -name. Default: *.jpg.
  --quality NUMBER    WebP quality, 0-100. Default: 78.
  --max-width PX      Resize frames to this maximum width if wider. Default: 0 for no resize.
  --step NUMBER       Compress every Nth matched frame. Default: 1.
  --prefix NAME       Output filename prefix. Default: frame.
  --help              Show this help.

Examples:
  compress-frames-webp.sh --input frames --output frames-webp --quality 78 --max-width 1440
  compress-frames-webp.sh --input frames --output frames-webp --pattern '*.png' --step 2
EOF
}

input=""
output=""
pattern="*.jpg"
quality="78"
max_width="0"
step="1"
prefix="frame"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --input)
      input="${2:-}"
      shift 2
      ;;
    --output)
      output="${2:-}"
      shift 2
      ;;
    --pattern)
      pattern="${2:-}"
      shift 2
      ;;
    --quality)
      quality="${2:-}"
      shift 2
      ;;
    --max-width)
      max_width="${2:-}"
      shift 2
      ;;
    --step)
      step="${2:-}"
      shift 2
      ;;
    --prefix)
      prefix="${2:-}"
      shift 2
      ;;
    --help|-h)
      usage
      exit 0
      ;;
    *)
      echo "Unknown argument: $1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

if [[ -z "$input" || -z "$output" ]]; then
  echo "--input and --output are required." >&2
  usage >&2
  exit 2
fi

if [[ ! -d "$input" ]]; then
  echo "Input directory not found: $input" >&2
  exit 1
fi

if ! command -v cwebp >/dev/null 2>&1; then
  echo "cwebp is required but was not found on PATH." >&2
  exit 1
fi

if [[ ! "$quality" =~ ^[0-9]+$ || "$quality" -lt 0 || "$quality" -gt 100 ]]; then
  echo "--quality must be an integer from 0 to 100." >&2
  exit 2
fi

if [[ ! "$max_width" =~ ^[0-9]+$ ]]; then
  echo "--max-width must be a non-negative integer." >&2
  exit 2
fi

if [[ ! "$step" =~ ^[0-9]+$ || "$step" -lt 1 ]]; then
  echo "--step must be a positive integer." >&2
  exit 2
fi

if [[ "$max_width" -gt 0 ]] && ! command -v ffprobe >/dev/null 2>&1; then
  echo "ffprobe is required for --max-width resizing but was not found on PATH." >&2
  exit 1
fi

mkdir -p "$output"

index=0
written=0

while IFS= read -r file; do
  index=$((index + 1))
  if (( (index - 1) % step != 0 )); then
    continue
  fi

  output_file="$output/${prefix}_$(printf '%05d' "$written").webp"
  cwebp_args=(-quiet -q "$quality")

  if [[ "$max_width" -gt 0 ]]; then
    width=$(ffprobe -v error -select_streams v:0 -show_entries stream=width -of csv=p=0 "$file" || true)
    if [[ "$width" =~ ^[0-9]+$ && "$width" -gt "$max_width" ]]; then
      cwebp_args+=(-resize "$max_width" 0)
    fi
  fi

  cwebp "${cwebp_args[@]}" "$file" -o "$output_file"
  written=$((written + 1))
done < <(find "$input" -type f -name "$pattern" | sort)

echo "Compressed $written WebP frames to $output"
