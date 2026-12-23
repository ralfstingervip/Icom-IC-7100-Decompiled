; ============================================================================
; Function: sub_FFF382D2
; Address:  0xFFF382D2 - 0xFFF382E0 (size=14 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF4BB9C (sub_FFF4BB9C) [Code_Near_Jump]
; ============================================================================

sub_FFF382D2:
  ; XREF IN: 0xFFF382FC(Data_Offset)
  FFF382D2  FB52AC070000      mov.l   #byte_7AC, r5  ; XREF OUT: 0x000007AC:byte_7AC
  FFF382D8  B0D9              movu.b  3[r5], r1
  FFF382DA  6612              mov.l   #1, r2
  FFF382DC  04C03801          bra.a   sub_FFF4BB9C  ; XREF OUT: 0xFFF4BB9C:sub_FFF4BB9C
