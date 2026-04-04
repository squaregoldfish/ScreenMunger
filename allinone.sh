#!/bin/bash

source venv/bin/activate
#yt-dlp --cookies-from-browser firefox --retries infinite -S "height:720" -o tmp_vid $1
yt-dlp --cookies-from-browser firefox --retries infinite --js-runtimes node --remote-components ejs:github --extractor-args "youtube:player-client=default,mweb" --concurrent-fragments 6 -f "bestvideo[height=720][fps<=30]+bestaudio/best[height<=720][fps<=30]/best" -o tmp_vid $1
pipenv run python frame_munger.py tmp_vid.* && rm tmp_vid.*

