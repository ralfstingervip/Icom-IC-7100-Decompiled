; ============================================================================
; Function: sub_FFF4B1E9
; Address:  0xFFF4B1E9 - 0xFFF4B21E (size=53 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4B220 (sub_FFF4B21E) [Code_Near_Call]
; ============================================================================

sub_FFF4B1E9:
  ; XREF IN: 0xFFF4B220(Code_Near_Call)
  FFF4B1E9  B01A              movu.b  1[r1], r2
  FFF4B1EB  6605              mov.l   #0, r5
  FFF4B1ED  755221            cmp     #21h, r2 ; '!'
  FFF4B1F0  292B              blt.b   loc_FFF4B21B  ; XREF OUT: 0xFFF4B21B:loc_FFF4B21B
  FFF4B1F2  75527E            cmp     #7Eh, r2 ; '~'
  FFF4B1F5  2A26              bgt.b   loc_FFF4B21B  ; XREF OUT: 0xFFF4B21B:loc_FFF4B21B
  FFF4B1F7  5815              movu.b  [r1], r5
  FFF4B1F9  FB129C3DF8FF      mov.l   #unk_FFF83D9C, r1  ; XREF OUT: 0xFFF83D9C:unk_FFF83D9C
  FFF4B1FF  75552F            cmp     #2Fh, r5 ; '/'
  FFF4B202  FCDB41            scne.l  r4
  FFF4B205  7125DF            add     #-21h, r2, r5
  FFF4B208  76146804          mul     #468h, r4
  FFF4B20C  63C5              mul     #0Ch, r5
  FFF4B20E  4B45              add     r4, r5
  FFF4B210  4B15              add     r1, r5
  FFF4B212  5854              movu.b  [r5], r4
  FFF4B214  755441            cmp     #41h, r4 ; 'A'
  FFF4B217  1C                bne.s   loc_FFF4B21B  ; XREF OUT: 0xFFF4B21B:loc_FFF4B21B
  FFF4B218  71150C            add     #0Ch, r1, r5
loc_FFF4B21B:
  ; XREF IN: 0xFFF4B1F0(Code_Near_Jump), 0xFFF4B1F5(Code_Near_Jump), 0xFFF4B217(Code_Near_Jump)
  FFF4B21B  EF51              mov.l   r5, r1
  FFF4B21D  02                rts
