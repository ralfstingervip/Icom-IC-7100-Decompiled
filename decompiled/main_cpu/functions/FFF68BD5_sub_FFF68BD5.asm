; ============================================================================
; Function: sub_FFF68BD5
; Address:  0xFFF68BD5 - 0xFFF68BD7 (size=2 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF63993 (sub_FFF6386A) [Code_Near_Call]
;   <- 0xFFF67369 (sub_FFF67337) [Code_Near_Call]
;   <- 0xFFF6A0F9 (sub_FFF6A016) [Code_Near_Call]
;   <- 0xFFF6A6C1 (sub_FFF6A2BA) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF68BB4 (sub_FFF68BB4) [Code_Near_Jump]
; ============================================================================

sub_FFF68BD5:
  ; XREF IN: 0xFFF63993(Code_Near_Call), 0xFFF67369(Code_Near_Call), 0xFFF6A0F9(Code_Near_Call), 0xFFF6A6C1(Code_Near_Call)
  FFF68BD5  2EDF              bra.b   sub_FFF68BB4  ; XREF OUT: 0xFFF68BB4:sub_FFF68BB4
