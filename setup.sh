#!/bin/sh
# 1. 开启 community 源并安装依赖
sed -i 's/^#\(.*community\)/\1/' /etc/apk/repositories
apk update
apk add fastfetch figlet

# 2. 创建配置目录
mkdir -p ~/.config/fastfetch

# 3. 生成斜体 Alpine 艺术字 Logo
figlet -f slant "Alpine" > ~/logo_raw.txt

# 4. 注入同款绿-黄-橙-粉紫彩虹渐变
awk '
{
  len = length($0)
  out = ""
  for(i=1; i<=len; i++) {
    char = substr($0, i, 1)
    if(char == " ") { 
      out = out " " 
    } else {
      p = (len > 1) ? (i - 1) / (len - 1) : 0
      if (p < 0.33) {
        r = int((p / 0.33) * 255)
        g = 255
        b = 0
      } else if (p < 0.66) {
        r = 255
        g = int(255 - ((p - 0.33) / 0.33) * 150)
        b = 0
      } else {
        r = 255
        g = int(105 - ((p - 0.66) / 0.34) * 105)
        b = int(((p - 0.66) / 0.34) * 200)
      }
      out = out sprintf("\033[38;2;%d;%d;%dm%s\033[0m", r, g, b, char)
    }
  }
  print out
}' ~/logo_raw.txt > ~/logo.txt

# 5. 生成 fastfetch 配置文件（绿色分隔线 + 青绿配色 + 无底色块）
cat << 'JSON' > ~/.config/fastfetch/config.jsonc
{
  "$schema": "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json",
  "logo": {
    "type": "file",
    "source": "/root/logo.txt",
    "position": "top",
    "padding": { "top": 0, "left": 0 }
  },
  "display": {
    "separator": "  ",
    "color": {
      "keys": "cyan",
      "output": "green"
    }
  },
  "modules": [
    { "type": "title", "color": { "user": "cyan", "at": "cyan", "host": "cyan" } },
    { "type": "custom", "format": "\u001b[32m----------------------------------------\u001b[0m" },
    { "type": "os", "key": "OS:" },
    { "type": "host", "key": "Host:" },
    { "type": "kernel", "key": "Kernel:" },
    { "type": "cpu", "key": "CPU:" },
    { "type": "memory", "key": "Memory:" },
    { "type": "disk", "key": "Disk:" }
  ]
}
JSON

# 6. 下载并绑定 alpine 快捷命令
wget -O /usr/local/bin/alpine https://raw.githubusercontent.com/kevin790565276/alpine/main/alpine.sh
chmod +x /usr/local/bin/alpine

# 7. 清空 MOTD 并写入 Profile 登录脚本
> /etc/motd

cat << 'PROF' > /etc/profile.d/welcome.sh
fastfetch
echo ""
echo -e "\033[36m欢迎使用 Alpine 3.22 特调版\033[0m"
echo -e "\033[33m您可以输入 alpine 来做你需要的事\033[0m"
PROF

chmod +x /etc/profile.d/welcome.sh
