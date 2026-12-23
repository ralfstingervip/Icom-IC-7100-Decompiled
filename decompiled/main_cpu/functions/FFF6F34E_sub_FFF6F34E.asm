; ============================================================================
; Function: sub_FFF6F34E
; Address:  0xFFF6F34E - 0xFFF6F367 (size=25 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6F2C6 (sub_FFF6F2B1) [Code_Near_Call]
; ============================================================================

sub_FFF6F34E:
  ; XREF IN: 0xFFF6F2C6(Code_Near_Call)
  FFF6F34E  FB52BCD50000      mov.l   #byte_D5BC, r5  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF6F354  5855              movu.b  [r5], r5
  FFF6F356  FB42A0270000      mov.l   #byte_27A0, r4  ; XREF OUT: 0x000027A0:byte_27A0
  FFF6F35C  751564            mul     #64h, r5 ; 'd'
  FFF6F35F  FD7885FF00        div     #0FFh, r5
  FFF6F364  8345              mov.b   r5, 0Ch[r4]
  FFF6F366  02                rts
