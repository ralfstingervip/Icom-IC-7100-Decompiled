; ============================================================================
; Function: sub_FFF59D35
; Address:  0xFFF59D35 - 0xFFF59D52 (size=29 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF59BCD (sub_FFF59B9F) [Code_Near_Call]
;   <- 0xFFF59C30 (sub_FFF59C15) [Code_Near_Call]
;   <- 0xFFF59D98 (sub_FFF59D8B) [Code_Near_Call]
;   <- 0xFFF59DAC (sub_FFF59DA0) [Code_Near_Call]
;   <- 0xFFF59DC0 (sub_FFF59DB4) [Code_Near_Call]
; ============================================================================

sub_FFF59D35:
  ; XREF IN: 0xFFF59BCD(Code_Near_Call), 0xFFF59C30(Code_Near_Call), 0xFFF59D98(Code_Near_Call), 0xFFF59DAC(Code_Near_Call), 0xFFF59DC0(Code_Near_Call)
  FFF59D35  660F              mov.l   #0, r15
  FFF59D37  6614              mov.l   #1, r4
  FFF59D39  5B33              movu.b  r3, r3
loc_FFF59D3B:
  ; XREF IN: 0xFFF59D4D(Code_Near_Jump)
  FFF59D3B  FD3815            movu.b  [r1+], r5
  FFF59D3E  4735              cmp     r3, r5
  FFF59D40  1D                bne.s   loc_FFF59D45  ; XREF OUT: 0xFFF59D45:loc_FFF59D45
  FFF59D41  EF4F              mov.l   r4, r15
  FFF59D43  2E0C              bra.b   loc_FFF59D4F  ; XREF OUT: 0xFFF59D4F:loc_FFF59D4F
loc_FFF59D45:
  ; XREF IN: 0xFFF59D40(Code_Near_Jump)
  FFF59D45  6012              sub     #1, r2
  FFF59D47  5B22              movu.b  r2, r2
  FFF59D49  6214              add     #1, r4
  FFF59D4B  6102              cmp     #0, r2
  FFF59D4D  21EE              bne.b   loc_FFF59D3B  ; XREF OUT: 0xFFF59D3B:loc_FFF59D3B
loc_FFF59D4F:
  ; XREF IN: 0xFFF59D43(Code_Near_Jump)
  FFF59D4F  5BF1              movu.b  r15, r1
  FFF59D51  02                rts
