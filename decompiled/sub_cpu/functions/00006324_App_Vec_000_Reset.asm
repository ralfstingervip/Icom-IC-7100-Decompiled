; ============================================================================
; Function: App_Vec_000_Reset
; Address:  0x00006324 - 0x00006408 (size=228 bytes, chunks=1)
; Callers (1):
;   <- 0x00004000 (non-func) [Code_Near_Jump]
; Callees (4):
;   -> 0x000044AE (sub_44AE) [Code_Near_Call]
;   -> 0x000044EE (sub_44EE) [Code_Near_Call]
;   -> 0x00004310 (sub_4310) [Code_Near_Call]
;   -> 0x00004272 (sub_4272) [Code_Near_Call]
; ============================================================================

App_Vec_000_Reset:
  ; XREF IN: 0x00004000(Code_Near_Jump), 0x00004000(Data_Offset)
  00006324  01106DF2          stm.l   er2-er3, @-sp
  00006328  01206DF4          stm.l   er4-er6, @-sp
  0000632C  1B97              subs    #4, sp
  0000632E  6A3800FF00007010  bset    #1, @byte_FF0000:32  ; XREF OUT: 0x00FF0000:byte_FF0000
  00006336  F8FF              mov.b   #0xFF, r0l
  00006338  6AA800FF0529      mov.b   r0l, @byte_FF0529:32  ; XREF OUT: 0x00FF0529:byte_FF0529
  0000633E  6AA800FF052A      mov.b   r0l, @byte_FF052A:32  ; XREF OUT: 0x00FF052A:byte_FF052A
  00006344  6AA800FF052B      mov.b   r0l, @byte_FF052B:32  ; XREF OUT: 0x00FF052B:byte_FF052B
  0000634A  6AA800FF052C      mov.b   r0l, @byte_FF052C:32  ; XREF OUT: 0x00FF052C:byte_FF052C
  00006350  6AA800FF052D      mov.b   r0l, @byte_FF052D:32  ; XREF OUT: 0x00FF052D:byte_FF052D
  00006356  6AA800FF052E      mov.b   r0l, @byte_FF052E:32  ; XREF OUT: 0x00FF052E:byte_FF052E
  0000635C  6AA800FF052F      mov.b   r0l, @byte_FF052F:32  ; XREF OUT: 0x00FF052F:byte_FF052F
  00006362  6AA800FF0530      mov.b   r0l, @byte_FF0530:32  ; XREF OUT: 0x00FF0530:byte_FF0530
  00006368  6AA800FF0531      mov.b   r0l, @byte_FF0531:32  ; XREF OUT: 0x00FF0531:byte_FF0531
  0000636E  7A0100FF0524      mov.l   #0xFF0524, er1
  00006374  6818              mov.b   @er1, r0l  ; XREF OUT: 0x00FF0524
  00006376  1888              sub.b   r0l, r0l
  00006378  6898              mov.b   r0l, @er1  ; XREF OUT: 0x00FF0524
  0000637A  5E0044AE          jsr     sub_44AE:24  ; XREF OUT: 0x000044AE:sub_44AE
  0000637E  5E0044EE          jsr     sub_44EE:24  ; XREF OUT: 0x000044EE:sub_44EE
  00006382  7A0000FFE130      mov.l   #unk_FFE130, er0  ; XREF OUT: 0x00FFE130:unk_FFE130
  00006388  1AB3              sub.l   er3, er3
  0000638A  FB12              mov.b   #0x12, r3l
  0000638C  010069F3          mov.l   er3, @sp
  00006390  1911              sub.w   r1, r1
  00006392  7A020000617E      mov.l   #0x617E, er2
  00006398  5D20              jsr     @er2  ; XREF OUT: 0x0000617E:sub_617E
  0000639A  7A0000FFE142      mov.l   #unk_FFE142, er0  ; XREF OUT: 0x00FFE142:unk_FFE142
  000063A0  FB10              mov.b   #0x10, r3l
  000063A2  010069F3          mov.l   er3, @sp
  000063A6  1911              sub.w   r1, r1
  000063A8  5D20              jsr     @er2
  000063AA  7A0000FFE152      mov.l   #unk_FFE152, er0  ; XREF OUT: 0x00FFE152:unk_FFE152
  000063B0  FB22              mov.b   #0x22, r3l ; '"'
  000063B2  010069F3          mov.l   er3, @sp
  000063B6  1911              sub.w   r1, r1
  000063B8  5D20              jsr     @er2
  000063BA  7A0000FFE174      mov.l   #unk_FFE174, er0  ; XREF OUT: 0x00FFE174:unk_FFE174
  000063C0  010069F3          mov.l   er3, @sp
  000063C4  1911              sub.w   r1, r1
  000063C6  5D20              jsr     @er2
  000063C8  7A0000FFE1D6      mov.l   #unk_FFE1D6, er0  ; XREF OUT: 0x00FFE1D6:unk_FFE1D6
  000063CE  FB01              mov.b   #1, r3l
  000063D0  010069F3          mov.l   er3, @sp
  000063D4  1911              sub.w   r1, r1
  000063D6  5D20              jsr     @er2
  000063D8  7A0000FFE1D7      mov.l   #unk_FFE1D7, er0  ; XREF OUT: 0x00FFE1D7:unk_FFE1D7
  000063DE  010069F3          mov.l   er3, @sp
  000063E2  1911              sub.w   r1, r1
  000063E4  5D20              jsr     @er2
  000063E6  7A0000FFE1D8      mov.l   #unk_FFE1D8, er0  ; XREF OUT: 0x00FFE1D8:unk_FFE1D8
  000063EC  010069F3          mov.l   er3, @sp
  000063F0  1911              sub.w   r1, r1
  000063F2  5D20              jsr     @er2
  000063F4  5E004310          jsr     sub_4310:24  ; XREF OUT: 0x00004310:sub_4310
  000063F8  5E004272          jsr     sub_4272:24  ; XREF OUT: 0x00004272:sub_4272
  000063FC  0B97              adds    #4, sp
  000063FE  01206D76          ldm.l   @sp+, er4-er6
  00006402  01106D73          ldm.l   @sp+, er2-er3
  00006406  5470              rts
