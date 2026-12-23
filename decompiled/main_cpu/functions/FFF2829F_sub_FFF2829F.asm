; ============================================================================
; Function: sub_FFF2829F
; Address:  0xFFF2829F - 0xFFF282D5 (size=54 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF283C9 (sub_FFF283AD) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
;   -> 0xFFF28217 (sub_FFF28217) [Code_Near_Call]
;   -> 0xFFF28217 (sub_FFF28217) [Code_Near_Jump]
; Strings referenced (1):
;   0xFFF9E92C: 'S: .  -'
; ============================================================================

sub_FFF2829F:
  ; XREF IN: 0xFFF283C9(Code_Near_Call)
  FFF2829F  6E67              pushm   r6-r7
  FFF282A1  EF16              mov.l   r1, r6
  FFF282A3  FB222CE9F9FF      mov.l   #aS_1, r2; "S: .  -"  ; XREF OUT: 0xFFF9E92C:aS_1
  FFF282A9  FB7245D90000      mov.l   #byte_D945, r7  ; XREF OUT: 0x0000D945:byte_D945
  FFF282AF  055828FF          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF282B3  EF72              mov.l   r7, r2
  FFF282B5  716102            add     #2, r6, r1
  FFF282B8  6613              mov.l   #1, r3
  FFF282BA  395DFF            bsr.w   sub_FFF28217  ; XREF OUT: 0xFFF28217:sub_FFF28217
  FFF282BD  717201            add     #1, r7, r2
  FFF282C0  716104            add     #4, r6, r1
  FFF282C3  6623              mov.l   #2, r3
  FFF282C5  3952FF            bsr.w   sub_FFF28217  ; XREF OUT: 0xFFF28217:sub_FFF28217
  FFF282C8  717203            add     #3, r7, r2
  FFF282CB  716107            add     #7, r6, r1
  FFF282CE  6633              mov.l   #3, r3
  FFF282D0  6F67              popm    r6-r7
  FFF282D2  3845FF            bra.w   sub_FFF28217  ; XREF OUT: 0xFFF28217:sub_FFF28217
