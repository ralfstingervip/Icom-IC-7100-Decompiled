; ============================================================================
; Function: sub_FFF1262B
; Address:  0xFFF1262B - 0xFFF12643 (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0EA94 (sub_FFF0EA34) [Code_Near_Call]
; ============================================================================

sub_FFF1262B:
  ; XREF IN: 0xFFF0EA94(Code_Near_Call)
  FFF1262B  FB52D0040000      mov.l   #byte_4D0, r5  ; XREF OUT: 0x000004D0:byte_4D0
  FFF12631  6601              mov.l   #0, r1
  FFF12633  F55601            btst    #6, 1[r5].b
  FFF12636  210C              bne.b   loc_FFF12642  ; XREF OUT: 0xFFF12642:loc_FFF12642
  FFF12638  B35C              movu.b  0Dh[r5], r4
  FFF1263A  6144              cmp     #4, r4
  FFF1263C  14                beq.s   loc_FFF12640  ; XREF OUT: 0xFFF12640:loc_FFF12640
  FFF1263D  6154              cmp     #5, r4
  FFF1263F  1B                bne.s   loc_FFF12642  ; XREF OUT: 0xFFF12642:loc_FFF12642
loc_FFF12640:
  ; XREF IN: 0xFFF1263C(Code_Near_Jump)
  FFF12640  6611              mov.l   #1, r1
loc_FFF12642:
  ; XREF IN: 0xFFF12636(Code_Near_Jump), 0xFFF1263F(Code_Near_Jump)
  FFF12642  02                rts
