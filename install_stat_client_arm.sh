#!/bin/bash


cd /opt
mkdir /opt/client/



wget https://raw.githubusercontent.com/mlsao/mysh/refs/heads/main/stat_client.service?token=GHSAT0AAAAAAC5DVBMXCWIJPZJL2DFV2XGQZ4N4RTA
wget -O /opt/client/stat_client https://raw.githubusercontent.com/mlsao/mysh/refs/heads/main/stat_client_arm?token=GHSAT0AAAAAAC5DVBMWUHJJN2C4Z5BSANB2Z4N5ADQ

echo "请输入节点名称:"  
read input_value
chmod -R 777 /opt/client
echo "正在修改 /opt/client/stat_client.service 文件，请稍候..."  
cp /opt/client/stat_client.service /etc/systemd/system/stat_client.service
sudo sed -i "s/默认/$input_value/g" /etc/systemd/system/stat_client.service
systemctl daemon-reload
systemctl start stat_client_mls
systemctl restart stat_client_mls
echo "安装完成!"  
