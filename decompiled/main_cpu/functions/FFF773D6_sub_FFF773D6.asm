; ============================================================================
; Function: sub_FFF773D6
; Address:  0xFFF773D6 - 0xFFF773E7 (size=17 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF72DDC (sub_FFF72CBC) [Code_Near_Call]
;   <- 0xFFF72E3B (sub_FFF72CBC) [Code_Near_Call]
;   <- 0xFFF72F11 (sub_FFF72E94) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF76F15 (sub_FFF76F15) [Code_Near_Jump]
; ============================================================================

sub_FFF773D6:
  ; XREF IN: 0xFFF72DDC(Code_Near_Call), 0xFFF72E3B(Code_Near_Call), 0xFFF72F11(Code_Near_Call)
  FFF773D6  B894              movu.w  4[r1], r4
  FFF773D8  7A84              bclr    #8, r4
  FFF773DA  9094              mov.w   r4, 4[r1]
  FFF773DC  7C94              btst    #9, r4
  FFF773DE  10                beq.s   loc_FFF773E6  ; XREF OUT: 0xFFF773E6:loc_FFF773E6
  FFF773DF  7A94              bclr    #9, r4
  FFF773E1  9094              mov.w   r4, 4[r1]
  FFF773E3  3832FB            bra.w   sub_FFF76F15  ; XREF OUT: 0xFFF76F15:sub_FFF76F15
loc_FFF773E6:
  ; XREF IN: 0xFFF773DE(Code_Near_Jump)
  FFF773E6  02                rts
