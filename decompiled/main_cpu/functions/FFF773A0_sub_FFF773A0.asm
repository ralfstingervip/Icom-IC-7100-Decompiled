; ============================================================================
; Function: sub_FFF773A0
; Address:  0xFFF773A0 - 0xFFF773BB (size=27 bytes, chunks=1)
; Callers (13):
;   <- 0xFFF72307 (sub_FFF7220D) [Code_Near_Call]
;   <- 0xFFF72362 (sub_FFF7220D) [Code_Near_Call]
;   <- 0xFFF7351B (sub_FFF73486) [Code_Near_Call]
;   <- 0xFFF73A5D (sub_FFF738C0) [Code_Near_Call]
;   <- 0xFFF7467C (sub_FFF745AD) [Code_Near_Call]
;   <- 0xFFF74862 (sub_FFF747FB) [Code_Near_Call]
;   <- 0xFFF7497C (sub_FFF748B9) [Code_Near_Call]
;   <- 0xFFF74B13 (sub_FFF74A9C) [Code_Near_Call]
;   <- 0xFFF74B82 (sub_FFF74B29) [Code_Near_Call]
;   <- 0xFFF74B91 (sub_FFF74B29) [Code_Near_Call]
;   <- 0xFFF7735D (sub_FFF772ED) [Code_Near_Call]
;   <- 0xFFF77ACA (sub_FFF77A28) [Code_Near_Call]
;   <- 0xFFF77AF6 (sub_FFF77A28) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF76F15 (sub_FFF76F15) [Code_Near_Jump]
; ============================================================================

sub_FFF773A0:
  ; XREF IN: 0xFFF72307(Code_Near_Call), 0xFFF72362(Code_Near_Call), 0xFFF7351B(Code_Near_Call), 0xFFF73A5D(Code_Near_Call), 0xFFF7467C(Code_Near_Call), 0xFFF74862(Code_Near_Call), 0xFFF7497C(Code_Near_Call), 0xFFF74B13(Code_Near_Call), ... (+5)
  FFF773A0  EC13              mov.l   [r1], r3
  FFF773A2  76222004          and     #420h, r2
  FFF773A6  B934              movu.w  8[r3], r4
  FFF773A8  5724              or      r2, r4
  FFF773AA  7A94              bclr    #9, r4
  FFF773AC  9134              mov.w   r4, 8[r3]
  FFF773AE  7CE4              btst    #0Eh, r4
  FFF773B0  12                beq.s   loc_FFF773BA  ; XREF OUT: 0xFFF773BA:loc_FFF773BA
  FFF773B1  7AE4              bclr    #0Eh, r4
  FFF773B3  9134              mov.w   r4, 8[r3]
  FFF773B5  EF31              mov.l   r3, r1
  FFF773B7  385EFB            bra.w   sub_FFF76F15  ; XREF OUT: 0xFFF76F15:sub_FFF76F15
loc_FFF773BA:
  ; XREF IN: 0xFFF773B0(Code_Near_Jump)
  FFF773BA  02                rts
