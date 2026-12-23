; ============================================================================
; Function: sub_FFF0AA18
; Address:  0xFFF0AA18 - 0xFFF0AA3B (size=35 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0BA59 (sub_FFF0BA0F) [Code_Near_Call]
; ============================================================================

sub_FFF0AA18:
  ; XREF IN: 0xFFF0BA59(Code_Near_Call)
  FFF0AA18  B103              movu.b  arg_0[sp], r3
  FFF0AA1A  FB228781F9FF      mov.l   #(aSx3393DvChecks+1Eh), r2; ""  ; XREF OUT: 0xFFF98187
  FFF0AA20  EF34              mov.l   r3, r4
  FFF0AA22  64F4              and     #0Fh, r4
  FFF0AA24  FEC425            movu.b  [r4, r2], r5
  FFF0AA27  6843              shlr    #4, r3
  FFF0AA29  FD2015            mov.b   r5, [r1+]
  FFF0AA2C  F50705            btst    #7, arg_1[sp].b
  FFF0AA2F  FCDB52            scgeu.l r5
  FFF0AA32  FD2015            mov.b   r5, [r1+]
  FFF0AA35  6213              add     #1, r3
  FFF0AA37  FD2013            mov.b   r3, [r1+]
  FFF0AA3A  02                rts
