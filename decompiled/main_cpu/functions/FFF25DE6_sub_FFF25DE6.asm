; ============================================================================
; Function: sub_FFF25DE6
; Address:  0xFFF25DE6 - 0xFFF25E09 (size=35 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF26685 (sub_FFF2652E) [Code_Near_Call]
; ============================================================================

sub_FFF25DE6:
  ; XREF IN: 0xFFF26685(Code_Near_Call)
  FFF25DE6  FB5282B90000      mov.l   #byte_B982, r5  ; XREF OUT: 0x0000B982:byte_B982
  FFF25DEC  5B11              movu.b  r1, r1
  FFF25DEE  5A54B405          movu.b  5B4h[r5], r4
  FFF25DF2  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25DF8  6101              cmp     #0, r1
  FFF25DFA  18                bne.s   loc_FFF25E02  ; XREF OUT: 0xFFF25E02:loc_FFF25E02
  FFF25DFB  7C04              btst    #0, r4
  FFF25DFD  FCF1522A          bmgeu   #4, 2Ah[r5].b
  FFF25E01  02                rts
loc_FFF25E02:
  ; XREF IN: 0xFFF25DFA(Code_Near_Jump)
  FFF25E02  7C04              btst    #0, r4
  FFF25E04  FCE1522A          bmgeu   #0, 2Ah[r5].b
  FFF25E08  02                rts
