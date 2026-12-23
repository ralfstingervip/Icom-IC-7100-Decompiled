; ============================================================================
; Function: sub_FFF6CCAF
; Address:  0xFFF6CCAF - 0xFFF6CCDE (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6CF8B (sub_FFF6CF6F) [Code_Near_Call]
; ============================================================================

sub_FFF6CCAF:
  ; XREF IN: 0xFFF6CF8B(Code_Near_Call)
  FFF6CCAF  FB42B0200100      mov.l   #byte_120B0, r4  ; XREF OUT: 0x000120B0:byte_120B0
  FFF6CCB5  B04D              movu.b  1[r4], r5
  FFF6CCB7  6601              mov.l   #0, r1
  FFF6CCB9  6105              cmp     #0, r5
  FFF6CCBB  2122              bne.b   loc_FFF6CCDD  ; XREF OUT: 0xFFF6CCDD:loc_FFF6CCDD
  FFF6CCBD  5844              movu.b  [r4], r4
  FFF6CCBF  FB321F1D0100      mov.l   #byte_11D1F, r3  ; XREF OUT: 0x00011D1F:byte_11D1F
  FFF6CCC5  6294              add     #9, r4
  FFF6CCC7  EF45              mov.l   r4, r5
  FFF6CCC9  FD74850A          div     #0Ah, r5
  FFF6CCCD  63A5              mul     #0Ah, r5
  FFF6CCCF  FF0254            sub     r5, r4, r2
  FFF6CCD2  751230            mul     #30h, r2 ; '0'
  FFF6CCD5  FEC235            movu.b  [r2, r3], r5
  FFF6CCD8  6105              cmp     #0, r5
  FFF6CCDA  1B                bne.s   loc_FFF6CCDD  ; XREF OUT: 0xFFF6CCDD:loc_FFF6CCDD
  FFF6CCDB  6611              mov.l   #1, r1
loc_FFF6CCDD:
  ; XREF IN: 0xFFF6CCBB(Code_Near_Jump), 0xFFF6CCDA(Code_Near_Jump)
  FFF6CCDD  02                rts
