; ============================================================================
; Function: sub_FFF0AAF5
; Address:  0xFFF0AAF5 - 0xFFF0AB14 (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0B319 (sub_FFF0B2CD) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0AAC6 (sub_FFF0AAC6) [Code_Near_Call]
; ============================================================================

sub_FFF0AAF5:
  ; XREF IN: 0xFFF0B319(Code_Near_Call)
  FFF0AAF5  7EA6              push.l  r6
  FFF0AAF7  DF26              mov.w   r2, r6
  FFF0AAF9  6106              cmp     #0, r6
  FFF0AAFB  2905              blt.b   loc_FFF0AB00  ; XREF OUT: 0xFFF0AB00:loc_FFF0AB00
  FFF0AAFD  EF62              mov.l   r6, r2
  FFF0AAFF  0C                bra.s   loc_FFF0AB03  ; XREF OUT: 0xFFF0AB03:loc_FFF0AB03
loc_FFF0AB00:
  ; XREF IN: 0xFFF0AAFB(Code_Near_Jump)
  FFF0AB00  FC0762            neg     r6, r2
loc_FFF0AB03:
  ; XREF IN: 0xFFF0AAFF(Code_Near_Jump)
  FFF0AB03  7612E803          mul     #3E8h, r2
  FFF0AB07  39BFFF            bsr.w   sub_FFF0AAC6  ; XREF OUT: 0xFFF0AAC6:sub_FFF0AAC6
  FFF0AB0A  6106              cmp     #0, r6
  FFF0AB0C  FCD019            sclt.b  [r1]
  FFF0AB0F  6211              add     #1, r1
  FFF0AB11  3F6601            rtsd    #4, r6-r6
