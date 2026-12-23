; ============================================================================
; Function: sub_FFF407CE
; Address:  0xFFF407CE - 0xFFF407D2 (size=4 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF18E17 (sub_FFF18D60) [Code_Near_Call]
;   <- 0xFFF36A4F (sub_FFF3698E) [Code_Near_Call]
;   <- 0xFFF36AA8 (sub_FFF3698E) [Code_Near_Call]
;   <- 0xFFF36B97 (sub_FFF3698E) [Code_Near_Call]
;   <- 0xFFF3A322 (sub_FFF3A24B) [Code_Near_Call]
;   <- 0xFFF3A3B0 (sub_FFF3A24B) [Code_Near_Call]
;   <- 0xFFF3A4CF (sub_FFF3A24B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF40A09 (sub_FFF40A09) [Code_Near_Jump]
; ============================================================================

sub_FFF407CE:
  ; XREF IN: 0xFFF18E17(Code_Near_Call), 0xFFF36A4F(Code_Near_Call), 0xFFF36AA8(Code_Near_Call), 0xFFF36B97(Code_Near_Call), 0xFFF3A322(Code_Near_Call), 0xFFF3A3B0(Code_Near_Call), 0xFFF3A4CF(Code_Near_Call)
  FFF407CE  043B0200          bra.a   sub_FFF40A09  ; XREF OUT: 0xFFF40A09:sub_FFF40A09
