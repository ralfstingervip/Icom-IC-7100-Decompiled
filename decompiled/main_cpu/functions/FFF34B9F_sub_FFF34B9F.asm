; ============================================================================
; Function: sub_FFF34B9F
; Address:  0xFFF34B9F - 0xFFF34BC4 (size=37 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF136BE (sub_FFF1366C) [Code_Near_Call]
; ============================================================================

sub_FFF34B9F:
  ; XREF IN: 0xFFF136BE(Code_Near_Call)
  FFF34B9F  FB323C340000      mov.l   #byte_343C, r3  ; XREF OUT: 0x0000343C:byte_343C
  FFF34BA5  5835              movu.b  [r3], r5
  FFF34BA7  6105              cmp     #0, r5
  FFF34BA9  201A              beq.b   loc_FFF34BC3  ; XREF OUT: 0xFFF34BC3:loc_FFF34BC3
  FFF34BAB  B335              movu.b  0Ch[r3], r5
  FFF34BAD  FB423E340000      mov.l   #byte_343E, r4  ; XREF OUT: 0x0000343E:byte_343E
  FFF34BB3  FE0541            mov.b   r1, [r5, r4]
  FFF34BB6  6215              add     #1, r5
  FFF34BB8  8335              mov.b   r5, 0Ch[r3]
  FFF34BBA  5B55              movu.b  r5, r5
  FFF34BBC  61A5              cmp     #0Ah, r5
  FFF34BBE  2305              bltu.b  loc_FFF34BC3  ; XREF OUT: 0xFFF34BC3:loc_FFF34BC3
  FFF34BC0  3C3C00            mov.b   #0, 0Ch[r3]
loc_FFF34BC3:
  ; XREF IN: 0xFFF34BA9(Code_Near_Jump), 0xFFF34BBE(Code_Near_Jump)
  FFF34BC3  02                rts
