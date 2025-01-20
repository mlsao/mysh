#!/bin/bash


cd /opt


# get_architecture
arch=$(uname -m)
# 设置 ARCHITECTURE 变量
if [[ $arch == "aarch64" ]]; then
    ARCHITECTURE="aarch64"
elif [[ $arch == "x86_64" ]]; then
    ARCHITECTURE="x86_64"
else
    ARCHITECTURE="unknown"
fi


OS_ARCH=$ARCHITECTURE
thub_project="zdz/ServerStatus-Rust"
tag=$(curl -m 10 -sL "https://api.github.com/repos/$github_project/releases/latest" | grep "tag_name" | head -n 1 | awk -F ":" '{print $2}' | sed 's/\"//g;s/,//g;s/ //g')
# step 1: 下载和解压客户端
curl -L -O https://github.com/zdz/ServerStatus-Rust/releases/download/${tag}/client-${OS_ARCH}-unknown-linux-musl.zip
unzip -o "client-${OS_ARCH}-unknown-linux-musl.zip"
rm "client-${OS_ARCH}-unknown-linux-musl.zip"


wget https://raw.githubusercontent.com/mlsao/mysh/refs/heads/main/stat_client.service?token=GHSAT0AAAAAAC5DVBMXCWIJPZJL2DFV2XGQZ4N4RTA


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
