; ============================================================================
; Function: sub_FFF70909
; Address:  0xFFF70909 - 0xFFF70939 (size=48 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7040F (sub_FFF703EC) [Code_Near_Call]
; ============================================================================

sub_FFF70909:
  ; XREF IN: 0xFFF7040F(Code_Near_Call)
  FFF70909  FD3815            movu.b  [r1+], r5
  FFF7090C  FB328ED1F9FF      mov.l   #unk_FFF9D18E, r3  ; XREF OUT: 0xFFF9D18E:unk_FFF9D18E
  FFF70912  FEC534            movu.b  [r5, r3], r4
  FFF70915  FD3815            movu.b  [r1+], r5
  FFF70918  FC3754            xor     r5, r4
  FFF7091B  FEC435            movu.b  [r4, r3], r5
  FFF7091E  FD3814            movu.b  [r1+], r4
  FFF70921  FC3745            xor     r4, r5
  FFF70924  FEC534            movu.b  [r5, r3], r4
  FFF70927  FC3414            xor     [r1], r4
  FFF7092A  FEC435            movu.b  [r4, r3], r5
  FFF7092D  FC351501          xor     1[r1], r5
  FFF70931  FEC531            movu.b  [r5, r3], r1
  FFF70934  7801              bset    #0, r1
  FFF70936  5B11              movu.b  r1, r1
  FFF70938  02                rts
