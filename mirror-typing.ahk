#Requires AutoHotkey v2.0
#SingleInstance Force

; 左手镜像打字：按住空格，左手按键变成右半边键盘的镜像
; 单独点按空格，还是普通空格（拼音选词不受影响）
; 按住空格+Tab = 退格，按住空格+CapsLock = 回车
; 单独点按 CapsLock = 切换大小写
global capsOn := false
global capsCombo := false
SetCapsLockState "Off"
; 暂停/恢复：Ctrl+Alt+空格

Space & 1::Send "0"
Space & 2::Send "9"
Space & 3::Send "8"
Space & 4::Send "7"
Space & 5::Send "6"

Space & q::Send "p"
Space & w::Send "o"
Space & e::Send "i"
Space & r::Send "u"
Space & t::Send "y"

Space & a::Send ";"
Space & s::Send "l"
Space & d::Send "k"
Space & f::Send "j"
Space & g::Send "h"

Space & z::Send "/"
Space & x::Send "."
Space & c::Send ","
Space & v::Send "m"
Space & b::Send "n"

Space & Tab::Send "{Backspace}"
Space & CapsLock::{
    global capsCombo := true
    Send "{Enter}"
    SetCapsLockState capsOn ? "On" : "Off"
}

CapsLock up::{
    global capsOn, capsCombo
    if capsCombo {
        capsCombo := false
        SetCapsLockState capsOn ? "On" : "Off"
    } else {
        capsOn := !capsOn
        SetCapsLockState capsOn ? "On" : "Off"
    }
}

$^Space::Send "^{Space}"

Space::Send "{Space}"

#SuspendExempt
^!Space::Suspend
#SuspendExempt False
