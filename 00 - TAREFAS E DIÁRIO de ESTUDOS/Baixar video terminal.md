
atualizar-yt
baixar

```
yt-dlp -f "bv*+ba/b"
```

```
yt-dlp -f best --merge-output-format mp4 --hls-prefer-ffmpeg 
```

### Exemplos úteis

- **Baixar vídeo com melhor qualidade disponível:**
```Terminal
yt-dlp URL_DO_VIDEO
```

-  baixar só áudio em MP3:
```Terminal
yt-dlp -x --audio-format mp3 URL_DO_VIDEO
```

- Listar as qualidades disponíveis:
```Terminal
yt-dlp -F URL_DO_VIDEO
```

- Escolher uma qualidade específica (exemplo: 22):
```Terminal
yt-dlp -f 22 URL_DO_VIDEO
```

