; ============================================================================
; Function: sub_FFF67763
; Address:  0xFFF67763 - 0xFFF67782 (size=31 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF67796 (sub_FFF67782) [Code_Near_Call]
;   <- 0xFFF677D4 (sub_FFF677BA) [Code_Near_Call]
;   <- 0xFFF67E60 (sub_FFF67B96) [Code_Near_Call]
; ============================================================================

sub_FFF67763:
  ; XREF IN: 0xFFF67796(Code_Near_Call), 0xFFF677D4(Code_Near_Call), 0xFFF67E60(Code_Near_Call)
  FFF67763  5F11              movu.w  r1, r1
  FFF67765  5F22              movu.w  r2, r2
  FFF67767  4721              cmp     r2, r1
  FFF67769  1E                bne.s   loc_FFF6776F  ; XREF OUT: 0xFFF6776F:loc_FFF6776F
  FFF6776A  7131FF            add     #-1, r3, r1
  FFF6776D  2E12              bra.b   loc_FFF6777F  ; XREF OUT: 0xFFF6777F:loc_FFF6777F
loc_FFF6776F:
  ; XREF IN: 0xFFF67769(Code_Near_Jump)
  FFF6776F  FF0F12            sub     r1, r2, r15
  FFF67772  4721              cmp     r2, r1
  FFF67774  2B08              ble.b   loc_FFF6777C  ; XREF OUT: 0xFFF6777C:loc_FFF6777C
  FFF67776  FF213F            add     r3, r15, r1
  FFF67779  6011              sub     #1, r1
  FFF6777B  0C                bra.s   loc_FFF6777F  ; XREF OUT: 0xFFF6777F:loc_FFF6777F
loc_FFF6777C:
  ; XREF IN: 0xFFF67774(Code_Near_Jump)
  FFF6777C  71F1FF            add     #-1, r15, r1
loc_FFF6777F:
  ; XREF IN: 0xFFF6776D(Code_Near_Jump), 0xFFF6777B(Code_Near_Jump)
  FFF6777F  5F11              movu.w  r1, r1
  FFF67781  02                rts
