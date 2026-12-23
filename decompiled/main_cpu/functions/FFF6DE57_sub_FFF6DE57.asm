; ============================================================================
; Function: sub_FFF6DE57
; Address:  0xFFF6DE57 - 0xFFF6DE63 (size=12 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF6D71C (sub_FFF6D6CF) [Code_Near_Call]
;   <- 0xFFF6EA8B (sub_FFF6EA3E) [Code_Near_Call]
;   <- 0xFFF6FCDB (sub_FFF6FC00) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF6158E (sub_FFF6158E) [Code_Near_Call]
;   -> 0xFFF6E406 (sub_FFF6E406) [Code_Near_Jump]
; ============================================================================

sub_FFF6DE57:
  ; XREF IN: 0xFFF6D71C(Code_Near_Call), 0xFFF6EA8B(Code_Near_Call), 0xFFF6FCDB(Code_Near_Call)
  FFF6DE57  6602              mov.l   #0, r2
  FFF6DE59  053537FF          bsr.a   sub_FFF6158E  ; XREF OUT: 0xFFF6158E:sub_FFF6158E
  FFF6DE5D  754246            mov.l   #46h, r2 ; 'F'
  FFF6DE60  38A605            bra.w   sub_FFF6E406  ; XREF OUT: 0xFFF6E406:sub_FFF6E406
