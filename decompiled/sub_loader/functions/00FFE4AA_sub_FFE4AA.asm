; ============================================================================
; Function: sub_FFE4AA
; Address:  0x00FFE4AA - 0x00FFE53E (size=148 bytes, chunks=1)
; Callers (1):
;   <- 0x00FFE2BE (sub_FFE2A8) [Code_Near_Call]
; Callees (1):
;   -> 0x00FFE458 (sub_FFE458) [Code_Near_Call]
; ============================================================================

sub_FFE4AA:
  ; XREF IN: 0x00FFE2BE(Code_Near_Call)
  00FFE4AA  01106DF2          stm.l   er2-er3, @-sp
  00FFE4AE  01206DF4          stm.l   er4-er6, @-sp
  00FFE4B2  1B97              subs    #4, sp
  00FFE4B4  0F83              mov.l   er0, er3
  00FFE4B6  FE01              mov.b   #1, r6l
  00FFE4B8  1AD5              sub.l   er5, er5
  00FFE4BA  FD04              mov.b   #4, r5l
  00FFE4BC  0A85              add.l   er0, er5
  00FFE4BE  1A91              sub.l   er1, er1
  00FFE4C0  6E090001          mov.b   @(1:16,er0), r1l
  00FFE4C4  0F92              mov.l   er1, er2
  00FFE4C6  0D2A              mov.w   r2, e2
  00FFE4C8  1922              sub.w   r2, r2
  00FFE4CA  6E090002          mov.b   @(2:16,er0), r1l
  00FFE4CE  1071              shll.l  #2, er1
  00FFE4D0  1071              shll.l  #2, er1
  00FFE4D2  1071              shll.l  #2, er1
  00FFE4D4  1071              shll.l  #2, er1
  00FFE4D6  0A92              add.l   er1, er2
  00FFE4D8  1A80              sub.l   er0, er0
  00FFE4DA  6E380003          mov.b   @(3:16,er3), r0l
  00FFE4DE  0A82              add.l   er0, er2
  00FFE4E0  0FA4              mov.l   er2, er4
  00FFE4E2  1933              sub.w   r3, r3
  00FFE4E4  010069F5          mov.l   er5, @sp
loc_FFE4E8:
  ; XREF IN: 0x00FFE52E(Code_Near_Jump)
  00FFE4E8  790B0001          mov.w   #1, e3
  00FFE4EC  0FC1              mov.l   er4, er1
  00FFE4EE  01006970          mov.l   @sp, er0
  00FFE4F2  5EFFE458          jsr     sub_FFE458:24  ; XREF OUT: 0x00FFE458:sub_FFE458
  00FFE4F6  0C88              mov.b   r0l, r0l
  00FFE4F8  4626              bne     loc_FFE520:8  ; XREF OUT: 0x00FFE520:loc_FFE520
  00FFE4FA  0FC2              mov.l   er4, er2
  00FFE4FC  1999              sub.w   e1, e1
loc_FFE4FE:
  ; XREF IN: 0x00FFE514(Code_Near_Jump)
  00FFE4FE  6829              mov.b   @er2, r1l
  00FFE500  0D90              mov.w   e1, r0
  00FFE502  1770              extu.l  er0
  00FFE504  0AD0              add.l   er5, er0
  00FFE506  6801              mov.b   @er0, r1h
  00FFE508  1C19              cmp.b   r1h, r1l
  00FFE50A  460A              bne     loc_FFE516:8  ; XREF OUT: 0x00FFE516:loc_FFE516
  00FFE50C  0B72              inc.l   #1, er2
  00FFE50E  0B59              inc.w   #1, e1
  00FFE510  79290100          cmp.w   #0x100, e1
  00FFE514  45E8              bcs     loc_FFE4FE:8  ; XREF OUT: 0x00FFE4FE:loc_FFE4FE
loc_FFE516:
  ; XREF IN: 0x00FFE50A(Code_Near_Jump)
  00FFE516  79290100          cmp.w   #0x100, e1
  00FFE51A  4608              bne     loc_FFE524:8  ; XREF OUT: 0x00FFE524:loc_FFE524
  00FFE51C  19BB              sub.w   e3, e3
  00FFE51E  4004              bra     loc_FFE524:8  ; XREF OUT: 0x00FFE524:loc_FFE524
loc_FFE520:
  ; XREF IN: 0x00FFE4F8(Code_Near_Jump)
  00FFE520  A802              cmp.b   #2, r0l
  00FFE522  470C              beq     loc_FFE530:8  ; XREF OUT: 0x00FFE530:loc_FFE530
loc_FFE524:
  ; XREF IN: 0x00FFE51A(Code_Near_Jump), 0x00FFE51E(Code_Near_Jump)
  00FFE524  0DBB              mov.w   e3, e3
  00FFE526  4604              bne     loc_FFE52C:8  ; XREF OUT: 0x00FFE52C:loc_FFE52C
  00FFE528  18EE              sub.b   r6l, r6l
  00FFE52A  4004              bra     loc_FFE530:8  ; XREF OUT: 0x00FFE530:loc_FFE530
loc_FFE52C:
  ; XREF IN: 0x00FFE526(Code_Near_Jump)
  00FFE52C  0B53              inc.w   #1, r3
  00FFE52E  47B8              beq     loc_FFE4E8:8  ; XREF OUT: 0x00FFE4E8:loc_FFE4E8
loc_FFE530:
  ; XREF IN: 0x00FFE522(Code_Near_Jump), 0x00FFE52A(Code_Near_Jump)
  00FFE530  0CE8              mov.b   r6l, r0l
  00FFE532  0B97              adds    #4, sp
  00FFE534  01206D76          ldm.l   @sp+, er4-er6
  00FFE538  01106D73          ldm.l   @sp+, er2-er3
  00FFE53C  5470              rts
