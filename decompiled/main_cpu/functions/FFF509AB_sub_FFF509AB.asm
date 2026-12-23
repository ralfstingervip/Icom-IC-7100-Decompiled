; ============================================================================
; Function: sub_FFF509AB
; Address:  0xFFF509AB - 0xFFF509BE (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2BBB7 (sub_FFF2B8AD) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF519D5 (sub_FFF519D5) [Code_Near_Call]
;   -> 0xFFF5192B (sub_FFF5192B) [Code_Near_Call]
;   -> 0xFFF51A56 (sub_FFF51A56) [Code_Near_Jump]
; ============================================================================

sub_FFF509AB:
  ; XREF IN: 0xFFF2BBB7(Code_Near_Call)
  FFF509AB  5B11              movu.b  r1, r1
  FFF509AD  392810            bsr.w   sub_FFF519D5  ; XREF OUT: 0xFFF519D5:sub_FFF519D5
  FFF509B0  EF12              mov.l   r1, r2
  FFF509B2  FB12680D0000      mov.l   #byte_D68, r1  ; XREF OUT: 0x00000D68:byte_D68
  FFF509B8  39730F            bsr.w   sub_FFF5192B  ; XREF OUT: 0xFFF5192B:sub_FFF5192B
  FFF509BB  389B10            bra.w   sub_FFF51A56  ; XREF OUT: 0xFFF51A56:sub_FFF51A56
