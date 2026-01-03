# Audio Downloader 🎵

A simple Python script to download the **best audio track (WebM/Opus)** from YouTube videos (or playlists) into an `/output` folder using [yt-dlp](https://github.com/yt-dlp/yt-dlp).


## 📦 Requirements

- Python 3.8+
- [yt-dlp](https://github.com/yt-dlp/yt-dlp)  
  Install with:
  ```bash
  pip install yt-dlp
ffmpeg (optional, only needed if you want to convert formats later)

🚀 Usage
Clone or download this repository.

Make sure dependencies are installed.

Run the script with a YouTube link:


python download.py "https://www.youtube.com/watch?v=VIDEO_ID"
python download.py "https://www.youtube.com/watch?v=VIDEO_ID" mp3   # optional format override (default is mp4)
## ⚠️ Windows Users
If the YouTube link contains & (common in playlist links), wrap the URL in quotes:


python download.py "https://www.youtube.com/watch?v=9jdBaSlldgw&list=PLVQVF5M5SY_zMHAE1_G6ZTuz4W9A0FvqX"

## 📂 Output
Downloaded audio files will be saved in the output/ folder, with filenames based on the video title:

/output
  ├── Example Video.webm
  ├── Another Track.webm


## 🎵 Notes
By default, the script downloads the highest quality WebM audio (usually Opus codec).

If you want MP3 instead, update download.py with this postprocessor:

python
Copy code
'postprocessors': [{
    'key': 'FFmpegExtractAudio',
    'preferredcodec': 'mp3',
    'preferredquality': '192',
}],
The script works with both single videos and playlists.

## 📝 Example
Download a single video:

python download.py "https://www.youtube.com/watch?v=dQw4w9WgXcQ"
Download an entire playlist:

python download.py "https://www.youtube.com/playlist?list=PLVQVF5M5SY_zMHAE1_G6ZTuz4W9A0FvqX"


## ⚖️ Disclaimer
This script is for personal use only. Please respect YouTube’s Terms of Service and only download content you have the right to use.
