; ============================================================================
; Function: sub_5BE2
; Address:  0x00005BE2 - 0x00005C52 (size=112 bytes, chunks=1)
; Callers (1):
;   <- 0x00004B14 (sub_4272) [Code_Near_Call]
; Callees (1):
;   -> 0x00005B6C (sub_5B6C) [Code_Near_Call]
; ============================================================================

sub_5BE2:
  ; XREF IN: 0x00004B14(Code_Near_Call)
  00005BE2  01106DF2          stm.l   er2-er3, @-sp
  00005BE6  1899              sub.b   r1l, r1l
  00005BE8  7EE07720          bld     #2, @0xFFFFFFE0:8  ; XREF OUT: 0xFFFFFFE0
  00005BEC  6709              bst     #0, r1l
  00005BEE  7A0300FFE12A      mov.l   #dword_FFE12A, er3  ; XREF OUT: 0x00FFE12A:dword_FFE12A
  00005BF4  1800              sub.b   r0h, r0h
  00005BF6  7C307770          bld     #7, @er3  ; XREF OUT: 0x00FFE12A:dword_FFE12A
  00005BFA  6700              bst     #0, r0h
  00005BFC  1C90              cmp.b   r1l, r0h
  00005BFE  4730              beq     loc_5C30:8  ; XREF OUT: 0x00005C30:loc_5C30
  00005C00  1900              sub.w   r0, r0
  00005C02  0D02              mov.w   r0, r2
  00005C04  0C99              mov.b   r1l, r1l
  00005C06  4720              beq     loc_5C28:8  ; XREF OUT: 0x00005C28:loc_5C28
  00005C08  6A08E1D6          mov.b   @0xFFFFE1D6:16, r0l  ; XREF OUT: 0xFFFFE1D6
  00005C0C  7748              bld     #4, r0l
  00005C0E  4518              bcs     loc_5C28:8  ; XREF OUT: 0x00005C28:loc_5C28
  00005C10  0C88              mov.b   r0l, r0l
  00005C12  4A14              bpl     loc_5C28:8  ; XREF OUT: 0x00005C28:loc_5C28
  00005C14  01006B2000FFE0FE  mov.l   @dword_FFE0FE:32, er0  ; XREF OUT: 0x00FFE0FE:dword_FFE0FE
  00005C1C  7A2000000009      cmp.l   #9, er0
  00005C22  4704              beq     loc_5C28:8  ; XREF OUT: 0x00005C28:loc_5C28
  00005C24  79020001          mov.w   #1, r2
loc_5C28:
  ; XREF IN: 0x00005C06(Code_Near_Jump), 0x00005C0E(Code_Near_Jump), 0x00005C12(Code_Near_Jump), 0x00005C22(Code_Near_Jump)
  00005C28  0CA9              mov.b   r2l, r1l
  00005C2A  7709              bld     #0, r1l
  00005C2C  7D306770          bst     #7, @er3
loc_5C30:
  ; XREF IN: 0x00005BFE(Code_Near_Jump)
  00005C30  6A10E1D67350      btst    #5, @0xFFFFE1D6:16  ; XREF OUT: 0xFFFFE1D6
  00005C36  4710              beq     loc_5C48:8  ; XREF OUT: 0x00005C48:loc_5C48
  00005C38  6A18E1D67250      bclr    #5, @0xFFFFE1D6:16  ; XREF OUT: 0xFFFFE1D6
  00005C3E  7D307270          bclr    #7, @er3
  00005C42  6A18E1D77070      bset    #7, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
loc_5C48:
  ; XREF IN: 0x00005C36(Code_Near_Jump)
  00005C48  5E005B6C          jsr     sub_5B6C:24  ; XREF OUT: 0x00005B6C:sub_5B6C
  00005C4C  01106D73          ldm.l   @sp+, er2-er3
  00005C50  5470              rts
