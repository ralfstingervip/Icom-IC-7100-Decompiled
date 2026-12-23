; ============================================================================
; Function: sub_FFF0F1BF
; Address:  0xFFF0F1BF - 0xFFF0F1D8 (size=25 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0F216 (sub_FFF0F1D8) [Code_Near_Call]
;   <- 0xFFF0F272 (sub_FFF0F26C) [Code_Near_Call]
;   <- 0xFFF0F2CD (sub_FFF0F289) [Code_Near_Call]
; ============================================================================

sub_FFF0F1BF:
  ; XREF IN: 0xFFF0F216(Code_Near_Call), 0xFFF0F272(Code_Near_Call), 0xFFF0F2CD(Code_Near_Call)
  FFF0F1BF  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF0F1C5  B3CD              movu.b  0Fh[r4], r5
  FFF0F1C7  6601              mov.l   #0, r1
  FFF0F1C9  64F5              and     #0Fh, r5
  FFF0F1CB  F5470E            btst    #7, 0Eh[r4].b
  FFF0F1CE  19                bne.s   loc_FFF0F1D7  ; XREF OUT: 0xFFF0F1D7:loc_FFF0F1D7
  FFF0F1CF  6145              cmp     #4, r5
  FFF0F1D1  14                beq.s   loc_FFF0F1D5  ; XREF OUT: 0xFFF0F1D5:loc_FFF0F1D5
  FFF0F1D2  6155              cmp     #5, r5
  FFF0F1D4  1B                bne.s   loc_FFF0F1D7  ; XREF OUT: 0xFFF0F1D7:loc_FFF0F1D7
loc_FFF0F1D5:
  ; XREF IN: 0xFFF0F1D1(Code_Near_Jump)
  FFF0F1D5  6611              mov.l   #1, r1
loc_FFF0F1D7:
  ; XREF IN: 0xFFF0F1CE(Code_Near_Jump), 0xFFF0F1D4(Code_Near_Jump)
  FFF0F1D7  02                rts
