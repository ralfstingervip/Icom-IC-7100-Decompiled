; ============================================================================
; Function: sub_FFF2ADDD
; Address:  0xFFF2ADDD - 0xFFF2ADFE (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF21DC8 (sub_FFF21D6D) [Code_Near_Call]
; ============================================================================

sub_FFF2ADDD:
  ; XREF IN: 0xFFF21DC8(Code_Near_Call)
  FFF2ADDD  5B22              movu.b  r2, r2
  FFF2ADDF  5B11              movu.b  r1, r1
  FFF2ADE1  6102              cmp     #0, r2
  FFF2ADE3  1B                bne.s   loc_FFF2ADE6  ; XREF OUT: 0xFFF2ADE6:loc_FFF2ADE6
  FFF2ADE4  2E0D              bra.b   loc_FFF2ADF1  ; XREF OUT: 0xFFF2ADF1:loc_FFF2ADF1
loc_FFF2ADE6:
  ; XREF IN: 0xFFF2ADE3(Code_Near_Jump)
  FFF2ADE6  6211              add     #1, r1
  FFF2ADE8  5B11              movu.b  r1, r1
  FFF2ADEA  6151              cmp     #5, r1
  FFF2ADEC  2904              blt.b   loc_FFF2ADF0  ; XREF OUT: 0xFFF2ADF0:loc_FFF2ADF0
  FFF2ADEE  6601              mov.l   #0, r1
loc_FFF2ADF0:
  ; XREF IN: 0xFFF2ADEC(Code_Near_Jump)
  FFF2ADF0  02                rts
loc_FFF2ADF1:
  ; XREF IN: 0xFFF2ADE4(Code_Near_Jump)
  FFF2ADF1  5B11              movu.b  r1, r1
  FFF2ADF3  6101              cmp     #0, r1
  FFF2ADF5  1C                bne.s   loc_FFF2ADF9  ; XREF OUT: 0xFFF2ADF9:loc_FFF2ADF9
  FFF2ADF6  6641              mov.l   #4, r1
  FFF2ADF8  0B                bra.s   loc_FFF2ADFB  ; XREF OUT: 0xFFF2ADFB:loc_FFF2ADFB
loc_FFF2ADF9:
  ; XREF IN: 0xFFF2ADF5(Code_Near_Jump)
  FFF2ADF9  6011              sub     #1, r1
loc_FFF2ADFB:
  ; XREF IN: 0xFFF2ADF8(Code_Near_Jump)
  FFF2ADFB  5B11              movu.b  r1, r1
  FFF2ADFD  02                rts
