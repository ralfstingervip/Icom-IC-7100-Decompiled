; ============================================================================
; Function: sub_FFF6C155
; Address:  0xFFF6C155 - 0xFFF6C1AA (size=85 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6C8E0 (sub_FFF6C83B) [Code_Near_Call]
; ============================================================================

sub_FFF6C155:
  ; XREF IN: 0xFFF6C8E0(Code_Near_Call)
  FFF6C155  5B22              movu.b  r2, r2
  FFF6C157  EF13              mov.l   r1, r3
  FFF6C159  6601              mov.l   #0, r1
  FFF6C15B  755264            cmp     #64h, r2 ; 'd'
  FFF6C15E  2A49              bgt.b   loc_FFF6C1A7  ; XREF OUT: 0xFFF6C1A7:loc_FFF6C1A7
  FFF6C160  EF24              mov.l   r2, r4
  FFF6C162  FD748464          div     #64h, r4 ; 'd'
  FFF6C166  6104              cmp     #0, r4
  FFF6C168  11                beq.s   loc_FFF6C171  ; XREF OUT: 0xFFF6C171:loc_FFF6C171
  FFF6C169  714530            add     #30h, r4, r5 ; '0'
  FFF6C16C  FD2035            mov.b   r5, [r3+]
  FFF6C16F  6611              mov.l   #1, r1
loc_FFF6C171:
  ; XREF IN: 0xFFF6C168(Code_Near_Jump)
  FFF6C171  EF25              mov.l   r2, r5
  FFF6C173  FD74850A          div     #0Ah, r5
  FFF6C177  6105              cmp     #0, r5
  FFF6C179  201A              beq.b   loc_FFF6C193  ; XREF OUT: 0xFFF6C193:loc_FFF6C193
  FFF6C17B  EF24              mov.l   r2, r4
  FFF6C17D  FD748464          div     #64h, r4 ; 'd'
  FFF6C181  751464            mul     #64h, r4 ; 'd'
  FFF6C184  FF0542            sub     r4, r2, r5
  FFF6C187  FD74850A          div     #0Ah, r5
  FFF6C18B  715530            add     #30h, r5, r5 ; '0'
  FFF6C18E  FD2035            mov.b   r5, [r3+]
  FFF6C191  6211              add     #1, r1
loc_FFF6C193:
  ; XREF IN: 0xFFF6C179(Code_Near_Jump)
  FFF6C193  EF25              mov.l   r2, r5
  FFF6C195  FD74850A          div     #0Ah, r5
  FFF6C199  63A5              mul     #0Ah, r5
  FFF6C19B  4352              sub     r5, r2
  FFF6C19D  712530            add     #30h, r2, r5 ; '0'
  FFF6C1A0  C335              mov.b   r5, [r3]
  FFF6C1A2  3C3125            mov.b   #25h, 1[r3] ; '%'
  FFF6C1A5  6221              add     #2, r1
loc_FFF6C1A7:
  ; XREF IN: 0xFFF6C15E(Code_Near_Jump)
  FFF6C1A7  5B11              movu.b  r1, r1
  FFF6C1A9  02                rts
