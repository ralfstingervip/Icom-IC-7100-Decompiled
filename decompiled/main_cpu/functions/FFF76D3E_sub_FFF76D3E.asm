; ============================================================================
; Function: sub_FFF76D3E
; Address:  0xFFF76D3E - 0xFFF76D44 (size=6 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF76D82 (sub_FFF76D76) [Code_Near_Call]
;   <- 0xFFF76DF9 (sub_FFF76DE7) [Code_Near_Call]
;   <- 0xFFF76EB3 (sub_FFF76EA5) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF7A551 (sub_FFF7A551) [Code_Near_Call]
;   -> 0xFFF76D24 (sub_FFF76D24) [Code_Near_Jump]
; ============================================================================

sub_FFF76D3E:
  ; XREF IN: 0xFFF76D82(Code_Near_Call), 0xFFF76DF9(Code_Near_Call), 0xFFF76EB3(Code_Near_Call)
  FFF76D3E  05133800          bsr.a   sub_FFF7A551  ; XREF OUT: 0xFFF7A551:sub_FFF7A551
  FFF76D42  2EE2              bra.b   sub_FFF76D24  ; XREF OUT: 0xFFF76D24:sub_FFF76D24
