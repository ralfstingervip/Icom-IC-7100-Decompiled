; ============================================================================
; Function: sub_FFF5926D
; Address:  0xFFF5926D - 0xFFF59275 (size=8 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF597CE (sub_FFF597C0) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF59206 (sub_FFF59206) [Code_Near_Jump]
; ============================================================================

sub_FFF5926D:
  ; XREF IN: 0xFFF597CE(Code_Near_Call)
  FFF5926D  FB12D6640000      mov.l   #byte_64D6, r1  ; XREF OUT: 0x000064D6:byte_64D6
  FFF59273  2E93              bra.b   sub_FFF59206  ; XREF OUT: 0xFFF59206:sub_FFF59206
