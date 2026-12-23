; ============================================================================
; Function: sub_FFF28217
; Address:  0xFFF28217 - 0xFFF2822F (size=24 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF2829C (sub_FFF28281) [Code_Near_Jump]
;   <- 0xFFF282BA (sub_FFF2829F) [Code_Near_Call]
;   <- 0xFFF282C5 (sub_FFF2829F) [Code_Near_Call]
;   <- 0xFFF282D2 (sub_FFF2829F) [Code_Near_Jump]
;   <- 0xFFF282F0 (sub_FFF282D5) [Code_Near_Jump]
;   <- 0xFFF2830E (sub_FFF282F3) [Code_Near_Jump]
;   <- 0xFFF2834B (sub_FFF28311) [Code_Near_Call]
;   <- 0xFFF283A7 (sub_FFF283D4) [Code_Near_Call]
; ============================================================================

sub_FFF28217:
  ; XREF IN: 0xFFF2829C(Code_Near_Jump), 0xFFF282BA(Code_Near_Call), 0xFFF282C5(Code_Near_Call), 0xFFF282D2(Code_Near_Jump), 0xFFF282F0(Code_Near_Jump), 0xFFF2830E(Code_Near_Jump), 0xFFF2834B(Code_Near_Call), 0xFFF283A7(Code_Near_Call)
  FFF28217  2E11              bra.b   loc_FFF28228  ; XREF OUT: 0xFFF28228:loc_FFF28228
loc_FFF28219:
  ; XREF IN: 0xFFF2822C(Code_Near_Jump)
  FFF28219  FD3825            movu.b  [r2+], r5
  FFF2821C  755530            cmp     #30h, r5 ; '0'
  FFF2821F  1C                bne.s   loc_FFF28223  ; XREF OUT: 0xFFF28223:loc_FFF28223
  FFF28220  75454F            mov.l   #4Fh, r5 ; 'O'
loc_FFF28223:
  ; XREF IN: 0xFFF2821F(Code_Near_Jump)
  FFF28223  FD2015            mov.b   r5, [r1+]
  FFF28226  6013              sub     #1, r3
loc_FFF28228:
  ; XREF IN: 0xFFF28217(Code_Near_Jump)
  FFF28228  5B33              movu.b  r3, r3
  FFF2822A  6103              cmp     #0, r3
  FFF2822C  21ED              bne.b   loc_FFF28219  ; XREF OUT: 0xFFF28219:loc_FFF28219
  FFF2822E  02                rts
