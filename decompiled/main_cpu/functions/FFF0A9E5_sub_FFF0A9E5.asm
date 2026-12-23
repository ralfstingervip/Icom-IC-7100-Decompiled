; ============================================================================
; Function: sub_FFF0A9E5
; Address:  0xFFF0A9E5 - 0xFFF0AA18 (size=51 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0AB4E (sub_FFF0AB3C) [Code_Near_Call]
;   <- 0xFFF0AC30 (sub_FFF0AC11) [Code_Near_Call]
;   <- 0xFFF0AD62 (sub_FFF0AD41) [Code_Near_Call]
; ============================================================================

sub_FFF0A9E5:
  ; XREF IN: 0xFFF0AB4E(Code_Near_Call), 0xFFF0AC30(Code_Near_Call), 0xFFF0AD62(Code_Near_Call)
  FFF0A9E5  EF2F              mov.l   r2, r15
  FFF0A9E7  B103              movu.b  arg_0[sp], r3
  FFF0A9E9  FB22DFE90000      mov.l   #byte_E9DF, r2  ; XREF OUT: 0x0000E9DF:byte_E9DF
  FFF0A9EF  5825              movu.b  [r2], r5
  FFF0A9F1  EF34              mov.l   r3, r4
  FFF0A9F3  64F4              and     #0Fh, r4
  FFF0A9F5  6843              shlr    #4, r3
  FFF0A9F7  6105              cmp     #0, r5
  FFF0A9F9  18                bne.s   loc_FFF0AA01  ; XREF OUT: 0xFFF0AA01:loc_FFF0AA01
  FFF0A9FA  6184              cmp     #8, r4
  FFF0A9FC  1D                bne.s   loc_FFF0AA01  ; XREF OUT: 0xFFF0AA01:loc_FFF0AA01
  FFF0A9FD  6674              mov.l   #7, r4
  FFF0A9FF  6603              mov.l   #0, r3
loc_FFF0AA01:
  ; XREF IN: 0xFFF0A9F9(Code_Near_Jump), 0xFFF0A9FC(Code_Near_Jump)
  FFF0AA01  FB228781F9FF      mov.l   #(aSx3393DvChecks+1Eh), r2; ""  ; XREF OUT: 0xFFF98187
  FFF0AA07  FEC425            movu.b  [r4, r2], r5
  FFF0AA0A  5BFF              movu.b  r15, r15
  FFF0AA0C  FD2015            mov.b   r5, [r1+]
  FFF0AA0F  610F              cmp     #0, r15
  FFF0AA11  16                beq.s   loc_FFF0AA17  ; XREF OUT: 0xFFF0AA17:loc_FFF0AA17
  FFF0AA12  6213              add     #1, r3
  FFF0AA14  FD2013            mov.b   r3, [r1+]
loc_FFF0AA17:
  ; XREF IN: 0xFFF0AA11(Code_Near_Jump)
  FFF0AA17  02                rts
