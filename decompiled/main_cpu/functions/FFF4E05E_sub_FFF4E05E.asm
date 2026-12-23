; ============================================================================
; Function: sub_FFF4E05E
; Address:  0xFFF4E05E - 0xFFF4E064 (size=6 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4E4A2 (sub_FFF4E48E) [Code_Near_Call]
;   <- 0xFFF56D95 (sub_FFF56CE8) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF57B0A (sub_FFF57B0A) [Code_Near_Jump]
; ============================================================================

sub_FFF4E05E:
  ; XREF IN: 0xFFF4E4A2(Code_Near_Call), 0xFFF56D95(Code_Near_Call)
  FFF4E05E  62F1              add     #0Fh, r1
  FFF4E060  04AA9A00          bra.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
