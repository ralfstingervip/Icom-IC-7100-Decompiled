; ============================================================================
; Function: sub_FFF0A7C2
; Address:  0xFFF0A7C2 - 0xFFF0A7CD (size=11 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF07836 (sub_FFF07836) [Code_Near_Jump]
; ============================================================================

sub_FFF0A7C2:
  ; XREF IN: 0xFFF7DB1C(Data_Offset)
  FFF0A7C2  FB52C3890000      mov.l   #byte_89C3, r5  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0A7C8  B0D9              movu.b  3[r5], r1
  FFF0A7CA  386CD0            bra.w   sub_FFF07836  ; XREF OUT: 0xFFF07836:sub_FFF07836
