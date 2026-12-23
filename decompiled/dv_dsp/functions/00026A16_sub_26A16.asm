; ============================================================================
; Function: sub_26A16
; Address:  0x00026A16 - 0x00026A31 (size=27 bytes, chunks=1)
; Callers (1):
;   <- 0x00016D96 (sub_16D94) [Code_Near_Call]
; ============================================================================

sub_26A16:
  ; XREF IN: 0x00016D96(Code_Near_Call)
  00026A16  E60100            mov     #0, *AR0
  00026A19  E61300            mov     #0, *AR0(short(#1))
  00026A1C  E61500            mov     #0, *AR0(short(#2))
  00026A1F  E61700            mov     #0, *AR0(short(#3))
  00026A22  3C04              mov     #0, T0
  00026A24  E60D000008        mov     #0, *AR0(#8)
  00026A29  E61B08            mov     #8, *AR0(short(#5))
  00026A2C  E6190A            mov     #0Ah, *AR0(short(#4))
  00026A2F  4804              ret
