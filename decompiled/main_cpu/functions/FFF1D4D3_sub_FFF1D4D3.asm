; ============================================================================
; Function: sub_FFF1D4D3
; Address:  0xFFF1D4D3 - 0xFFF1D4EB (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C733 (sub_FFF1C721) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Jump]
; ============================================================================

sub_FFF1D4D3:
  ; XREF IN: 0xFFF1C733(Code_Near_Call)
  FFF1D4D3  6605              mov.l   #0, r5
  FFF1D4D5  735190E301        add     #1E390h, r5, r1
  FFF1D4DA  4351              sub     r5, r1
  FFF1D4DC  FB5204F2F7FF      mov.l   #byte_FFF7F204, r5; BE32 data -> 0xFFF9E339  ; XREF OUT: 0xFFF7F204:byte_FFF7F204
  FFF1D4E2  EC52              mov.l   [r5], r2
  FFF1D4E4  754310            mov.l   #10h, r3
  FFF1D4E7  0466A0FF          bra.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
