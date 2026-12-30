@echo off
setlocal
set "T=%~dp0tools"
set "TAR=%SystemRoot%\System32\tar.exe"
set "GH=https://github.com"
if not exist "%T%" mkdir "%T%"

rem First run only: fetch portable tools into the tools folder. Nothing gets installed.
if not exist "%T%\yt-dlp.exe" (
  curl -L --fail -o "%T%\yt.tmp" %GH%/yt-dlp/yt-dlp/releases/latest/download/yt-dlp.exe || goto fail
  move /y "%T%\yt.tmp" "%T%\yt-dlp.exe" >nul
)
if not exist "%T%\deno.exe" (
  curl -L --fail -o "%T%\deno.zip" %GH%/denoland/deno/releases/latest/download/deno-x86_64-pc-windows-msvc.zip || goto fail
  "%TAR%" -xf "%T%\deno.zip" -C "%T%" || goto fail
)
if not exist "%T%\ffprobe.exe" (
  curl -L --fail -o "%T%\ff.zip" %GH%/yt-dlp/FFmpeg-Builds/releases/download/latest/ffmpeg-master-latest-win64-gpl.zip || goto fail
  "%TAR%" -xf "%T%\ff.zip" -C "%T%" --strip-components=2 "*/bin/ffmpeg.exe" "*/bin/ffprobe.exe" || goto fail
)
del "%T%\*.zip" 2>nul

rem YouTube changes often, so keep the downloader current.
"%T%\yt-dlp.exe" -U

set "URL=%~1"
if not defined URL set /p "URL=Paste a YouTube video or playlist link: "
if not defined URL goto fail

"%T%\yt-dlp.exe" --ffmpeg-location "%T%" --js-runtimes "deno:%T%\deno.exe" --no-playlist ^
  -x --audio-format wav ^
  --parse-metadata "%%(artist,creator,uploader)s:%%(meta_artist)s" --embed-metadata ^
  --write-thumbnail --convert-thumbnails jpg ^
  --windows-filenames --trim-filenames 150 ^
  -P "%USERPROFILE%\Music\ytwav" -o "%%(artist,creator,uploader)s - %%(title)s.%%(ext)s" ^
  -- "%URL%"
if errorlevel 1 goto fail
echo Done. Files are in %USERPROFILE%\Music\ytwav
pause
exit /b 0

:fail
echo Something failed. Read the message above.
pause
exit /b 1
