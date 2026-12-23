; ============================================================================
; Function: sub_FFF71ADE
; Address:  0xFFF71ADE - 0xFFF71B2E (size=80 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF71BD7 (sub_FFF71B73) [Code_Near_Call]
;   <- 0xFFF71D7C (sub_FFF71CE0) [Code_Near_Call]
; ============================================================================

sub_FFF71ADE:
  ; XREF IN: 0xFFF71BD7(Code_Near_Call), 0xFFF71D7C(Code_Near_Call)
  FFF71ADE  6E69              pushm   r6-r9
  FFF71AE0  A90F              mov.l   arg_0[sp], r7
  FFF71AE2  EF38              mov.l   r3, r8
  FFF71AE4  6017              sub     #1, r7
  FFF71AE6  EF29              mov.l   r2, r9
  FFF71AE8  EF46              mov.l   r4, r6
loc_FFF71AEA:
  ; XREF IN: 0xFFF71B0F(Code_Near_Jump), 0xFFF71B18(Code_Near_Jump)
  FFF71AEA  4776              cmp     r7, r6
  FFF71AEC  2A34              bgt.b   loc_FFF71B20  ; XREF OUT: 0xFFF71B20:loc_FFF71B20
  FFF71AEE  FF2267            add     r6, r7, r2
  FFF71AF1  FD748202          div     #2, r2
  FFF71AF5  FDC22F            shll    #2, r2, r15
  FFF71AF8  4B9F              add     r9, r15
  FFF71AFA  5CF5              movu.w  [r15], r5
  FFF71AFC  6108              cmp     #0, r8
  FFF71AFE  1C                bne.s   loc_FFF71B02  ; XREF OUT: 0xFFF71B02:loc_FFF71B02
  FFF71AFF  6614              mov.l   #1, r4
  FFF71B01  0C                bra.s   loc_FFF71B05  ; XREF OUT: 0xFFF71B05:loc_FFF71B05
loc_FFF71B02:
  ; XREF IN: 0xFFF71AFE(Code_Near_Jump)
  FFF71B02  FEC284            movu.b  [r2, r8], r4
loc_FFF71B05:
  ; XREF IN: 0xFFF71B01(Code_Near_Jump)
  FFF71B05  FF2354            add     r5, r4, r3
  FFF71B08  4715              cmp     r1, r5
  FFF71B0A  2507              bleu.b  loc_FFF71B11  ; XREF OUT: 0xFFF71B11:loc_FFF71B11
  FFF71B0C  7127FF            add     #-1, r2, r7
  FFF71B0F  2EDB              bra.b   loc_FFF71AEA  ; XREF OUT: 0xFFF71AEA:loc_FFF71AEA
loc_FFF71B11:
  ; XREF IN: 0xFFF71B0A(Code_Near_Jump)
  FFF71B11  4713              cmp     r1, r3
  FFF71B13  2407              bgtu.b  loc_FFF71B1A  ; XREF OUT: 0xFFF71B1A:loc_FFF71B1A
  FFF71B15  712601            add     #1, r2, r6
  FFF71B18  2ED2              bra.b   loc_FFF71AEA  ; XREF OUT: 0xFFF71AEA:loc_FFF71AEA
loc_FFF71B1A:
  ; XREF IN: 0xFFF71B13(Code_Near_Jump)
  FFF71B1A  5DF401            movu.w  2[r15], r4
  FFF71B1D  6104              cmp     #0, r4
  FFF71B1F  1E                bne.s   loc_FFF71B25  ; XREF OUT: 0xFFF71B25:loc_FFF71B25
loc_FFF71B20:
  ; XREF IN: 0xFFF71AEC(Code_Near_Jump)
  FFF71B20  6601              mov.l   #0, r1
  FFF71B22  3F6904            rtsd    #10h, r6-r9
loc_FFF71B25:
  ; XREF IN: 0xFFF71B1F(Code_Near_Jump)
  FFF71B25  4B41              add     r4, r1
  FFF71B27  4351              sub     r5, r1
  FFF71B29  5F11              movu.w  r1, r1
  FFF71B2B  3F6904            rtsd    #10h, r6-r9
