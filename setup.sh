cat << 'EOF' > setup.sh
#!/bin/sh
# 1. 开启社区源并安装依赖
sed -i 's/^#\(.*community\)/\1/' /etc/apk/repositories && apk update
apk add fastfetch figlet

# 2. 创建配置目录
mkdir -p ~/.config/fastfetch

# 3. 生成大号 Alpine 艺术字 Logo
figlet -f big "Alpine" > ~/logo_raw.txt

# 4. 注入蓝绿渐变色彩
awk '
{
  len = length($0)
  out = ""
  for(i=1; i<=len; i++) {
    char = substr($0, i, 1)
    if(char == " ") { out = out " " }
    else {
      r = int(0 + (i / (len>0?len:1)) * 50)
      g = int(150 + (i / (len>0?len:1)) * 105)
      b = int(255 - (i / (len>0?len:1)) * 205)
      out = out sprintf("\033[38;2;%d;%d;%dm%s\033[0m", r, g, b, char)
    }
  }
  print out
}' ~/logo_raw.txt > ~/logo.txt

# 5. 生成 fastfetch 配置文件
cat << 'JSON' > ~/.config/fastfetch/config.jsonc
{
  "$schema": "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json",
  "logo": { "type": "file", "source": "/root/logo.txt", "position": "top", "padding": { "top": 0, "left": 0 } },
  "display": { "separator": "  " },
  "modules": [
    "title",
    { "type": "custom", "format": "--------------------" },
    { "type": "os", "key": "OS:", "keyColor": "cyan" },
    { "type": "kernel", "key": "Kernel:", "keyColor": "cyan" },
    { "type": "uptime", "key": "Uptime:", "keyColor": "cyan" },
    { "type": "packages", "key": "Packages:", "keyColor": "cyan" },
    { "type": "shell", "key": "Shell:", "keyColor": "cyan" },
    { "type": "wm", "key": "WM:", "keyColor": "cyan" },
    { "type": "terminal", "key": "Terminal:", "keyColor": "cyan" },
    { "type": "cpu", "key": "CPU:", "keyColor": "cyan" },
    { "type": "memory", "key": "Memory:", "keyColor": "cyan" },
    { "type": "disk", "key": "Disk (/):", "keyColor": "cyan" },
    "break",
    "colors"
  ]
}
JSON

# 6. 内嵌创建 /usr/local/bin/alpine 快捷命令脚本
cat << 'ALPINE' > /usr/local/bin/alpine
#!/bin/sh
echo -e "\033[36m欢迎使用 Alpine 特调菜单\033[0m"
# 在这里粘贴或编写你原本 alpine.sh 的具体功能代码
ALPINE

chmod +x /usr/local/bin/alpine

# 7. 清空默认欢迎语并配置登录自动运行
> /etc/motd
grep -q "fastfetch" ~/.profile || cat << 'PROF' >> ~/.profile
fastfetch
echo ""
echo -e "\033[36m欢迎使用 Alpine 特调版\033[0m"
echo -e "\033[33m您可以输入 alpine 来做你需要的事\033[0m"
PROF
EOF
