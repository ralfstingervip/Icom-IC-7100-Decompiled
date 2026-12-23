; ============================================================================
; Function: sub_FFE388
; Address:  0x00FFE388 - 0x00FFE42A (size=162 bytes, chunks=1)
; Callers (1):
;   <- 0x00FFE320 (sub_FFE2A8) [Code_Near_Call]
; ============================================================================

sub_FFE388:
  ; XREF IN: 0x00FFE320(Code_Near_Call)
  00FFE388  01106DF2          stm.l   er2-er3, @-sp
  00FFE38C  01206DF4          stm.l   er4-er6, @-sp
  00FFE390  79370008          sub.w   #8, r7
  00FFE394  010069F1          mov.l   er1, @sp
  00FFE398  0F84              mov.l   er0, er4
  00FFE39A  6E010001          mov.b   @(1:16,er0), r1h
  00FFE39E  1A80              sub.l   er0, er0
  00FFE3A0  0C18              mov.b   r1h, r0l
  00FFE3A2  0F82              mov.l   er0, er2
  00FFE3A4  0D2A              mov.w   r2, e2
  00FFE3A6  1922              sub.w   r2, r2
  00FFE3A8  6E480002          mov.b   @(2:16,er4), r0l
  00FFE3AC  1070              shll.l  #2, er0
  00FFE3AE  1070              shll.l  #2, er0
  00FFE3B0  1070              shll.l  #2, er0
  00FFE3B2  1070              shll.l  #2, er0
  00FFE3B4  0A82              add.l   er0, er2
  00FFE3B6  1A80              sub.l   er0, er0
  00FFE3B8  6E480003          mov.b   @(3:16,er4), r0l
  00FFE3BC  0A82              add.l   er0, er2
  00FFE3BE  0FA5              mov.l   er2, er5
  00FFE3C0  01006FF20004      mov.l   er2, @(8+var_4:16,sp)
  00FFE3C6  18EE              sub.b   r6l, r6l
  00FFE3C8  1AA2              sub.l   er2, er2
  00FFE3CA  1AB3              sub.l   er3, er3
  00FFE3CC  F301              mov.b   #1, r3h
loc_FFE3CE:
  ; XREF IN: 0x00FFE3EE(Code_Near_Jump)
  00FFE3CE  0FA0              mov.l   er2, er0
  00FFE3D0  0AC0              add.l   er4, er0
  00FFE3D2  6E090004          mov.b   @(4:16,er0), r1l
  00FFE3D6  0FA0              mov.l   er2, er0
  00FFE3D8  0AD0              add.l   er5, er0
  00FFE3DA  6801              mov.b   @er0, r1h
  00FFE3DC  1C19              cmp.b   r1h, r1l
  00FFE3DE  470A              beq     loc_FFE3EA:8  ; XREF OUT: 0x00FFE3EA:loc_FFE3EA
  00FFE3E0  F801              mov.b   #1, r0l
  00FFE3E2  01006971          mov.l   @sp, er1
  00FFE3E6  6898              mov.b   r0l, @er1
  00FFE3E8  4006              bra     loc_FFE3F0:8  ; XREF OUT: 0x00FFE3F0:loc_FFE3F0
loc_FFE3EA:
  ; XREF IN: 0x00FFE3DE(Code_Near_Jump)
  00FFE3EA  0B72              inc.l   #1, er2
  00FFE3EC  1B73              dec.l   #1, er3
  00FFE3EE  46DE              bne     loc_FFE3CE:8  ; XREF OUT: 0x00FFE3CE:loc_FFE3CE
loc_FFE3F0:
  ; XREF IN: 0x00FFE3E8(Code_Near_Jump)
  00FFE3F0  01006F700004      mov.l   @(8+var_4:16,sp), er0
  00FFE3F6  7A2000003F00      cmp.l   #0x3F00, er0
  00FFE3FC  451C              bcs     loc_FFE41A:8  ; XREF OUT: 0x00FFE41A:loc_FFE41A
  00FFE3FE  01006971          mov.l   @sp, er1
  00FFE402  6818              mov.b   @er1, r0l
  00FFE404  470E              beq     loc_FFE414:8  ; XREF OUT: 0x00FFE414:loc_FFE414
  00FFE406  7A0000FFDF80      mov.l   #unk_FFDF80, er0  ; XREF OUT: 0x00FFDF80:unk_FFDF80
  00FFE40C  5D00              jsr     @er0  ; XREF OUT: 0x00FFDF80:unk_FFDF80
  00FFE40E  0C88              mov.b   r0l, r0l
  00FFE410  4702              beq     loc_FFE414:8  ; XREF OUT: 0x00FFE414:loc_FFE414
loc_FFE412:
  ; XREF IN: 0x00FFE412(Code_Near_Jump)
  00FFE412  40FE              bra     loc_FFE412:8  ; XREF OUT: 0x00FFE412:loc_FFE412
loc_FFE414:
  ; XREF IN: 0x00FFE404(Code_Near_Jump), 0x00FFE410(Code_Near_Jump)
  00FFE414  01006970          mov.l   @sp, er0
  00FFE418  680E              mov.b   @er0, r6l
loc_FFE41A:
  ; XREF IN: 0x00FFE3FC(Code_Near_Jump)
  00FFE41A  0CE8              mov.b   r6l, r0l
  00FFE41C  79170008          add.w   #8, r7
  00FFE420  01206D76          ldm.l   @sp+, er4-er6
  00FFE424  01106D73          ldm.l   @sp+, er2-er3
  00FFE428  5470              rts
