; ============================================================================
; Function: sub_FFF62244
; Address:  0xFFF62244 - 0xFFF6224F (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF65E8B (sub_FFF65E6F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF62218 (sub_FFF62218) [Code_Near_Jump]
; ============================================================================

sub_FFF62244:
  ; XREF IN: 0xFFF65E8B(Code_Near_Call)
  FFF62244  712328            add     #28h, r2, r3 ; '('
  FFF62247  712224            add     #24h, r2, r2 ; '$'
  FFF6224A  711164            add     #64h, r1, r1 ; 'd'
  FFF6224D  2ECB              bra.b   sub_FFF62218  ; XREF OUT: 0xFFF62218:sub_FFF62218
