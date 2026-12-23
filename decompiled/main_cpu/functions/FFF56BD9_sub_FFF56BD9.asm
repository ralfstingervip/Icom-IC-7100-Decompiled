; ============================================================================
; Function: sub_FFF56BD9
; Address:  0xFFF56BD9 - 0xFFF56BE5 (size=12 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1F4F0 (sub_FFF1F4C7) [Code_Near_Call]
;   <- 0xFFF1F57E (sub_FFF1F4C7) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF56C77 (sub_FFF56BF2) [Code_Near_Jump]
; ============================================================================

sub_FFF56BD9:
  ; XREF IN: 0xFFF1F4F0(Code_Near_Call), 0xFFF1F57E(Code_Near_Call)
  FFF56BD9  FB52C4420000      mov.l   #byte_42C4, r5  ; XREF OUT: 0x000042C4:byte_42C4
  FFF56BDF  59516D            movu.b  6Dh[r5], r1
  FFF56BE2  389500            bra.w   loc_FFF56C77  ; XREF OUT: 0xFFF56C77:loc_FFF56C77
