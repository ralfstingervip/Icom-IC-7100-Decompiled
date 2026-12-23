; ============================================================================
; Function: sub_FFF56BCE
; Address:  0xFFF56BCE - 0xFFF56BD9 (size=11 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1F4F5 (sub_FFF1F4C7) [Code_Near_Call]
;   <- 0xFFF1F583 (sub_FFF1F4C7) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF56BFF (sub_FFF56BF2) [Code_Near_Jump]
; ============================================================================

sub_FFF56BCE:
  ; XREF IN: 0xFFF1F4F5(Code_Near_Call), 0xFFF1F583(Code_Near_Call)
  FFF56BCE  FB52C4420000      mov.l   #byte_42C4, r5  ; XREF OUT: 0x000042C4:byte_42C4
  FFF56BD4  59516D            movu.b  6Dh[r5], r1
  FFF56BD7  2E28              bra.b   loc_FFF56BFF  ; XREF OUT: 0xFFF56BFF:loc_FFF56BFF
