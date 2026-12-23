; ============================================================================
; Function: sub_FFF035E6
; Address:  0xFFF035E6 - 0xFFF035FA (size=20 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF035E0 (sub_FFF035C6) [Code_Near_Call]
; ============================================================================

sub_FFF035E6:
  ; XREF IN: 0xFFF035E0(Code_Near_Call), 0xFFF035CE(Data_Offset)
  FFF035E6  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF035EC  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF035F2  3C4E01            mov.b   #1, 0Eh[r4]
  FFF035F5  F054              bset    #4, [r5].b
  FFF035F7  6601              mov.l   #0, r1
  FFF035F9  02                rts
