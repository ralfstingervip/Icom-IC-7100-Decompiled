; ============================================================================
; Function: sub_FFF4DE82
; Address:  0xFFF4DE82 - 0xFFF4DE97 (size=21 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4EB10 (sub_FFF4EAF2) [Code_Near_Call]
;   <- 0xFFF4EB18 (sub_FFF4EAF2) [Code_Near_Call]
; ============================================================================

sub_FFF4DE82:
  ; XREF IN: 0xFFF4EB10(Code_Near_Call), 0xFFF4EB18(Code_Near_Call)
  FFF4DE82  FB42ADD50000      mov.l   #byte_D5AD, r4  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF4DE88  5844              movu.b  [r4], r4
  FFF4DE8A  FB52CDD30000      mov.l   #byte_D3CD, r5  ; XREF OUT: 0x0000D3CD:byte_D3CD
  FFF4DE90  751424            mul     #24h, r4 ; '$'
  FFF4DE93  FEC451            movu.b  [r4, r5], r1
  FFF4DE96  02                rts
