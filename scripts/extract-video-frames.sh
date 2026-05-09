#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage:
  extract-video-frames.sh --input video.mp4 --output frames [options]

Options:
  --input PATH        Input video file. Required.
  --output DIR        Output directory for extracted JPG frames. Required.
  --fps NUMBER        Extract at this frame rate. Default: 12.
  --step NUMBER       Extract every Nth source frame instead of using --fps.
  --quality NUMBER    JPEG qscale quality for ffmpeg, 1-31 lower is better. Default: 3.
  --max-width PX      Resize frames to this maximum width, preserving aspect ratio. Default: 0 for no resize.
  --prefix NAME       Output filename prefix. Default: frame.
  --help              Show this help.

Examples:
  extract-video-frames.sh --input hero.mp4 --output frames --fps 12 --max-width 1440
  extract-video-frames.sh --input hero.mp4 --output frames --step 3 --quality 4
EOF
}

input=""
output=""
fps="12"
step=""
quality="3"
max_width="0"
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
    --fps)
      fps="${2:-}"
      shift 2
      ;;
    --step)
      step="${2:-}"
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

if [[ ! -f "$input" ]]; then
  echo "Input video not found: $input" >&2
  exit 1
fi

if ! command -v ffmpeg >/dev/null 2>&1; then
  echo "ffmpeg is required but was not found on PATH." >&2
  exit 1
fi

if [[ -n "$step" && ! "$step" =~ ^[0-9]+$ ]]; then
  echo "--step must be a positive integer." >&2
  exit 2
fi

if [[ -n "$step" && "$step" -lt 1 ]]; then
  echo "--step must be at least 1." >&2
  exit 2
fi

if [[ ! "$quality" =~ ^[0-9]+$ || "$quality" -lt 1 || "$quality" -gt 31 ]]; then
  echo "--quality must be an integer from 1 to 31." >&2
  exit 2
fi

if [[ ! "$max_width" =~ ^[0-9]+$ ]]; then
  echo "--max-width must be a non-negative integer." >&2
  exit 2
fi

mkdir -p "$output"

filters=()
if [[ -n "$step" ]]; then
  filters+=("select=not(mod(n\\,$step))")
else
  filters+=("fps=$fps")
fi

if [[ "$max_width" -gt 0 ]]; then
  filters+=("scale='min($max_width\\,iw)':-2")
fi

filter_arg=""
if [[ ${#filters[@]} -gt 0 ]]; then
  IFS=","
  filter_arg="${filters[*]}"
  unset IFS
fi

ffmpeg_args=(-hide_banner -loglevel error -y -i "$input")
if [[ -n "$filter_arg" ]]; then
  ffmpeg_args+=(-vf "$filter_arg")
fi
ffmpeg_args+=(-q:v "$quality" "$output/${prefix}_%05d.jpg")

ffmpeg "${ffmpeg_args[@]}"

frame_count=$(find "$output" -type f -name "${prefix}_*.jpg" | wc -l | tr -d ' ')
echo "Extracted $frame_count JPG frames to $output"
