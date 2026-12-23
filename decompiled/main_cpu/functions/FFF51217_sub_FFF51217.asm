; ============================================================================
; Function: sub_FFF51217
; Address:  0xFFF51217 - 0xFFF512AF (size=152 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4BB8F (sub_FFF4B9FF) [Code_Near_Call]
;   <- 0xFFF4C52D (sub_FFF4C433) [Code_Near_Call]
;   <- 0xFFF533A3 (sub_FFF53336) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF5906F (sub_FFF5906F) [Code_Near_Call]
;   -> 0xFFF591D5 (sub_FFF591D5) [Code_Near_Call]
;   -> 0xFFF29C1E (sub_FFF29C1E) [Code_Near_Call]
;   -> 0xFFF29C5B (sub_FFF29C5B) [Code_Near_Call]
;   -> 0xFFF50945 (sub_FFF50945) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Jump]
; ============================================================================

sub_FFF51217:
  ; XREF IN: 0xFFF4BB8F(Code_Near_Call), 0xFFF4C52D(Code_Near_Call), 0xFFF533A3(Code_Near_Call)
  FFF51217  6E6A              pushm   r6-r10
  FFF51219  FBA2C40C0000      mov.l   #byte_CC4, r10  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF5121F  EF17              mov.l   r1, r7
  FFF51221  C7A4EC            mov.b   r4, 0ECh[r10]
  FFF51224  F9A9018403        mov.w   #384h, 2[r10]
  FFF51229  F9A50200          mov.w   #0, 4[r10]
  FFF5122D  FB12700D0000      mov.l   #byte_D70, r1  ; XREF OUT: 0x00000D70:byte_D70
  FFF51233  EF38              mov.l   r3, r8
  FFF51235  EF29              mov.l   r2, r9
  FFF51237  05387E00          bsr.a   sub_FFF5906F  ; XREF OUT: 0xFFF5906F:sub_FFF5906F
  FFF5123B  FB12920D0000      mov.l   #byte_D92, r1  ; XREF OUT: 0x00000D92:byte_D92
  FFF51241  6683              mov.l   #8, r3
  FFF51243  EF72              mov.l   r7, r2
  FFF51245  7546FF            mov.l   #-1, r6
  FFF51248  7F8F              smovf
  FFF5124A  FB129A0D0000      mov.l   #byte_D9A, r1  ; XREF OUT: 0x00000D9A:byte_D9A
  FFF51250  6683              mov.l   #8, r3
  FFF51252  EF92              mov.l   r9, r2
  FFF51254  7F8F              smovf
  FFF51256  EF81              mov.l   r8, r1
  FFF51258  E7A82B            mov.l   r8, 0ACh[r10]
  FFF5125B  6108              cmp     #0, r8
  FFF5125D  17                beq.s   loc_FFF51264  ; XREF OUT: 0xFFF51264:loc_FFF51264
  FFF5125E  05777F00          bsr.a   sub_FFF591D5  ; XREF OUT: 0xFFF591D5:sub_FFF591D5
  FFF51262  EF16              mov.l   r1, r6
loc_FFF51264:
  ; XREF IN: 0xFFF5125D(Code_Near_Jump)
  FFF51264  EF61              mov.l   r6, r1
  FFF51266  05B889FD          bsr.a   sub_FFF29C1E  ; XREF OUT: 0xFFF29C1E:sub_FFF29C1E
  FFF5126A  E7A12C            mov.l   r1, 0B0h[r10]
  FFF5126D  EF61              mov.l   r6, r1
  FFF5126F  05EC89FD          bsr.a   sub_FFF29C5B  ; XREF OUT: 0xFFF29C5B:sub_FFF29C5B
  FFF51273  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51279  5945B4            movu.b  0B4h[r4], r5
  FFF5127C  6431              and     #3, r1
  FFF5127E  75253F            and     #3Fh, r5 ; '?'
  FFF51281  6C61              shll    #6, r1
  FFF51283  5715              or      r1, r5
  FFF51285  59A2E8            movu.b  0E8h[r10], r2
  FFF51288  C745B4            mov.b   r5, 0B4h[r4]
  FFF5128B  FB12040D0000      mov.l   #byte_D04, r1  ; XREF OUT: 0x00000D04:byte_D04
  FFF51291  39B4F6            bsr.w   sub_FFF50945  ; XREF OUT: 0xFFF50945:sub_FFF50945
  FFF51294  FB12ADEA0000      mov.l   #byte_EAAD, r1  ; XREF OUT: 0x0000EAAD:byte_EAAD
  FFF5129A  05D57D00          bsr.a   sub_FFF5906F  ; XREF OUT: 0xFFF5906F:sub_FFF5906F
  FFF5129E  F9A40801          mov.b   #1, 8[r10]
  FFF512A2  F9A4EB00          mov.b   #0, 0EBh[r10]
  FFF512A6  7541A9            mov.l   #-57h, r1
  FFF512A9  6F6A              popm    r6-r10
  FFF512AB  0442AEFE          bra.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
