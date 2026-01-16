

- ### Passo 1
	- inicia o video
	- F12 -> Rede
	- Filtro
		- video.gumlet.io

wget \
  --content-disposition \
""
- ### Passo 2 uniagf.sh
	- ffmpeg -fflags +genpts \
-i video.mp4 \
-i audio.mp4 \
-map 0:v:0 -map 1:a:0 \
-c copy \
-movflags +faststart \
saida.mp4
- 
