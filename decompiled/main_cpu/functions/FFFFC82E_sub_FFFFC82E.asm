; ============================================================================
; Function: sub_FFFFC82E
; Address:  0xFFFFC82E - 0xFFFFC83B (size=13 bytes, chunks=1)
; Callers (36):
;   <- 0xFFF05D9B (sub_FFF05D96) [Code_Near_Call]
;   <- 0xFFF05DAB (sub_FFF05D96) [Code_Near_Call]
;   <- 0xFFF05DB1 (sub_FFF05D96) [Code_Near_Call]
;   <- 0xFFF05DBF (sub_FFF05D96) [Code_Near_Call]
;   <- 0xFFF05DC7 (sub_FFF05D96) [Code_Near_Call]
;   <- 0xFFF05DCF (sub_FFF05D96) [Code_Near_Call]
;   <- 0xFFF05DD8 (sub_FFF05D96) [Code_Near_Jump]
;   <- 0xFFF05EC3 (sub_FFF05DDC) [Code_Near_Call]
;   <- 0xFFF05ED3 (sub_FFF05DDC) [Code_Near_Call]
;   <- 0xFFF05ED9 (sub_FFF05DDC) [Code_Near_Call]
;   <- 0xFFF05EDF (sub_FFF05DDC) [Code_Near_Call]
;   <- 0xFFF05EE6 (sub_FFF05DDC) [Code_Near_Call]
;   <- 0xFFF05EED (sub_FFF05DDC) [Code_Near_Call]
;   <- 0xFFF05EFD (sub_FFF05DDC) [Code_Near_Call]
;   <- 0xFFF05F03 (sub_FFF05DDC) [Code_Near_Call]
;   <- 0xFFF05F11 (sub_FFF05DDC) [Code_Near_Call]
;   <- 0xFFF05F1F (sub_FFF05DDC) [Code_Near_Call]
;   <- 0xFFF05F2A (sub_FFF05DDC) [Code_Near_Call]
;   <- 0xFFF060DD (sub_FFF06096) [Code_Near_Call]
;   <- 0xFFF060EE (sub_FFF06096) [Code_Near_Call]
;   <- 0xFFF060F7 (sub_FFF06096) [Code_Near_Call]
;   <- 0xFFF060FD (sub_FFF06096) [Code_Near_Call]
;   <- 0xFFF06104 (sub_FFF06096) [Code_Near_Call]
;   <- 0xFFF06131 (sub_FFF06096) [Code_Near_Call]
;   <- 0xFFFFC6D2 (sub_FFFFC651) [Code_Near_Call]
;   <- 0xFFFFC6E1 (sub_FFFFC651) [Code_Near_Call]
;   <- 0xFFFFC6E6 (sub_FFFFC651) [Code_Near_Call]
;   <- 0xFFFFC6EC (sub_FFFFC651) [Code_Near_Call]
;   <- 0xFFFFC6F2 (sub_FFFFC651) [Code_Near_Call]
;   <- 0xFFFFC6F8 (sub_FFFFC651) [Code_Near_Call]
;   <- 0xFFFFC6FE (sub_FFFFC651) [Code_Near_Call]
;   <- 0xFFFFC842 (sub_FFFFC83B) [Code_Near_Call]
;   <- 0xFFFFC851 (sub_FFFFC83B) [Code_Near_Call]
;   <- 0xFFFFC856 (sub_FFFFC83B) [Code_Near_Call]
;   <- 0xFFFFC85B (sub_FFFFC83B) [Code_Near_Call]
;   <- 0xFFFFC863 (sub_FFFFC83B) [Code_Near_Jump]
; ============================================================================

sub_FFFFC82E:
  ; XREF IN: 0xFFF05D9B(Code_Near_Call), 0xFFF05DAB(Code_Near_Call), 0xFFF05DB1(Code_Near_Call), 0xFFF05DBF(Code_Near_Call), 0xFFF05DC7(Code_Near_Call), 0xFFF05DCF(Code_Near_Call), 0xFFF05DD8(Code_Near_Jump), 0xFFF05EC3(Code_Near_Call), ... (+28)
  FFFFC82E  FB5E488208        mov.l   #SCI1_BASE, r5  ; XREF OUT: 0x00088248:SCI1_BASE
loc_FFFFC833:
  ; XREF IN: 0xFFFFC836(Code_Near_Jump)
  FFFFC833  F55704            btst    #7, 4[r5].b
  FFFFC836  20FD              beq.b   loc_FFFFC833  ; XREF OUT: 0xFFFFC833:loc_FFFFC833
  FFFFC838  80D9              mov.b   r1, 3[r5]
  FFFFC83A  02                rts
