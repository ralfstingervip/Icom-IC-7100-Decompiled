; ============================================================================
; Function: sub_FFF6F470
; Address:  0xFFF6F470 - 0xFFF6F48C (size=28 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF6ED75 (sub_FFF6ED05) [Code_Near_Call]
;   <- 0xFFF6EEA1 (sub_FFF6ED05) [Code_Near_Call]
;   <- 0xFFF6EEFF (sub_FFF6ED05) [Code_Near_Call]
;   <- 0xFFF6EF08 (sub_FFF6ED05) [Code_Near_Call]
;   <- 0xFFF6F181 (sub_FFF6F173) [Code_Near_Call]
;   <- 0xFFF6F4A7 (sub_FFF6F48C) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF6F367 (sub_FFF6F367) [Code_Near_Call]
;   -> 0xFFF6F42F (sub_FFF6F42F) [Code_Near_Call]
;   -> 0xFFF6F4C3 (sub_FFF6F4C3) [Code_Near_Call]
; ============================================================================

sub_FFF6F470:
  ; XREF IN: 0xFFF6ED75(Code_Near_Call), 0xFFF6EEA1(Code_Near_Call), 0xFFF6EEFF(Code_Near_Call), 0xFFF6EF08(Code_Near_Call), 0xFFF6F181(Code_Near_Call), 0xFFF6F4A7(Code_Near_Call)
  FFF6F470  39F7FE            bsr.w   sub_FFF6F367  ; XREF OUT: 0xFFF6F367:sub_FFF6F367
  FFF6F473  39BCFF            bsr.w   sub_FFF6F42F  ; XREF OUT: 0xFFF6F42F:sub_FFF6F42F
  FFF6F476  FB4286270100      mov.l   #byte_12786, r4  ; XREF OUT: 0x00012786:byte_12786
  FFF6F47C  F84400            mov.b   #0, [r4]
  FFF6F47F  394400            bsr.w   sub_FFF6F4C3  ; XREF OUT: 0xFFF6F4C3:sub_FFF6F4C3
  FFF6F482  FB4295270100      mov.l   #byte_12795, r4  ; XREF OUT: 0x00012795:byte_12795
  FFF6F488  F84400            mov.b   #0, [r4]
  FFF6F48B  02                rts
