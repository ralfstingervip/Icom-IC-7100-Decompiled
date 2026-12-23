; ============================================================================
; Function: sub_FFF386EA
; Address:  0xFFF386EA - 0xFFF386F1 (size=7 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF5521C (sub_FFF5521C) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF386EA:
  ; XREF IN: 0xFFF386F5(Data_Offset)
  FFF386EA  0532CB01          bsr.a   sub_FFF5521C  ; XREF OUT: 0xFFF5521C:sub_FFF5521C
  FFF386EE  38F0EC            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
