; ============================================================================
; Function: sub_FFF2822F
; Address:  0xFFF2822F - 0xFFF2824C (size=29 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF28267 (sub_FFF283AD) [Code_Near_Call]
;   <- 0xFFF28272 (sub_FFF283AD) [Code_Near_Call]
;   <- 0xFFF2827F (sub_FFF283AD) [Code_Near_Jump]
; ============================================================================

sub_FFF2822F:
  ; XREF IN: 0xFFF28267(Code_Near_Call), 0xFFF28272(Code_Near_Call), 0xFFF2827F(Code_Near_Jump)
  FFF2822F  2E16              bra.b   loc_FFF28245  ; XREF OUT: 0xFFF28245:loc_FFF28245
loc_FFF28231:
  ; XREF IN: 0xFFF28249(Code_Near_Jump)
  FFF28231  FD3825            movu.b  [r2+], r5
  FFF28234  715530            add     #30h, r5, r5 ; '0'
  FFF28237  5B55              movu.b  r5, r5
  FFF28239  755530            cmp     #30h, r5 ; '0'
  FFF2823C  1C                bne.s   loc_FFF28240  ; XREF OUT: 0xFFF28240:loc_FFF28240
  FFF2823D  75454F            mov.l   #4Fh, r5 ; 'O'
loc_FFF28240:
  ; XREF IN: 0xFFF2823C(Code_Near_Jump)
  FFF28240  FD2015            mov.b   r5, [r1+]
  FFF28243  6013              sub     #1, r3
loc_FFF28245:
  ; XREF IN: 0xFFF2822F(Code_Near_Jump)
  FFF28245  5B33              movu.b  r3, r3
  FFF28247  6103              cmp     #0, r3
  FFF28249  21E8              bne.b   loc_FFF28231  ; XREF OUT: 0xFFF28231:loc_FFF28231
  FFF2824B  02                rts
