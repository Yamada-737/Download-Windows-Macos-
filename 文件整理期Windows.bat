{\rtf1\ansi\ansicpg1252\cocoartf2822
\cocoatextscaling0\cocoaplatform0{\fonttbl\f0\fswiss\fcharset0 Helvetica;}
{\colortbl;\red255\green255\blue255;}
{\*\expandedcolortbl;;}
\margl1440\margr1440\vieww11520\viewh8400\viewkind0
\pard\tx720\tx1440\tx2160\tx2880\tx3600\tx4320\tx5040\tx5760\tx6480\tx7200\tx7920\tx8640\pardirnatural\partightenfactor0

\f0\fs24 \cf0 @echo off\
chcp 65001 >nul  REM \uc0\u35299 \u20915 \u20013 \u25991 \u20081 \u30721 \u38382 \u39064 \
title \uc0\u24320 \u21457 \u32773 \u22768 \u26126  - Windows\u29256 \
color 0A\
\
echo =================================\
echo        \uc0\u24320 \u21457 \u32773 \u22768 \u26126 \
echo =================================\
echo.\
echo \uc0\u20320 \u22909 \u65292 \u25105 \u26159 David\
echo \uc0\u19968 \u20010 \u24320 \u21457 \u32773 \u65288 \u38654 \u65289 \
echo \uc0\u20063 \u26159 \u19968 \u20010 \u21152 \u25343 \u22823 \u30340 15\u23681 \u39640 \u20013 \u29983 \
echo \uc0\u24863 \u35874 \u24744 \u30340 \u19979 \u36733 \u65281 \
echo.\
echo \uc0\u32852 \u31995 \u37038 \u31665 \u65306 David420112@icloud.com\
echo.\
echo ======\uc0\u20813 \u36131 \u22768 \u26126 ======\
echo \uc0\u20316 \u32773 \u19981 \u25215 \u25285 \u20219 \u20309 \u39118 \u38505 \
echo \uc0\u26412 \u36719 \u20214 \u36981 \u24490 MIT\u21327 \u35758 \
echo \uc0\u20801 \u35768 \u32534 \u36753 \u65292 \u20108 \u27425 \u21457 \u24067 \u20294 \u35831 \u26631 \u27880 \u21407 \u20316 \u32773 \
echo.\
echo \uc0\u26368 \u21518 \u65292 \u24863 \u35874 \u24744 \u30340 \u25903 \u25345 \u65281 \
echo \uc0\u32852 \u31995 \u37038 \u31665 \u65306 David420112@icloud.com\
echo.\
echo =================================\
echo.\
echo \uc0\u25353  ESC \u36864 \u20986 \u65292 \u25353 \u20854 \u20182 \u38190 \u32487 \u32493 ...\
\
REM Windows\uc0\u19979 \u26816 \u27979 ESC\u27604 \u36739 \u22797 \u26434 \
REM \uc0\u36825 \u37324 \u31616 \u21270 \u22788 \u29702 \u65292 \u29992  choice \u21629 \u20196 \
choice /t 5 /d Y /n /c YN /m "\uc0\u25353  Y \u32487 \u32493 \u65292 \u25353  N \u36864 \u20986 ..."\
\
if errorlevel 2 (\
    echo.\
    echo ### \uc0\u21327 \u35758 \u21363 \u23558 \u36864 \u20986 \
    pause\
    exit\
)\
\
echo.\
echo \uc0\u32487 \u32493 \u25191 \u34892 ...\
echo \uc0\u27491 \u22312 \u25972 \u29702  Downloads \u25991 \u20214 \u22841 ...\
echo.\
\
cd /d %USERPROFILE%\\Downloads\
\
echo \uc0\u21019 \u24314 \u20998 \u31867 \u25991 \u20214 \u22841 ...\
if not exist "\uc0\u22270 \u29255 " mkdir "\u22270 \u29255 " 2>nul\
if not exist "\uc0\u25991 \u26723 " mkdir "\u25991 \u26723 " 2>nul\
if not exist "\uc0\u36719 \u20214 " mkdir "\u36719 \u20214 " 2>nul\
if not exist "\uc0\u21387 \u32553 \u21253 " mkdir "\u21387 \u32553 \u21253 " 2>nul\
\
echo \uc0\u31227 \u21160 \u25991 \u20214 ...\
move *.jpg *.jpeg *.png *.gif "\uc0\u22270 \u29255 \\" 2>nul\
move *.pdf *.doc *.docx *.txt "\uc0\u25991 \u26723 \\" 2>nul\
move *.dmg *.exe *.msi "\uc0\u36719 \u20214 \\" 2>nul\
move *.zip *.rar *.7z "\uc0\u21387 \u32553 \u21253 \\" 2>nul\
\
echo.\
echo =================================\
echo \uc0\u25972 \u29702 \u23436 \u25104 \u65281 \
echo =================================\
echo.\
pause}