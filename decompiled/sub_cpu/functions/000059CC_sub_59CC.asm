; ============================================================================
; Function: sub_59CC
; Address:  0x000059CC - 0x00005A46 (size=122 bytes, chunks=1)
; Callers (1):
;   <- 0x00004308 (sub_4272) [Code_Near_Call]
; Callees (2):
;   -> 0x0000617E (sub_617E) [Code_Near_Call]
;   -> 0x00004418 (sub_4418) [Code_Near_Call]
; ============================================================================

sub_59CC:
  ; XREF IN: 0x00004308(Code_Near_Call)
  000059CC  01006DF2          push.l  er2
  000059D0  1B97              subs    #4, sp
  000059D2  7A0000FFE1DB      mov.l   #unk_FFE1DB, er0  ; XREF OUT: 0x00FFE1DB:unk_FFE1DB
  000059D8  1AA2              sub.l   er2, er2
  000059DA  FA7B              mov.b   #0x7B, r2l ; '{'
  000059DC  010069F2          mov.l   er2, @sp
  000059E0  1911              sub.w   r1, r1
  000059E2  5E00617E          jsr     sub_617E:24  ; XREF OUT: 0x0000617E:sub_617E
  000059E6  7A0000FFE196      mov.l   #byte_FFE196, er0  ; XREF OUT: 0x00FFE196:byte_FFE196
  000059EC  FA3E              mov.b   #0x3E, r2l ; '>'
  000059EE  010069F2          mov.l   er2, @sp
  000059F2  1911              sub.w   r1, r1
  000059F4  5E00617E          jsr     sub_617E:24  ; XREF OUT: 0x0000617E:sub_617E
  000059F8  1811              sub.b   r1h, r1h
  000059FA  6A81E1DA          mov.b   r1h, @0xFFFFE1DA:16  ; XREF OUT: 0xFFFFE1DA
  000059FE  7FDD7250          bclr    #5, @0xFFFFFFDD:8  ; XREF OUT: 0xFFFFFFDD
  00005A02  6AA100FF0562      mov.b   r1h, @dword_FF0562:32  ; XREF OUT: 0x00FF0562:dword_FF0562
  00005A08  F840              mov.b   #0x40, r0l ; '@'
  00005A0A  7A0200FF0065      mov.l   #byte_FF0065, er2  ; XREF OUT: 0x00FF0065:byte_FF0065
  00005A10  68A8              mov.b   r0l, @er2  ; XREF OUT: 0x00FF0065:byte_FF0065
  00005A12  7A0000FF004B      mov.l   #byte_FF004B, er0  ; XREF OUT: 0x00FF004B:byte_FF004B
  00005A18  6809              mov.b   @er0, r1l  ; XREF OUT: 0x00FF004B:byte_FF004B
  00005A1A  E9F8              and.b   #0xF8, r1l
  00005A1C  C903              or.b    #3, r1l
  00005A1E  E98F              and.b   #0x8F, r1l
  00005A20  C930              or.b    #0x30, r1l
  00005A22  6889              mov.b   r1l, @er0  ; XREF OUT: 0x00FF004B:byte_FF004B
  00005A24  68A1              mov.b   r1h, @er2  ; XREF OUT: 0x00FF0065:byte_FF0065
  00005A26  79000302          mov.w   #0x302, r0
  00005A2A  F901              mov.b   #1, r1l
  00005A2C  5E004418          jsr     sub_4418:24  ; XREF OUT: 0x00004418:sub_4418
  00005A30  7A0000FF0002      mov.l   #0xFF0002, er0
  00005A36  7D007060          bset    #6, @er0  ; XREF OUT: 0x00FF0002
  00005A3A  7D007070          bset    #7, @er0  ; XREF OUT: 0x00FF0002
  00005A3E  0B97              adds    #4, sp
  00005A40  01006D72          pop.l   er2
  00005A44  5470              rts
