; ============================================================================
; Function: sub_FFF52433
; Address:  0xFFF52433 - 0xFFF52546 (size=275 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3FD46 (sub_FFF0D4C2) [Code_Near_Call]
; Callees (10):
;   -> 0xFFF58C5C (sub_FFF58C5C) [Code_Near_Call]
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
;   -> 0xFFF5071A (sub_FFF5071A) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF591FD (sub_FFF591FD) [Code_Near_Call]
;   -> 0xFFF506CC (sub_FFF506CC) [Code_Near_Call]
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Call]
;   -> 0xFFF595AA (sub_FFF595AA) [Code_Near_Call]
;   -> 0xFFF52343 (sub_FFF52343) [Code_Near_Call]
;   -> 0xFFF523B2 (sub_FFF523B2) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EEED: '        '
; ============================================================================

sub_FFF52433:
  ; XREF IN: 0xFFF3FD46(Code_Near_Call)
  FFF52433  6E6C              pushm   r6-r12
  FFF52435  710084            add     #-7Ch, sp, sp
  FFF52438  C70174            mov.b   r1, 7Ch+var_8[sp]
  FFF5243B  05216800          bsr.a   sub_FFF58C5C  ; XREF OUT: 0xFFF58C5C:sub_FFF58C5C
  FFF5243F  590E74            movu.b  7Ch+var_8[sp], r14
  FFF52442  EF1B              mov.l   r1, r11
  FFF52444  6609              mov.l   #0, r9
  FFF52446  610E              cmp     #0, r14
  FFF52448  2018              beq.b   loc_FFF52460  ; XREF OUT: 0xFFF52460:loc_FFF52460
  FFF5244A  6605              mov.l   #0, r5
  FFF5244C  73517CD901        add     #1D97Ch, r5, r1
  FFF52451  FB22D3CE0000      mov.l   #byte_CED3, r2  ; XREF OUT: 0x0000CED3:byte_CED3
  FFF52457  4391              sub     r9, r1
  FFF52459  754371            mov.l   #71h, r3 ; 'q'
  FFF5245C  055251FC          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
loc_FFF52460:
  ; XREF IN: 0xFFF52448(Code_Near_Jump)
  FFF52460  6607              mov.l   #0, r7
  FFF52462  737ECBB600        add     #0B6CBh, r7, r14
  FFF52467  E70E1E            mov.l   r14, 7Ch+var_4[sp]
  FFF5246A  FB62EDEEF9FF      mov.l   #asc_FFF9EEED, r6; "        "  ; XREF OUT: 0xFFF9EEED:asc_FFF9EEED
  FFF52470  38AB00            bra.w   loc_FFF5251B  ; XREF OUT: 0xFFF5251B:loc_FFF5251B
loc_FFF52473:
  ; XREF IN: 0xFFF52521(Code_Near_Jump)
  FFF52473  FB5299C70000      mov.l   #byte_C799, r5  ; XREF OUT: 0x0000C799:byte_C799
  FFF52479  FED758            movu.w  [r7, r5], r8
  FFF5247C  76088403          cmp     #384h, r8
  FFF52480  2305              bltu.b  loc_FFF52485  ; XREF OUT: 0xFFF52485:loc_FFF52485
  FFF52482  389700            bra.w   loc_FFF52519  ; XREF OUT: 0xFFF52519:loc_FFF52519
loc_FFF52485:
  ; XREF IN: 0xFFF52480(Code_Near_Jump)
  FFF52485  EF85              mov.l   r8, r5
  FFF52487  ED0C1E            mov.l   7Ch+var_4[sp], r12
  FFF5248A  751534            mul     #34h, r5 ; '4'
  FFF5248D  4B5C              add     r5, r12
  FFF5248F  600C              sub     #0, r12
  FFF52491  EFC1              mov.l   r12, r1
  FFF52493  754334            mov.l   #34h, r3 ; '4'
  FFF52496  710240            add     #7Ch+var_3C, sp, r2
  FFF52499  051551FC          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF5249D  710240            add     #7Ch+var_3C, sp, r2
  FFF524A0  EF01              mov.l   sp, r1
  FFF524A2  3978E2            bsr.w   sub_FFF5071A  ; XREF OUT: 0xFFF5071A:sub_FFF5071A
  FFF524A5  6683              mov.l   #8, r3
  FFF524A7  710122            add     #7Ch+var_5A, sp, r1
  FFF524AA  EF62              mov.l   r6, r2
  FFF524AC  054F9102          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF524B0  6101              cmp     #0, r1
  FFF524B2  FCDB50            sceq.l  r5
  FFF524B5  EC01              mov.l   7Ch+var_7C[sp], r1
  FFF524B7  EF5A              mov.l   r5, r10
  FFF524B9  6101              cmp     #0, r1
  FFF524BB  2027              beq.b   loc_FFF524E2  ; XREF OUT: 0xFFF524E2:loc_FFF524E2
  FFF524BD  05406D00          bsr.a   sub_FFF591FD  ; XREF OUT: 0xFFF591FD:sub_FFF591FD
  FFF524C1  6101              cmp     #0, r1
  FFF524C3  211F              bne.b   loc_FFF524E2  ; XREF OUT: 0xFFF524E2:loc_FFF524E2
  FFF524C5  610A              cmp     #0, r10
  FFF524C7  2128              bne.b   loc_FFF524EF  ; XREF OUT: 0xFFF524EF:loc_FFF524EF
  FFF524C9  F80600            mov.l   #0, 7Ch+var_7C[sp]
  FFF524CC  EF02              mov.l   sp, r2
  FFF524CE  710140            add     #7Ch+var_3C, sp, r1
  FFF524D1  39FBE1            bsr.w   sub_FFF506CC  ; XREF OUT: 0xFFF506CC:sub_FFF506CC
  FFF524D4  EFC1              mov.l   r12, r1
  FFF524D6  754334            mov.l   #34h, r3 ; '4'
  FFF524D9  710240            add     #7Ch+var_3C, sp, r2
  FFF524DC  057150FC          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
  FFF524E0  6619              mov.l   #1, r9
loc_FFF524E2:
  ; XREF IN: 0xFFF524BB(Code_Near_Jump), 0xFFF524C3(Code_Near_Jump)
  FFF524E2  610A              cmp     #0, r10
  FFF524E4  201B              beq.b   loc_FFF524FF  ; XREF OUT: 0xFFF524FF:loc_FFF524FF
  FFF524E6  B205              movu.b  7Ch+var_74[sp], r5
  FFF524E8  FD78C5C000        tst     #0C0h, r5
  FFF524ED  2012              beq.b   loc_FFF524FF  ; XREF OUT: 0xFFF524FF:loc_FFF524FF
loc_FFF524EF:
  ; XREF IN: 0xFFF524C7(Code_Near_Jump)
  FFF524EF  EF71              mov.l   r7, r1
  FFF524F1  601B              sub     #1, r11
  FFF524F3  05B77000          bsr.a   sub_FFF595AA  ; XREF OUT: 0xFFF595AA:sub_FFF595AA
  FFF524F7  6017              sub     #1, r7
  FFF524F9  5FBB              movu.w  r11, r11
  FFF524FB  6619              mov.l   #1, r9
  FFF524FD  2E1C              bra.b   loc_FFF52519  ; XREF OUT: 0xFFF52519:loc_FFF52519
loc_FFF524FF:
  ; XREF IN: 0xFFF524E4(Code_Near_Jump), 0xFFF524ED(Code_Near_Jump)
  FFF524FF  590E74            movu.b  7Ch+var_8[sp], r14
  FFF52502  610E              cmp     #0, r14
  FFF52504  2015              beq.b   loc_FFF52519  ; XREF OUT: 0xFFF52519:loc_FFF52519
  FFF52506  610A              cmp     #0, r10
  FFF52508  11                beq.s   loc_FFF52511  ; XREF OUT: 0xFFF52511:loc_FFF52511
  FFF52509  EC01              mov.l   7Ch+var_7C[sp], r1
  FFF5250B  EF82              mov.l   r8, r2
  FFF5250D  3936FE            bsr.w   sub_FFF52343  ; XREF OUT: 0xFFF52343:sub_FFF52343
  FFF52510  09                bra.s   loc_FFF52519  ; XREF OUT: 0xFFF52519:loc_FFF52519
loc_FFF52511:
  ; XREF IN: 0xFFF52508(Code_Near_Jump)
  FFF52511  71014B            add     #7Ch+var_31, sp, r1
  FFF52514  EF82              mov.l   r8, r2
  FFF52516  399CFE            bsr.w   sub_FFF523B2  ; XREF OUT: 0xFFF523B2:sub_FFF523B2
loc_FFF52519:
  ; XREF IN: 0xFFF52482(Code_Near_Jump), 0xFFF524FD(Code_Near_Jump), 0xFFF52504(Code_Near_Jump), 0xFFF52510(Code_Near_Jump)
  FFF52519  6217              add     #1, r7
loc_FFF5251B:
  ; XREF IN: 0xFFF52470(Code_Near_Jump)
  FFF5251B  5F77              movu.w  r7, r7
  FFF5251D  47B7              cmp     r11, r7
  FFF5251F  2805              bge.b   loc_FFF52524  ; XREF OUT: 0xFFF52524:loc_FFF52524
  FFF52521  3852FF            bra.w   loc_FFF52473  ; XREF OUT: 0xFFF52473:loc_FFF52473
loc_FFF52524:
  ; XREF IN: 0xFFF5251F(Code_Near_Jump)
  FFF52524  590E74            movu.b  7Ch+var_8[sp], r14
  FFF52527  610E              cmp     #0, r14
  FFF52529  2018              beq.b   loc_FFF52541  ; XREF OUT: 0xFFF52541:loc_FFF52541
  FFF5252B  6605              mov.l   #0, r5
  FFF5252D  73517CD901        add     #1D97Ch, r5, r1
  FFF52532  FB22D3CE0000      mov.l   #byte_CED3, r2  ; XREF OUT: 0x0000CED3:byte_CED3
  FFF52538  4351              sub     r5, r1
  FFF5253A  754371            mov.l   #71h, r3 ; 'q'
  FFF5253D  051050FC          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
loc_FFF52541:
  ; XREF IN: 0xFFF52529(Code_Near_Jump)
  FFF52541  EF91              mov.l   r9, r1
  FFF52543  3F6C26            rtsd    #98h, r6-r12
