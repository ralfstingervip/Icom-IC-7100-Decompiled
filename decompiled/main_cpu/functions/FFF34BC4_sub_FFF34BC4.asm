; ============================================================================
; Function: sub_FFF34BC4
; Address:  0xFFF34BC4 - 0xFFF34BE3 (size=31 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF34C43 (sub_FFF34BE3) [Code_Near_Call]
;   <- 0xFFF34C4F (sub_FFF34BE3) [Code_Near_Call]
; ============================================================================

sub_FFF34BC4:
  ; XREF IN: 0xFFF34C43(Code_Near_Call), 0xFFF34C4F(Code_Near_Call)
  FFF34BC4  5B22              movu.b  r2, r2
  FFF34BC6  FD745240          min     #40h, r2 ; '@'
  FFF34BCA  EF14              mov.l   r1, r4
  FFF34BCC  5B21              movu.b  r2, r1
  FFF34BCE  751115            mul     #15h, r1
  FFF34BD1  5F45              movu.w  r4, r5
  FFF34BD3  7611FF7F          mul     #7FFFh, r1
  FFF34BD7  7715C0FA00        mul     #0FAC0h, r5
  FFF34BDC  4B51              add     r5, r1
  FFF34BDE  6901              shlr    #10h, r1
  FFF34BE0  5F11              movu.w  r1, r1
  FFF34BE2  02                rts
