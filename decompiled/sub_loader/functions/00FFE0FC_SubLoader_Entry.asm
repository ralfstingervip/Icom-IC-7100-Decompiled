; ============================================================================
; Function: SubLoader_Entry
; Address:  0x00FFE0FC - 0x00FFE1AC (size=176 bytes, chunks=1)
; Callees (3):
;   -> 0x00FFE53E (sub_FFE53E) [Code_Near_Call]
;   -> 0x00FFE1AC (sub_FFE1AC) [Code_Near_Call]
;   -> 0x00FFE2A8 (sub_FFE2A8) [Code_Near_Call]
; ============================================================================

SubLoader_Entry:
  00FFE0FC  79370112          sub.w   #0x112, r7
  00FFE100  0C0D              mov.b   r0h, r5l
  00FFE102  0C85              mov.b   r0l, r5h
  00FFE104  1888              sub.b   r0l, r0l
  00FFE106  6EF80110          mov.b   r0l, @(0x112+var_2:16,sp)
  00FFE10A  6EF8010E          mov.b   r0l, @(0x112+var_4:16,sp)
  00FFE10E  1AE6              sub.l   er6, er6
  00FFE110  FE01              mov.b   #1, r6l
  00FFE112  0FE3              mov.l   er6, er3
  00FFE114  0C8C              mov.b   r0l, r4l
  00FFE116  5EFFE53E          jsr     sub_FFE53E:24  ; XREF OUT: 0x00FFE53E:sub_FFE53E
loc_FFE11A:
  ; XREF IN: 0x00FFE126(Code_Near_Jump), 0x00FFE148(Code_Near_Jump), 0x00FFE176(Code_Near_Jump), 0x00FFE182(Code_Near_Jump), 0x00FFE1A0(Code_Near_Jump), 0x00FFE1A8(Code_Near_Jump)
  00FFE11A  0FF0              mov.l   sp, er0
  00FFE11C  79100008          add.w   #8, r0
  00FFE120  5EFFE1AC          jsr     sub_FFE1AC:24  ; XREF OUT: 0x00FFE1AC:sub_FFE1AC
  00FFE124  0C88              mov.b   r0l, r0l
  00FFE126  46F2              bne     loc_FFE11A:8  ; XREF OUT: 0x00FFE11A:loc_FFE11A
  00FFE128  6E700008          mov.b   @(0x112+var_10A:16,sp), r0h
  00FFE12C  08D5              add.b   r5l, r5h
  00FFE12E  1550              xor.b   r5h, r0h
  00FFE130  0C04              mov.b   r0h, r4h
  00FFE132  6EF00008          mov.b   r0h, @(0x112+var_10A:16,sp)
  00FFE136  0C05              mov.b   r0h, r5h
  00FFE138  0A0D              inc.b   r5l
  00FFE13A  A0FE              cmp.b   #0xFE, r0h
  00FFE13C  4766              beq     loc_FFE1A4:8  ; XREF OUT: 0x00FFE1A4:loc_FFE1A4
  00FFE13E  A4FD              cmp.b   #0xFD, r4h
  00FFE140  462E              bne     loc_FFE170:8  ; XREF OUT: 0x00FFE170:loc_FFE170
  00FFE142  7A2300000001      cmp.l   #1, er3
  00FFE148  43D0              bls     loc_FFE11A:8  ; XREF OUT: 0x00FFE11A:loc_FFE11A
  00FFE14A  0FF2              mov.l   sp, er2
  00FFE14C  7912000A          add.w   #0xA, r2
  00FFE150  0FF0              mov.l   sp, er0
  00FFE152  7910010E          add.w   #0x10E, r0
  00FFE156  010069F0          mov.l   er0, @sp
  00FFE15A  0FF0              mov.l   sp, er0
  00FFE15C  79100110          add.w   #0x110, r0
  00FFE160  01006FF00004      mov.l   er0, @(0x112+var_10E:16,sp)
  00FFE166  0FB1              mov.l   er3, er1
  00FFE168  0FA0              mov.l   er2, er0
  00FFE16A  5EFFE2A8          jsr     sub_FFE2A8:24  ; XREF OUT: 0x00FFE2A8:sub_FFE2A8
  00FFE16E  4034              bra     loc_FFE1A4:8  ; XREF OUT: 0x00FFE1A4:loc_FFE1A4
loc_FFE170:
  ; XREF IN: 0x00FFE140(Code_Near_Jump)
  00FFE170  A4FF              cmp.b   #0xFF, r4h
  00FFE172  4604              bne     loc_FFE178:8  ; XREF OUT: 0x00FFE178:loc_FFE178
  00FFE174  FC01              mov.b   #1, r4l
  00FFE176  40A2              bra     loc_FFE11A:8  ; XREF OUT: 0x00FFE11A:loc_FFE11A
loc_FFE178:
  ; XREF IN: 0x00FFE172(Code_Near_Jump)
  00FFE178  7A2300000104      cmp.l   #0x104, er3
  00FFE17E  4304              bls     loc_FFE184:8  ; XREF OUT: 0x00FFE184:loc_FFE184
  00FFE180  0FE3              mov.l   er6, er3
  00FFE182  4096              bra     loc_FFE11A:8  ; XREF OUT: 0x00FFE11A:loc_FFE11A
loc_FFE184:
  ; XREF IN: 0x00FFE17E(Code_Near_Jump)
  00FFE184  0CCC              mov.b   r4l, r4l
  00FFE186  4706              beq     loc_FFE18E:8  ; XREF OUT: 0x00FFE18E:loc_FFE18E
  00FFE188  C4F0              or.b    #0xF0, r4h
  00FFE18A  6EF40008          mov.b   r4h, @(0x112+var_10A:16,sp)
loc_FFE18E:
  ; XREF IN: 0x00FFE186(Code_Near_Jump)
  00FFE18E  18CC              sub.b   r4l, r4l
  00FFE190  0FB2              mov.l   er3, er2
  00FFE192  0FF0              mov.l   sp, er0
  00FFE194  7910000A          add.w   #0xA, r0
  00FFE198  0A82              add.l   er0, er2
  00FFE19A  6EA4FFFF          mov.b   r4h, @(-1:16,er2)
  00FFE19E  0B73              inc.l   #1, er3
  00FFE1A0  5AFFE11A          jmp     loc_FFE11A:24  ; XREF OUT: 0x00FFE11A:loc_FFE11A
loc_FFE1A4:
  ; XREF IN: 0x00FFE13C(Code_Near_Jump), 0x00FFE16E(Code_Near_Jump)
  00FFE1A4  0FE3              mov.l   er6, er3
  00FFE1A6  18CC              sub.b   r4l, r4l
  00FFE1A8  5AFFE11A          jmp     loc_FFE11A:24  ; XREF OUT: 0x00FFE11A:loc_FFE11A
