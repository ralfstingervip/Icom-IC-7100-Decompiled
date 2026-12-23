; ============================================================================
; Function: sub_FFF0361A
; Address:  0xFFF0361A - 0xFFF0362E (size=20 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF03614 (sub_FFF035FA) [Code_Near_Call]
; ============================================================================

sub_FFF0361A:
  ; XREF IN: 0xFFF03614(Code_Near_Call), 0xFFF03602(Data_Offset)
  FFF0361A  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF03620  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF03626  3C4E02            mov.b   #2, 0Eh[r4]
  FFF03629  F054              bset    #4, [r5].b
  FFF0362B  6601              mov.l   #0, r1
  FFF0362D  02                rts
