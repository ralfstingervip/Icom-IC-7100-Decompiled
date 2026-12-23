; ============================================================================
; Function: sub_FFF21DD7
; Address:  0xFFF21DD7 - 0xFFF21DDB (size=4 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF21D6D (sub_FFF21D6D) [Code_Near_Jump]
; ============================================================================

sub_FFF21DD7:
  ; XREF IN: 0xFFF7F2F4(Data_Offset)
  FFF21DD7  6611              mov.l   #1, r1
  FFF21DD9  2E94              bra.b   sub_FFF21D6D  ; XREF OUT: 0xFFF21D6D:sub_FFF21D6D
