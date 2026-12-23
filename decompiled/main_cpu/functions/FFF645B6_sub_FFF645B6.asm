; ============================================================================
; Function: sub_FFF645B6
; Address:  0xFFF645B6 - 0xFFF645D0 (size=26 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF6457D (sub_FFF6457D) [Code_Near_Call]
;   -> 0xFFF00650 (sub_FFF00650) [Code_Near_Jump]
; ============================================================================

sub_FFF645B6:
  FFF645B6  39C7FF            bsr.w   sub_FFF6457D  ; XREF OUT: 0xFFF6457D:sub_FFF6457D
  FFF645B9  FB5238190000      mov.l   #byte_1938, r5  ; XREF OUT: 0x00001938:byte_1938
  FFF645BF  FB42AA160100      mov.l   #byte_116AA, r4  ; XREF OUT: 0x000116AA:byte_116AA
  FFF645C5  E351              mov.l   r1, [r5]
  FFF645C7  F84405            mov.b   #5, [r4]
  FFF645CA  66C1              mov.l   #0Ch, r1
  FFF645CC  0484C0F9          bra.a   sub_FFF00650  ; XREF OUT: 0xFFF00650:sub_FFF00650
