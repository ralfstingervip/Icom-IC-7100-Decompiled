; ============================================================================
; Function: sub_FFF40DBD
; Address:  0xFFF40DBD - 0xFFF40E3B (size=126 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF40BE1 (sub_FFF40B62) [Code_Near_Call]
; ============================================================================

sub_FFF40DBD:
  ; XREF IN: 0xFFF40BE1(Code_Near_Call)
  FFF40DBD  7EA6              push.l  r6
  FFF40DBF  FB62340A0000      mov.l   #byte_A34, r6  ; XREF OUT: 0x00000A34:byte_A34
  FFF40DC5  596F04            movu.b  4[r6], r15
  FFF40DC8  CF11              mov.b   r1, r1
  FFF40DCA  EFF3              mov.l   r15, r3
  FFF40DCC  6101              cmp     #0, r1
  FFF40DCE  2804              bge.b   loc_FFF40DD2  ; XREF OUT: 0xFFF40DD2:loc_FFF40DD2
  FFF40DD0  6243              add     #4, r3
loc_FFF40DD2:
  ; XREF IN: 0xFFF40DCE(Code_Near_Jump)
  FFF40DD2  6473              and     #7, r3
  FFF40DD4  FB4204CDF8FF      mov.l   #unk_FFF8CD04, r4  ; XREF OUT: 0xFFF8CD04:unk_FFF8CD04
  FFF40DDA  6C23              shll    #2, r3
  FFF40DDC  4B34              add     r3, r4
  FFF40DDE  DC41              mov.w   [r4], r1
  FFF40DE0  984A              mov.w   2[r4], r2
  FFF40DE2  596453            movu.b  53h[r6], r4
  FFF40DE5  06496103          add     6[r6].w, r1
  FFF40DE9  06496204          add     8[r6].w, r2
  FFF40DED  6124              cmp     #2, r4
  FFF40DEF  15                beq.s   loc_FFF40DF4  ; XREF OUT: 0xFFF40DF4:loc_FFF40DF4
  FFF40DF0  6114              cmp     #1, r4
  FFF40DF2  15                beq.s   loc_FFF40DF7  ; XREF OUT: 0xFFF40DF7:loc_FFF40DF7
  FFF40DF3  08                bra.s   loc_FFF40DFB  ; XREF OUT: 0xFFF40DFB:loc_FFF40DFB
loc_FFF40DF4:
  ; XREF IN: 0xFFF40DEF(Code_Near_Jump)
  FFF40DF4  6673              mov.l   #7, r3
  FFF40DF6  08                bra.s   loc_FFF40DFE  ; XREF OUT: 0xFFF40DFE:loc_FFF40DFE
loc_FFF40DF7:
  ; XREF IN: 0xFFF40DF2(Code_Near_Jump)
  FFF40DF7  75433F            mov.l   #3Fh, r3 ; '?'
  FFF40DFA  0C                bra.s   loc_FFF40DFE  ; XREF OUT: 0xFFF40DFE:loc_FFF40DFE
loc_FFF40DFB:
  ; XREF IN: 0xFFF40DF3(Code_Near_Jump)
  FFF40DFB  75431F            mov.l   #1Fh, r3
loc_FFF40DFE:
  ; XREF IN: 0xFFF40DF6(Code_Near_Jump), 0xFFF40DFA(Code_Near_Jump)
  FFF40DFE  71F501            add     #1, r15, r5
  FFF40E01  5335              and     r3, r5
  FFF40E03  8165              mov.b   r5, 4[r6]
  FFF40E05  5B55              movu.b  r5, r5
  FFF40E07  6105              cmp     #0, r5
  FFF40E09  212B              bne.b   loc_FFF40E34  ; XREF OUT: 0xFFF40E34:loc_FFF40E34
  FFF40E0B  596F05            movu.b  5[r6], r15
  FFF40E0E  F86401            mov.b   #1, [r6]
  FFF40E11  FDC1F3            shll    #1, r15, r3
  FFF40E14  4B63              add     r6, r3
  FFF40E16  9139              mov.w   r1, 0Ah[r3]
  FFF40E18  95B2              mov.w   r2, 2Ch[r3]
  FFF40E1A  6685              mov.l   #8, r5
  FFF40E1C  6124              cmp     #2, r4
  FFF40E1E  1C                bne.s   loc_FFF40E22  ; XREF OUT: 0xFFF40E22:loc_FFF40E22
  FFF40E1F  754511            mov.l   #11h, r5
loc_FFF40E22:
  ; XREF IN: 0xFFF40E1E(Code_Near_Jump)
  FFF40E22  71F401            add     #1, r15, r4
  FFF40E25  816C              mov.b   r4, 5[r6]
  FFF40E27  5B44              movu.b  r4, r4
  FFF40E29  4754              cmp     r5, r4
  FFF40E2B  2905              blt.b   loc_FFF40E30  ; XREF OUT: 0xFFF40E30:loc_FFF40E30
  FFF40E2D  3C6500            mov.b   #0, 5[r6]
loc_FFF40E30:
  ; XREF IN: 0xFFF40E2B(Code_Near_Jump)
  FFF40E30  6601              mov.l   #0, r1
  FFF40E32  EF12              mov.l   r1, r2
loc_FFF40E34:
  ; XREF IN: 0xFFF40E09(Code_Near_Jump)
  FFF40E34  90E9              mov.w   r1, 6[r6]
  FFF40E36  9162              mov.w   r2, 8[r6]
  FFF40E38  3F6601            rtsd    #4, r6-r6
