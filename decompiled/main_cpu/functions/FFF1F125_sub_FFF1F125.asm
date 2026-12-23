; ============================================================================
; Function: sub_FFF1F125
; Address:  0xFFF1F125 - 0xFFF1F161 (size=60 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF1F125:
  ; XREF IN: 0xFFF7F25C(Data_Offset)
  FFF1F125  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF1F12B  F55707            btst    #7, 7[r5].b
  FFF1F12E  2121              bne.b   loc_FFF1F14F  ; XREF OUT: 0xFFF1F14F:loc_FFF1F14F
  FFF1F130  FB2279F1F1FF      mov.l   #sub_FFF1F179, r2  ; XREF OUT: 0xFFF1F179:sub_FFF1F179
  FFF1F136  FB1261F1F1FF      mov.l   #sub_FFF1F161, r1  ; XREF OUT: 0xFFF1F161:sub_FFF1F161
  FFF1F13C  6604              mov.l   #0, r4
  FFF1F13E  7543C8            mov.l   #-38h, r3
  FFF1F141  390FFB            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1F144  6611              mov.l   #1, r1
  FFF1F146  FB425C060000      mov.l   #byte_65C, r4  ; XREF OUT: 0x0000065C:byte_65C
  FFF1F14C  8341              mov.b   r1, 0Ch[r4]
  FFF1F14E  02                rts
loc_FFF1F14F:
  ; XREF IN: 0xFFF1F12E(Code_Near_Jump)
  FFF1F14F  6602              mov.l   #0, r2
  FFF1F151  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF1F157  6614              mov.l   #1, r4
  FFF1F159  EF23              mov.l   r2, r3
  FFF1F15B  39F5FA            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1F15E  6621              mov.l   #2, r1
  FFF1F160  02                rts
