#!/bin/bash

# ============================================
# macOS Downloads 整理工具
# 作者: David
# 版本: 2.0
# 日期: 2026-03-15
# ============================================

# ===== 颜色定义 =====
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m'  # 重置颜色

# ===== 清屏 =====
clear

# ===== 显示标题 =====
echo -e "${BLUE}╔═══════════════════════════════════════╗${NC}"
echo -e "${BLUE}║     ${YELLOW}🍎 macOS Downloads 整理工具${BLUE}       ║${NC}"
echo -e "${BLUE}║     ${CYAN}作者: David | 版本: 2.0${BLUE}           ║${NC}"
echo -e "${BLUE}╚═══════════════════════════════════════╝${NC}"
echo ""

# ===== 开发者声明 =====
echo -e "${GREEN}================================${NC}"
echo -e "${YELLOW}        开发者声明${NC}"
echo -e "${GREEN}================================${NC}"
echo ""

echo -e "${CYAN}你好，我是 David${NC}"
echo -e "一个${GREEN}开发者${NC}（雾）"
echo -e "也是一个${BLUE}加拿大的15岁高中生${NC}"
echo -e "感谢您下载我的脚本！"
echo ""

echo -e "${PURPLE}📧 联系邮箱：${NC}${YELLOW}David420112@icloud.com${NC}"
echo ""

echo -e "${RED}======免责声明======${NC}"
echo -e "${YELLOW}作者不承担任何风险${NC}"
echo -e "${GREEN}本软件遵循MIT协议${NC}"
echo -e "允许编辑，二次发布但请标注原作者"
echo ""

echo -e "${BLUE}最后，感谢您的支持！${NC}"
echo -e "${PURPLE}📧 联系邮箱：David420112@icloud.com${NC}"
echo ""

# ===== 协议确认 =====
echo -e "${YELLOW}════════════════════════════════════${NC}"
echo -e "${CYAN}使用说明：${NC}"
echo "1. 本工具会自动整理您的 Downloads 文件夹"
echo "2. 会创建图片、文档、软件等分类文件夹"
echo "3. 按文件类型自动移动到对应文件夹"
echo -e "${YELLOW}════════════════════════════════════${NC}"
echo ""

while true; do
    echo -e "${GREEN}是否同意以上协议并继续？${NC}"
    echo -e "${CYAN}按 ${YELLOW}Y${CYAN} 同意，按 ${YELLOW}N${CYAN} 取消，按 ${YELLOW}ESC${CYAN} 退出${NC}"
    
    # 读取一个字符
    read -n 1 key
    
    case $key in
        [Yy])
            echo -e "\n\n${GREEN}✅ 感谢您的同意！开始整理...${NC}\n"
            break
            ;;
        [Nn])
            echo -e "\n\n${RED}❌ 已取消整理${NC}"
            exit 0
            ;;
        $'\e')
            echo -e "\n\n${YELLOW}⚠️  ESC 被按下，退出程序${NC}"
            exit 0
            ;;
        *)
            echo -e "\n${RED}❌ 输入错误，请按 Y、N 或 ESC${NC}\n"
            ;;
    esac
done

# ===== 开始整理 =====
echo -e "${BLUE}════════════════════════════════════${NC}"
echo -e "${YELLOW}开始整理 Downloads 文件夹...${NC}"
echo -e "${BLUE}════════════════════════════════════${NC}"
echo ""

# 进入 Downloads 文件夹
DOWNLOADS_DIR="$HOME/Downloads"

if [ ! -d "$DOWNLOADS_DIR" ]; then
    echo -e "${RED}❌ 错误：找不到 Downloads 文件夹${NC}"
    exit 1
fi

cd "$DOWNLOADS_DIR"

echo -e "${CYAN}当前目录：$DOWNLOADS_DIR${NC}"
echo ""

# 统计文件
TOTAL_FILES=$(find . -maxdepth 1 -type f | wc -l | tr -d ' ')
echo -e "${YELLOW}找到 $TOTAL_FILES 个文件需要整理${NC}"
echo ""

# 创建分类文件夹
echo -e "${GREEN}创建分类文件夹...${NC}"

FOLDERS=("图片" "文档" "视频" "音乐" "软件" "压缩包" "其他")

for folder in "${FOLDERS[@]}"; do
    if [ ! -d "$folder" ]; then
        mkdir "$folder"
        echo -e "  ✅ 创建: ${CYAN}$folder${NC}"
    else
        echo -e "  ⏺️ 已存在: ${CYAN}$folder${NC}"
    fi
done
echo ""

# 移动文件的函数
move_files() {
    local pattern="$1"
    local target="$2"
    local description="$3"
    
    # 统计匹配的文件数
    local count=0
    for ext in $pattern; do
        # 使用 ls 统计，避免 find 的复杂语法
        local ext_count=$(ls $ext 2>/dev/null | wc -l | tr -d ' ')
        count=$((count + ext_count))
    done
    
    if [ $count -gt 0 ]; then
        for ext in $pattern; do
            mv $ext "$target/" 2>/dev/null
        done
        echo -e "  ${GREEN}✓${NC} 移动 $count 个 $description"
    fi
}

# 开始移动文件
echo -e "${YELLOW}开始移动文件...${NC}"
echo ""

move_files "*.jpg *.jpeg *.png *.gif *.bmp *.heic" "图片" "图片文件"
move_files "*.pdf *.doc *.docx *.txt *.xls *.xlsx *.ppt *.pptx *.md" "文档" "文档文件"
move_files "*.mp4 *.avi *.mov *.wmv *.flv *.mkv *.mpg *.mpeg" "视频" "视频文件"
move_files "*.mp3 *.wav *.flac *.aac *.m4a *.wma" "音乐" "音频文件"
move_files "*.dmg *.pkg *.app *.exe" "软件" "软件安装包"
move_files "*.zip *.rar *.7z *.tar *.gz *.bz2" "压缩包" "压缩文件"

# 处理其他未分类的文件
echo ""
echo -e "${YELLOW}处理未分类文件...${NC}"

# 找出所有没被移动的文件（排除文件夹）
OTHER_COUNT=0
for file in *; do
    # 如果是文件且不在任何分类文件夹中
    if [ -f "$file" ]; then
        # 检查是否在目标文件夹列表中
        is_folder=false
        for folder in "${FOLDERS[@]}"; do
            if [ "$file" = "$folder" ]; then
                is_folder=true
                break
            fi
        done
        
        if [ "$is_folder" = false ]; then
            mv "$file" "其他/" 2>/dev/null
            OTHER_COUNT=$((OTHER_COUNT + 1))
        fi
    fi
done

if [ $OTHER_COUNT -gt 0 ]; then
    echo -e "  ${GREEN}✓${NC} 移动 $OTHER_COUNT 个其他文件"
fi

# ===== 显示整理结果 =====
echo ""
echo -e "${GREEN}════════════════════════════════════${NC}"
echo -e "${YELLOW}✨ 整理完成！${NC}"
echo -e "${GREEN}════════════════════════════════════${NC}"
echo ""

echo -e "${CYAN}整理结果：${NC}"
for folder in "${FOLDERS[@]}"; do
    if [ -d "$folder" ]; then
        count=$(find "$folder" -type f 2>/dev/null | wc -l | tr -d ' ')
        if [ $count -gt 0 ]; then
            echo -e "  ${GREEN}📁 $folder${NC}: $count 个文件"
        else
            echo -e "  ${BLUE}📁 $folder${NC}: 空文件夹"
        fi
    fi
done

echo ""
echo -e "${PURPLE}════════════════════════════════════${NC}"
echo -e "${YELLOW}感谢使用！${NC}"
echo -e "${PURPLE}════════════════════════════════════${NC}"
echo ""

# 等待用户按键退出
echo -e "${CYAN}按任意键退出...${NC}"
read -n 1
echo ""
