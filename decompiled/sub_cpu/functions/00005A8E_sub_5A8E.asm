; ============================================================================
; Function: sub_5A8E
; Address:  0x00005A8E - 0x00005B48 (size=186 bytes, chunks=1)
; Callers (1):
;   <- 0x00005B5E (sub_5B48) [Code_Near_Call]
; Callees (1):
;   -> 0x000049B6 (sub_49B6) [Code_Near_Call]
; ============================================================================

sub_5A8E:
  ; XREF IN: 0x00005B5E(Code_Near_Call)
  00005A8E  01206DF4          stm.l   er4-er6, @-sp
  00005A92  0480              orc     #0x80, ccr
  00005A94  6A18E1D77230      bclr    #3, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  00005A9A  6A0EE1D2          mov.b   @0xFFFFE1D2:16, r6l  ; XREF OUT: 0xFFFFE1D2
  00005A9E  6A05E1D3          mov.b   @0xFFFFE1D3:16, r5h  ; XREF OUT: 0xFFFFE1D3
  00005AA2  067F              andc    #0x7F, ccr
  00005AA4  F801              mov.b   #1, r0l
  00005AA6  7A0400FFE1DB      mov.l   #unk_FFE1DB, er4  ; XREF OUT: 0x00FFE1DB:unk_FFE1DB
  00005AAC  6EC8007A          mov.b   r0l, @(0x7A:16,er4)
  00005AB0  F8FD              mov.b   #0xFD, r0l
  00005AB2  6A88E1DB          mov.b   r0l, @0xFFFFE1DB:16  ; XREF OUT: 0xFFFFE1DB
loc_5AB6:
  ; XREF IN: 0x00005B0A(Code_Near_Jump)
  00005AB6  A53C              cmp.b   #0x3C, r5h ; '<'
  00005AB8  4502              bcs     loc_5ABC:8  ; XREF OUT: 0x00005ABC:loc_5ABC
  00005ABA  1855              sub.b   r5h, r5h
loc_5ABC:
  ; XREF IN: 0x00005AB8(Code_Near_Jump)
  00005ABC  0C59              mov.b   r5h, r1l
  00005ABE  0A05              inc.b   r5h
  00005AC0  1A80              sub.l   er0, er0
  00005AC2  0C98              mov.b   r1l, r0l
  00005AC4  78006A2D00FFE196  mov.b   @(byte_FFE196:32,er0), r5l  ; XREF OUT: 0x00FFE196:byte_FFE196
  00005ACC  A53C              cmp.b   #0x3C, r5h ; '<'
  00005ACE  4502              bcs     loc_5AD2:8  ; XREF OUT: 0x00005AD2:loc_5AD2
  00005AD0  1855              sub.b   r5h, r5h
loc_5AD2:
  ; XREF IN: 0x00005ACE(Code_Near_Jump)
  00005AD2  6E49007A          mov.b   @(0x7A:16,er4), r1l
  00005AD6  0C98              mov.b   r1l, r0l
  00005AD8  0A08              inc.b   r0l
  00005ADA  6EC8007A          mov.b   r0l, @(0x7A:16,er4)
  00005ADE  0C98              mov.b   r1l, r0l
  00005AE0  0F81              mov.l   er0, er1
  00005AE2  7A1100FFE1DB      add.l   #unk_FFE1DB, er1  ; XREF OUT: 0x00FFE1DB:unk_FFE1DB
  00005AE8  ADFB              cmp.b   #0xFB, r5l
  00005AEA  4404              bcc     loc_5AF0:8  ; XREF OUT: 0x00005AF0:loc_5AF0
  00005AEC  689D              mov.b   r5l, @er1
  00005AEE  4018              bra     loc_5B08:8  ; XREF OUT: 0x00005B08:loc_5B08
loc_5AF0:
  ; XREF IN: 0x00005AEA(Code_Near_Jump)
  00005AF0  F8FF              mov.b   #0xFF, r0l
  00005AF2  6898              mov.b   r0l, @er1
  00005AF4  6E49007A          mov.b   @(0x7A:16,er4), r1l
  00005AF8  0C98              mov.b   r1l, r0l
  00005AFA  0A08              inc.b   r0l
  00005AFC  6EC8007A          mov.b   r0l, @(0x7A:16,er4)
  00005B00  ED0F              and.b   #0xF, r5l
  00005B02  0C98              mov.b   r1l, r0l
  00005B04  6E8DE1DB          mov.b   r5l, @(-0x1E25:16,er0)
loc_5B08:
  ; XREF IN: 0x00005AEE(Code_Near_Jump)
  00005B08  1CE5              cmp.b   r6l, r5h
  00005B0A  46AA              bne     loc_5AB6:8  ; XREF OUT: 0x00005AB6:loc_5AB6
  00005B0C  6E49007A          mov.b   @(0x7A:16,er4), r1l
  00005B10  0C98              mov.b   r1l, r0l
  00005B12  0A08              inc.b   r0l
  00005B14  6EC8007A          mov.b   r0l, @(0x7A:16,er4)
  00005B18  F1FE              mov.b   #0xFE, r1h
  00005B1A  0C98              mov.b   r1l, r0l
  00005B1C  6E81E1DB          mov.b   r1h, @(-0x1E25:16,er0)
  00005B20  6E48007A          mov.b   @(0x7A:16,er4), r0l
  00005B24  A803              cmp.b   #3, r0l
  00005B26  451A              bcs     loc_5B42:8  ; XREF OUT: 0x00005B42:loc_5B42
  00005B28  0FC0              mov.l   er4, er0
  00005B2A  6E49007A          mov.b   @(0x7A:16,er4), r1l
  00005B2E  5E0049B6          jsr     sub_49B6:24  ; XREF OUT: 0x000049B6:sub_49B6
  00005B32  A801              cmp.b   #1, r0l
  00005B34  4606              bne     loc_5B3C:8  ; XREF OUT: 0x00005B3C:loc_5B3C
  00005B36  6A85E1D3          mov.b   r5h, @0xFFFFE1D3:16  ; XREF OUT: 0xFFFFE1D3
  00005B3A  4006              bra     loc_5B42:8  ; XREF OUT: 0x00005B42:loc_5B42
loc_5B3C:
  ; XREF IN: 0x00005B34(Code_Near_Jump)
  00005B3C  6A18E1D77030      bset    #3, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
loc_5B42:
  ; XREF IN: 0x00005B26(Code_Near_Jump), 0x00005B3A(Code_Near_Jump)
  00005B42  01206D76          ldm.l   @sp+, er4-er6
  00005B46  5470              rts
