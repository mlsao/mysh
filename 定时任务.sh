

wget  -O /root/ech-tunnel-linux-amd64    http://cul.chibaba.filegear-sg.me/sh/echtun/ech-tunnel-linux-amd64 
wget  -O /root/ech-tunnel-linux-arm64    http://cul.chibaba.filegear-sg.me/sh/echtun/ech-tunnel-linux-amd64 

wget  -O /root/ech-tunnel-linux-arm64   
chmod 777 /root/ech-tunnel-linux-amd64
echo "*/1	*	*	*	*	/root/ech-tunnel-linux-amd64 -l ws://0.0.0.0:18898 -token 20251211" >> /etc/crontabs/root
chmod 777 /root/ech-tunnel-linux-arm64
echo "*/1	*	*	*	*	/root/ech-tunnel-linux-arm64 -l ws://0.0.0.0:18898 -token 20251211" >> /etc/crontabs/root

echo "/root/ech-tunnel-linux-amd64 -l ws://0.0.0.0:18898 -token 20251211"