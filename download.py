import os
import sys
from yt_dlp import YoutubeDL


def download_media(video_url, output_dir="output", output_format="mp3"):
    """
    Download media from a YouTube URL.
    Defaults to MP4; pass a different format (e.g., mp3, webm) to override.
    """
    os.makedirs(output_dir, exist_ok=True)

    # Prefer best video+audio in the requested container; fall back to best available.
    ydl_opts = {
        "format": f"bestvideo[ext={output_format}]+bestaudio/best[ext={output_format}]/best",
        "merge_output_format": output_format,
        "outtmpl": os.path.join(output_dir, "%(title)s.%(ext)s"),
    }

    with YoutubeDL(ydl_opts) as ydl:
        ydl.download([video_url])


if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: python download.py <YouTube_URL> [format]")
        sys.exit(1)

    video_url = sys.argv[1]
    requested_format = sys.argv[2] if len(sys.argv) > 2 else "mp4"

    download_media(video_url, output_format=requested_format)
