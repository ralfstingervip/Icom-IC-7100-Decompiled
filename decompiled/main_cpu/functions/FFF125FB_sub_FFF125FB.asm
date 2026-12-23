; ============================================================================
; Function: sub_FFF125FB
; Address:  0xFFF125FB - 0xFFF12613 (size=24 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF41D48 (sub_FFF41D48) [Code_Near_Call]
;   <- 0xFFF41D69 (sub_FFF41D65) [Code_Near_Call]
; ============================================================================

sub_FFF125FB:
  ; XREF IN: 0xFFF41D48(Code_Near_Call), 0xFFF41D69(Code_Near_Call)
  FFF125FB  FB52D0040000      mov.l   #byte_4D0, r5  ; XREF OUT: 0x000004D0:byte_4D0
  FFF12601  6601              mov.l   #0, r1
  FFF12603  F55601            btst    #6, 1[r5].b
  FFF12606  210C              bne.b   loc_FFF12612  ; XREF OUT: 0xFFF12612:loc_FFF12612
  FFF12608  B35C              movu.b  0Dh[r5], r4
  FFF1260A  6124              cmp     #2, r4
  FFF1260C  14                beq.s   loc_FFF12610  ; XREF OUT: 0xFFF12610:loc_FFF12610
  FFF1260D  6134              cmp     #3, r4
  FFF1260F  1B                bne.s   loc_FFF12612  ; XREF OUT: 0xFFF12612:loc_FFF12612
loc_FFF12610:
  ; XREF IN: 0xFFF1260C(Code_Near_Jump)
  FFF12610  6611              mov.l   #1, r1
loc_FFF12612:
  ; XREF IN: 0xFFF12606(Code_Near_Jump), 0xFFF1260F(Code_Near_Jump)
  FFF12612  02                rts
