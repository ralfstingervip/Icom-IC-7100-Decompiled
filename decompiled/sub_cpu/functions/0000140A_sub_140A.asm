; ============================================================================
; Function: sub_140A
; Address:  0x0000140A - 0x0000142E (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0x00001534 (sub_1452) [Code_Near_Call]
; Callees (1):
;   -> 0x000013BA (sub_13BA) [Code_Near_Call]
; ============================================================================

sub_140A:
  ; XREF IN: 0x00001534(Code_Near_Call)
  0000140A  01106DF2          stm.l   er2-er3, @-sp
  0000140E  FB01              mov.b   #1, r3l
  00001410  F908              mov.b   #8, r1l
  00001412  55A6              bsr     sub_13BA:8  ; XREF OUT: 0x000013BA:sub_13BA
  00001414  0F82              mov.l   er0, er2
  00001416  7A00000041CD      mov.l   #0x41CD, er0
  0000141C  F908              mov.b   #8, r1l
  0000141E  559A              bsr     sub_13BA:8  ; XREF OUT: 0x000013BA:sub_13BA
  00001420  1F82              cmp.l   er0, er2
  00001422  4502              bcs     loc_1426:8  ; XREF OUT: 0x00001426:loc_1426
  00001424  18BB              sub.b   r3l, r3l
loc_1426:
  ; XREF IN: 0x00001422(Code_Near_Jump)
  00001426  0CB8              mov.b   r3l, r0l
  00001428  01106D73          ldm.l   @sp+, er2-er3
  0000142C  5470              rts
