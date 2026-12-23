; ============================================================================
; Function: sub_FFF645D0
; Address:  0xFFF645D0 - 0xFFF645EF (size=31 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF00650 (sub_FFF00650) [Code_Near_Jump]
; ============================================================================

sub_FFF645D0:
  FFF645D0  FB4234190000      mov.l   #byte_1934, r4  ; XREF OUT: 0x00001934:byte_1934
  FFF645D6  EC45              mov.l   [r4], r5
  FFF645D8  FB4238190000      mov.l   #byte_1938, r4  ; XREF OUT: 0x00001938:byte_1938
  FFF645DE  E345              mov.l   r5, [r4]
  FFF645E0  FB42AA160100      mov.l   #byte_116AA, r4  ; XREF OUT: 0x000116AA:byte_116AA
  FFF645E6  F84405            mov.b   #5, [r4]
  FFF645E9  66C1              mov.l   #0Ch, r1
  FFF645EB  0465C0F9          bra.a   sub_FFF00650  ; XREF OUT: 0xFFF00650:sub_FFF00650
