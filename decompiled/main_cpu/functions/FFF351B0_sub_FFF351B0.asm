; ============================================================================
; Function: sub_FFF351B0
; Address:  0xFFF351B0 - 0xFFF351D8 (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BC88 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF35140 (sub_FFF35140) [Code_Near_Call]
; ============================================================================

sub_FFF351B0:
  ; XREF IN: 0xFFF1BC88(Code_Near_Call)
  FFF351B0  3990FF            bsr.w   sub_FFF35140  ; XREF OUT: 0xFFF35140:sub_FFF35140
  FFF351B3  FB52AEB10000      mov.l   #byte_B1AE, r5  ; XREF OUT: 0x0000B1AE:byte_B1AE
  FFF351B9  F05F              bclr    #7, [r5].b
  FFF351BB  6605              mov.l   #0, r5
  FFF351BD  FB42ACB10000      mov.l   #byte_B1AC, r4  ; XREF OUT: 0x0000B1AC:byte_B1AC
  FFF351C3  C345              mov.b   r5, [r4]
  FFF351C5  FB42ADB10000      mov.l   #byte_B1AD, r4  ; XREF OUT: 0x0000B1AD:byte_B1AD
  FFF351CB  C345              mov.b   r5, [r4]
  FFF351CD  FB4294B10000      mov.l   #byte_B194, r4  ; XREF OUT: 0x0000B194:byte_B194
  FFF351D3  804D              mov.b   r5, 1[r4]
  FFF351D5  80C5              mov.b   r5, 2[r4]
  FFF351D7  02                rts
