; ============================================================================
; Function: sub_FFF5484A
; Address:  0xFFF5484A - 0xFFF548F6 (size=172 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF54635 (sub_FFF545C5) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF4311E (sub_FFF4311E) [Code_Near_Call]
;   -> 0xFFF54DE3 (sub_FFF54DE3) [Code_Near_Call]
;   -> 0xFFF54DEE (sub_FFF54DEE) [Code_Near_Call]
;   -> 0xFFF5C2E7 (sub_FFF5C2E7) [Code_Near_Call]
;   -> 0xFFF5C34E (sub_FFF5C34E) [Code_Near_Call]
;   -> 0xFFF43139 (sub_FFF43139) [Code_Near_Call]
;   -> 0xFFF5AFE0 (sub_FFF5AFE0) [Code_Near_Call]
; ============================================================================

sub_FFF5484A:
  ; XREF IN: 0xFFF54635(Code_Near_Call)
  FFF5484A  6E68              pushm   r6-r8
  FFF5484C  7100D0            add     #-30h, sp, sp
  FFF5484F  5B16              movu.b  r1, r6
  FFF54851  05CDE8FE          bsr.a   sub_FFF4311E  ; XREF OUT: 0xFFF4311E:sub_FFF4311E
  FFF54855  FB82800F0000      mov.l   #byte_F80, r8  ; XREF OUT: 0x00000F80:byte_F80
  FFF5485B  598523            movu.b  23h[r8], r5
  FFF5485E  6607              mov.l   #0, r7
  FFF54860  6125              cmp     #2, r5
  FFF54862  15                beq.s   loc_FFF54867  ; XREF OUT: 0xFFF54867:loc_FFF54867
  FFF54863  6617              mov.l   #1, r7
  FFF54865  2E2F              bra.b   loc_FFF54894  ; XREF OUT: 0xFFF54894:loc_FFF54894
loc_FFF54867:
  ; XREF IN: 0xFFF54862(Code_Near_Jump)
  FFF54867  F9842303          mov.b   #3, 23h[r8]
  FFF5486B  EF01              mov.l   sp, r1
  FFF5486D  EF62              mov.l   r6, r2
  FFF5486F  397405            bsr.w   sub_FFF54DE3  ; XREF OUT: 0xFFF54DE3:sub_FFF54DE3
  FFF54872  71010C            add     #30h+var_24, sp, r1
  FFF54875  EF62              mov.l   r6, r2
  FFF54877  397705            bsr.w   sub_FFF54DEE  ; XREF OUT: 0xFFF54DEE:sub_FFF54DEE
  FFF5487A  FB22A40F0000      mov.l   #byte_FA4, r2  ; XREF OUT: 0x00000FA4:byte_FA4
  FFF54880  710118            add     #30h+var_18, sp, r1
  FFF54883  05647A00          bsr.a   sub_FFF5C2E7  ; XREF OUT: 0xFFF5C2E7:sub_FFF5C2E7
  FFF54887  FB22A80F0000      mov.l   #byte_FA8, r2  ; XREF OUT: 0x00000FA8:byte_FA8
  FFF5488D  710124            add     #30h+var_C, sp, r1
  FFF54890  05BE7A00          bsr.a   sub_FFF5C34E  ; XREF OUT: 0xFFF5C34E:sub_FFF5C34E
loc_FFF54894:
  ; XREF IN: 0xFFF54865(Code_Near_Jump)
  FFF54894  05A5E8FE          bsr.a   sub_FFF43139  ; XREF OUT: 0xFFF43139:sub_FFF43139
  FFF54898  6107              cmp     #0, r7
  FFF5489A  2133              bne.b   loc_FFF548CD  ; XREF OUT: 0xFFF548CD:loc_FFF548CD
  FFF5489C  6040              sub     #4, sp
  FFF5489E  FB52840F0000      mov.l   #byte_F84, r5  ; XREF OUT: 0x00000F84:byte_F84
  FFF548A4  F80400            mov.b   #0, 34h+var_34[sp]
  FFF548A7  7EA5              push.l  r5
  FFF548A9  FB52860F0000      mov.l   #byte_F86, r5  ; XREF OUT: 0x00000F86:byte_F86
  FFF548AF  7EA5              push.l  r5
  FFF548B1  FB52800F0000      mov.l   #byte_F80, r5  ; XREF OUT: 0x00000F80:byte_F80
  FFF548B7  7EA5              push.l  r5
  FFF548B9  71041C            add     #40h+var_24, sp, r4
  FFF548BC  710310            add     #40h+var_30, sp, r3
  FFF548BF  710234            add     #40h+var_C, sp, r2
  FFF548C2  710128            add     #40h+var_18, sp, r1
  FFF548C5  051B6700          bsr.a   sub_FFF5AFE0  ; XREF OUT: 0xFFF5AFE0:sub_FFF5AFE0
  FFF548C9  710010            add     #10h, sp, sp
  FFF548CC  08                bra.s   loc_FFF548D4  ; XREF OUT: 0xFFF548D4:loc_FFF548D4
loc_FFF548CD:
  ; XREF IN: 0xFFF5489A(Code_Near_Jump)
  FFF548CD  F886FF            mov.l   #-1, [r8]
  FFF548D0  F98406FF          mov.b   #-1, 6[r8]
loc_FFF548D4:
  ; XREF IN: 0xFFF548CC(Code_Near_Jump)
  FFF548D4  054AE8FE          bsr.a   sub_FFF4311E  ; XREF OUT: 0xFFF4311E:sub_FFF4311E
  FFF548D8  FB52880F0000      mov.l   #byte_F88, r5  ; XREF OUT: 0x00000F88:byte_F88
  FFF548DE  E48504            mov.l   [r8], 10h[r5]
  FFF548E1  C5850614          mov.b   6[r8], 14h[r5]
  FFF548E5  598523            movu.b  23h[r8], r5
  FFF548E8  6135              cmp     #3, r5
  FFF548EA  1D                bne.s   loc_FFF548EF  ; XREF OUT: 0xFFF548EF:loc_FFF548EF
  FFF548EB  F9842304          mov.b   #4, 23h[r8]
loc_FFF548EF:
  ; XREF IN: 0xFFF548EA(Code_Near_Jump)
  FFF548EF  054AE8FE          bsr.a   sub_FFF43139  ; XREF OUT: 0xFFF43139:sub_FFF43139
  FFF548F3  3F680F            rtsd    #3Ch, r6-r8
