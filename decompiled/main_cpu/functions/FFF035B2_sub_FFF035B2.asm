; ============================================================================
; Function: sub_FFF035B2
; Address:  0xFFF035B2 - 0xFFF035C6 (size=20 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF035AC (sub_FFF03592) [Code_Near_Call]
; ============================================================================

sub_FFF035B2:
  ; XREF IN: 0xFFF035AC(Code_Near_Call), 0xFFF0359A(Data_Offset)
  FFF035B2  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF035B8  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF035BE  3C4E03            mov.b   #3, 0Eh[r4]
  FFF035C1  F054              bset    #4, [r5].b
  FFF035C3  6601              mov.l   #0, r1
  FFF035C5  02                rts
