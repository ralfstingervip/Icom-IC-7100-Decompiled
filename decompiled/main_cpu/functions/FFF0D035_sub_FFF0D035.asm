; ============================================================================
; Function: sub_FFF0D035
; Address:  0xFFF0D035 - 0xFFF0D0C4 (size=143 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0D00A (sub_FFF0CFC1) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF0D746 (sub_FFF0D746) [Code_Near_Call]
;   -> 0xFFF29B69 (sub_FFF29B69) [Code_Near_Call]
;   -> 0xFFF29B9C (sub_FFF29B9C) [Code_Near_Call]
;   -> 0xFFF29BAE (sub_FFF29BAE) [Code_Near_Call]
;   -> 0xFFF29B28 (sub_FFF29B28) [Code_Near_Call]
;   -> 0xFFF1D6D6 (sub_FFF1D6D6) [Code_Near_Call]
;   -> 0xFFF0D32C (sub_FFF0D32C) [Code_Near_Call]
; ============================================================================

sub_FFF0D035:
  ; XREF IN: 0xFFF0D00A(Code_Near_Call)
  FFF0D035  7EA6              push.l  r6
  FFF0D037  7100D8            add     #-28h, sp, sp
  FFF0D03A  EF16              mov.l   r1, r6
  FFF0D03C  F8090226          mov.w   #2602h, 28h+var_28[sp]
  FFF0D040  710102            add     #28h+var_26, sp, r1
  FFF0D043  390307            bsr.w   sub_FFF0D746  ; XREF OUT: 0xFFF0D746:sub_FFF0D746
  FFF0D046  FB321AAF0000      mov.l   #byte_AF1A, r3  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF0D04C  5835              movu.b  [r3], r5
  FFF0D04E  6A45              shar    #4, r5
  FFF0D050  8485              mov.b   r5, 28h+var_16[sp]
  FFF0D052  FD3835            movu.b  [r3+], r5
  FFF0D055  64F5              and     #0Fh, r5
  FFF0D057  848D              mov.b   r5, 28h+var_15[sp]
  FFF0D059  5835              movu.b  [r3], r5
  FFF0D05B  6A45              shar    #4, r5
  FFF0D05D  8505              mov.b   r5, 28h+var_14[sp]
  FFF0D05F  FD3835            movu.b  [r3+], r5
  FFF0D062  64F5              and     #0Fh, r5
  FFF0D064  850D              mov.b   r5, 28h+var_13[sp]
  FFF0D066  5835              movu.b  [r3], r5
  FFF0D068  6A45              shar    #4, r5
  FFF0D06A  8585              mov.b   r5, 28h+var_12[sp]
  FFF0D06C  FD3835            movu.b  [r3+], r5
  FFF0D06F  5834              movu.b  [r3], r4
  FFF0D071  64F5              and     #0Fh, r5
  FFF0D073  858D              mov.b   r5, 28h+var_11[sp]
  FFF0D075  FDA445            shar    #4, r4, r5
  FFF0D078  64F4              and     #0Fh, r4
  FFF0D07A  8605              mov.b   r5, 28h+var_10[sp]
  FFF0D07C  860C              mov.b   r4, 28h+var_F[sp]
  FFF0D07E  05EBCA01          bsr.a   sub_FFF29B69  ; XREF OUT: 0xFFF29B69:sub_FFF29B69
  FFF0D082  64F1              and     #0Fh, r1
  FFF0D084  8681              mov.b   r1, 28h+var_E[sp]
  FFF0D086  0516CB01          bsr.a   sub_FFF29B9C  ; XREF OUT: 0xFFF29B9C:sub_FFF29B9C
  FFF0D08A  6431              and     #3, r1
  FFF0D08C  8689              mov.b   r1, 28h+var_D[sp]
  FFF0D08E  0520CB01          bsr.a   sub_FFF29BAE  ; XREF OUT: 0xFFF29BAE:sub_FFF29BAE
  FFF0D092  6411              and     #1, r1
  FFF0D094  8701              mov.b   r1, 28h+var_C[sp]
  FFF0D096  0592CA01          bsr.a   sub_FFF29B28  ; XREF OUT: 0xFFF29B28:sub_FFF29B28
  FFF0D09A  6615              mov.l   #1, r5
  FFF0D09C  7C01              btst    #0, r1
  FFF0D09E  13                beq.s   loc_FFF0D0A1  ; XREF OUT: 0xFFF0D0A1:loc_FFF0D0A1
  FFF0D09F  6605              mov.l   #0, r5
loc_FFF0D0A1:
  ; XREF IN: 0xFFF0D09E(Code_Near_Jump)
  FFF0D0A1  870D              mov.b   r5, 28h+var_B[sp]
  FFF0D0A3  05330601          bsr.a   sub_FFF1D6D6  ; XREF OUT: 0xFFF1D6D6:sub_FFF1D6D6
  FFF0D0A7  EF12              mov.l   r1, r2
  FFF0D0A9  71011E            add     #28h+var_A, sp, r1
  FFF0D0AC  6683              mov.l   #8, r3
  FFF0D0AE  7F8F              smovf
  FFF0D0B0  EF61              mov.l   r6, r1
  FFF0D0B2  397A02            bsr.w   sub_FFF0D32C  ; XREF OUT: 0xFFF0D32C:sub_FFF0D32C
  FFF0D0B5  EF02              mov.l   sp, r2
  FFF0D0B7  754326            mov.l   #26h, r3 ; '&'
  FFF0D0BA  EF16              mov.l   r1, r6
  FFF0D0BC  7F8F              smovf
  FFF0D0BE  716126            add     #26h, r6, r1 ; '&'
  FFF0D0C1  3F660B            rtsd    #2Ch, r6-r6
