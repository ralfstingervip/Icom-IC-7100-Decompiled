; ============================================================================
; Function: sub_FFF5C6CB
; Address:  0xFFF5C6CB - 0xFFF5C6E0 (size=21 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BFB6 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5C69E (sub_FFF5C69E) [Code_Near_Jump]
; ============================================================================

sub_FFF5C6CB:
  ; XREF IN: 0xFFF1BFB6(Code_Near_Call)
  FFF5C6CB  FB42A0120000      mov.l   #byte_12A0, r4  ; XREF OUT: 0x000012A0:byte_12A0
  FFF5C6D1  F9448C01          mov.b   #1, 8Ch[r4]
  FFF5C6D5  FB4225150100      mov.l   #byte_11525, r4  ; XREF OUT: 0x00011525:byte_11525
  FFF5C6DB  F84500            mov.w   #0, [r4]
  FFF5C6DE  2EC0              bra.b   sub_FFF5C69E  ; XREF OUT: 0xFFF5C69E:sub_FFF5C69E
