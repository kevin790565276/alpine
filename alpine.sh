#!/bin/sh

red='\033[0;31m'
green='\033[0;32m'
yellow='\033[0;33m'
plain='\033[0m'

# 横幅
echo -e "${yellow}  ___    ___ ___  ___  ___       __   ________  ________      ${plain}"
echo -e "${yellow} |\\  \\  /  /|\\  \\|\\  \\|\\  \\     |\\  \\|\\   __  \\|\\   ___  \\    ${plain}"
echo -e "${yellow} \\ \\  \\/  / \\ \\  \\\\\\  \\ \\  \\    \\ \\  \\ \\  \\|\\  \\ \\  \\\\ \\  \\   ${plain}"
echo -e "${yellow}  \\ \\    / / \\ \\  \\\\\\  \\ \\  \\  __\\ \\  \\ \\   __  \\ \\  \\\\ \\  \\  ${plain}"
echo -e "${yellow}   \\/  /  /   \\ \\  \\\\\\  \\ \\  \\|\\__\\_\\  \\ \\  \\ \\  \\ \\  \\\\ \\  \\ ${plain}"
echo -e "${yellow} __/  / /      \\ \\_______\\ \\____________\\ \\__\\ \\__\\ \\__\\\\ \\__\\"
echo -e "${yellow}|\\___/ /        \\|_______|\\|____________|\\|__|\\|__|\\|__| \\|__|${plain}"
echo -e "${yellow}\\|___|/${plain}"
echo -e "-------------------------" 
# 命令菜单
echo -e  "${red}请选择要执行的操作：${plain}"
echo -e "${green}1. 安装Alpine XrayR(对接机场面板)${plain}"
echo -e "${green}2. 安装Alpine V2bX(对接机场面板)${plain}"
echo -e "${green}3. 安装Alpine X-ui（旧版）${plain}"
echo -e "${green}4. 重启Alpine-XrayR${plain}"
echo -e "${green}5. 安装Alpine SingBox 全功能${plain}"
echo -e "${green}6. 安装Alpine Xray-SS2022 ${plain}"
echo -e "${green}7. 安装Alpine Xray-vless encryption (post-quantum) ${plain}"
echo -e "${green}8. 安装Alpine Xray-vless vision reality ${plain}"
echo -e "${green}99. 更新脚本${plain}"
echo -e "${yellow}*. 退出${plain}"

# 读取用户输入
read -p "请输入选项数字:" choice
# 执行用户选择的操作
case "$choice" in
    1)
        echo "正在执行安装Alpine Xrayr..."
        wget -N https://github.com/Cd1s/alpineXrayR/releases/download/one-click/install-xrayr.sh && chmod +x install-xrayr.sh && bash install-xrayr.sh
        ;;
    2)
        echo "正在执行安装Alpine V2bX..."
        wget https://raw.githubusercontent.com/yuwan027/AlpineV2bX/master/AlpineV2bX.sh && bash AlpineV2bX.sh
        ;;
    3)
        echo "正在执行安装Alpine X-ui..."
        apk add curl && apk add bash && bash <(curl -Ls https://raw.githubusercontent.com/Lynn-Becky/Alpine-x-ui/main/alpine-xui.sh)
        ;;
    4)
        echo "正在执行重启 Alpine-XrayR..."
        /etc/init.d/XrayR restart
        ;;
    5)
        echo "正在执行安装Alpine SingBox 全功能..."
        apk add curl vim wget && apk add bash && bash -c "$(curl -fsSL https://raw.githubusercontent.com/caigouzi121380/singbox-deploy/main/install-singbox-yyds.sh)"
        ;;
    6)
        echo "正在执行安装Alpine Xray-SS2022..."
        apk add curl vim wget && apk add bash && curl -L https://raw.githubusercontent.com/RomanovCaesar/Install-Xray-Inbounds/main/install_ss2022.sh -o install_ss2022.sh && chmod +x install_ss2022.sh && sudo ./install_ss2022.sh
        ;;
    7)
        echo "正在执行安装Alpine Xray-vless encryption (post-quantum)..."
       apk add curl vim wget && apk add bash && curl -L https://raw.githubusercontent.com/RomanovCaesar/Install-Xray-Inbounds/main/install_vless_encryption.sh -o install_vless_encryption.sh && chmod +x install_vless_encryption.sh && sudo ./install_vless_encryption.sh
        ;;
    8)
        echo "正在执行安装Alpine Xray-vless vision reality..."
        apk add curl vim wget && apk add bash && curl -L https://raw.githubusercontent.com/RomanovCaesar/Install-Xray-Inbounds/main/install_vless_reality.sh -o install_vless_reality.sh && chmod +x install_vless_reality.sh && sudo ./install_vless_reality.sh
        ;;

    99)
        echo "正在拉取更新"
    
        wget --no-check-certificate -O /root/alpine.sh http://api-file.ap1.661145.xyz/down/iOTeSyhLlwUN.sh
        cp /root/alpine.sh /usr/local/bin/alpine
        chmod +x /usr/local/bin/alpine
        chmod +x /root/alpine.sh
        echo "更新完成"        
        ;;
    *)
        echo "无效的选择，请重新运行脚本并输入有效的选项。"
        exit 0
        ;;
esac