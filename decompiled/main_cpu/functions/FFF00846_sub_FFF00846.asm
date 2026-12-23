; ============================================================================
; Function: sub_FFF00846
; Address:  0xFFF00846 - 0xFFF00865 (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF00880 (sub_FFF00865) [Code_Near_Jump]
; ============================================================================

sub_FFF00846:
  ; XREF IN: 0xFFF00880(Code_Near_Jump)
  FFF00846  B114              movu.b  4[r1], r4
  FFF00848  7554FF            cmp     #-1, r4
  FFF0084B  2019              beq.b   loc_FFF00864  ; XREF OUT: 0xFFF00864:loc_FFF00864
  FFF0084D  EC15              mov.l   [r1], r5
  FFF0084F  4B45              add     r4, r5
  FFF00851  C45104            mov.b   [r5], 4[r1]
  FFF00854  EC15              mov.l   [r1], r5
  FFF00856  4B45              add     r4, r5
  FFF00858  F854FF            mov.b   #-1, [r5]
  FFF0085B  B115              movu.b  4[r1], r5
  FFF0085D  7555FF            cmp     #-1, r5
  FFF00860  1C                bne.s   loc_FFF00864  ; XREF OUT: 0xFFF00864:loc_FFF00864
  FFF00861  3C15FF            mov.b   #-1, 5[r1]
loc_FFF00864:
  ; XREF IN: 0xFFF0084B(Code_Near_Jump), 0xFFF00860(Code_Near_Jump)
  FFF00864  02                rts
