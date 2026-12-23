; ============================================================================
; Function: sub_FFF6F2F3
; Address:  0xFFF6F2F3 - 0xFFF6F30A (size=23 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6F2BA (sub_FFF6F2B1) [Code_Near_Call]
;   <- 0xFFF6F2E1 (sub_FFF6F2CF) [Code_Near_Call]
; ============================================================================

sub_FFF6F2F3:
  ; XREF IN: 0xFFF6F2BA(Code_Near_Call), 0xFFF6F2E1(Code_Near_Call)
  FFF6F2F3  FB4287270100      mov.l   #byte_12787, r4  ; XREF OUT: 0x00012787:byte_12787
  FFF6F2F9  FB52A1270000      mov.l   #byte_27A1, r5  ; XREF OUT: 0x000027A1:byte_27A1
  FFF6F2FF  C44502            mov.b   [r4], 2[r5]
  FFF6F302  C5450101          mov.b   1[r4], 1[r5]
  FFF6F306  C14502            mov.b   2[r4], [r5]
  FFF6F309  02                rts
