; ============================================================================
; Function: sub_FFF0C01C
; Address:  0xFFF0C01C - 0xFFF0C03A (size=30 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1D2CB (sub_FFF1CF3E) [Code_Near_Call]
;   <- 0xFFF1D43E (sub_FFF1D432) [Code_Near_Call]
; ============================================================================

sub_FFF0C01C:
  ; XREF IN: 0xFFF1D2CB(Code_Near_Call), 0xFFF1D43E(Code_Near_Call)
  FFF0C01C  FB523B8A0000      mov.l   #byte_8A3B, r5  ; XREF OUT: 0x00008A3B:byte_8A3B
  FFF0C022  6611              mov.l   #1, r1
  FFF0C024  F453              btst    #3, [r5].b
  FFF0C026  2113              bne.b   loc_FFF0C039  ; XREF OUT: 0xFFF0C039:loc_FFF0C039
  FFF0C028  F455              btst    #5, [r5].b
  FFF0C02A  210F              bne.b   loc_FFF0C039  ; XREF OUT: 0xFFF0C039:loc_FFF0C039
  FFF0C02C  FB423F8A0000      mov.l   #byte_8A3F, r4  ; XREF OUT: 0x00008A3F:byte_8A3F
  FFF0C032  5845              movu.b  [r4], r5
  FFF0C034  6105              cmp     #0, r5
  FFF0C036  1B                bne.s   loc_FFF0C039  ; XREF OUT: 0xFFF0C039:loc_FFF0C039
  FFF0C037  6601              mov.l   #0, r1
loc_FFF0C039:
  ; XREF IN: 0xFFF0C026(Code_Near_Jump), 0xFFF0C02A(Code_Near_Jump), 0xFFF0C036(Code_Near_Jump)
  FFF0C039  02                rts
