; ============================================================================
; Function: sub_FFF5F01A
; Address:  0xFFF5F01A - 0xFFF5F1C9 (size=431 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F37A (sub_FFF5F2D9) [Code_Near_Call]
; Callees (14):
;   -> 0xFFF665AA (sub_FFF665AA) [Code_Near_Call]
;   -> 0xFFF64E63 (sub_FFF64E63) [Code_Near_Call]
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF613DD (sub_FFF613DD) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Call]
;   -> 0xFFF5DCD5 (sub_FFF5DCD5) [Code_Near_Call]
;   -> 0xFFF64B1E (sub_FFF64B1E) [Code_Near_Call]
;   -> 0xFFF64B10 (sub_FFF64B10) [Code_Near_Call]
;   -> 0xFFF6142D (sub_FFF6142D) [Code_Near_Call]
;   -> 0xFFF61405 (sub_FFF61405) [Code_Near_Call]
;   -> 0xFFF1AEBA (sub_FFF1AEBA) [Code_Near_Call]
;   -> 0xFFF5DCAB (sub_FFF5DCAB) [Code_Near_Call]
;   -> 0xFFF64B17 (sub_FFF64B17) [Code_Near_Call]
;   -> 0xFFF64B09 (sub_FFF64B09) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EFAF: 'C:\\IC-7100\\Voice'
; ============================================================================

sub_FFF5F01A:
  ; XREF IN: 0xFFF5F37A(Code_Near_Call)
  FFF5F01A  6E6A              pushm   r6-r10
  FFF5F01C  720058FF          add     #-0A8h, sp, sp
  FFF5F020  EF16              mov.l   r1, r6
  FFF5F022  EF01              mov.l   sp, r1
  FFF5F024  05867500          bsr.a   sub_FFF665AA  ; XREF OUT: 0xFFF665AA:sub_FFF665AA
  FFF5F028  5B65              movu.b  r6, r5
  FFF5F02A  FB821C77F8FF      mov.l   #unk_FFF8771C, r8  ; XREF OUT: 0xFFF8771C:unk_FFF8771C
  FFF5F030  751548            mul     #48h, r5 ; 'H'
  FFF5F033  4B58              add     r5, r8
  FFF5F035  ED8501            mov.l   4[r8], r5
  FFF5F038  EF02              mov.l   sp, r2
  FFF5F03A  5853              movu.b  [r5], r3
  FFF5F03C  710108            add     #0A8h+var_A0, sp, r1
  FFF5F03F  05245E00          bsr.a   sub_FFF64E63  ; XREF OUT: 0xFFF64E63:sub_FFF64E63
  FFF5F043  71011C            add     #0A8h+var_8C, sp, r1
  FFF5F046  6602              mov.l   #0, r2
  FFF5F048  FB36FF            mov.l   #-1, r3
  FFF5F04B  FB92AFEFF9FF      mov.l   #aCIc7100Voice_1, r9; "C:\\IC-7100\\Voice"  ; XREF OUT: 0xFFF9EFAF:aCIc7100Voice_1
  FFF5F051  7F80              suntil.b
  FFF5F053  710208            add     #0A8h+var_A0, sp, r2
  FFF5F056  6011              sub     #1, r1
  FFF5F058  7F87              smovu
  FFF5F05A  71015C            add     #0A8h+var_4C, sp, r1
  FFF5F05D  399DDD            bsr.w   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF5F060  71035C            add     #0A8h+var_4C, sp, r3
  FFF5F063  72029400          add     #0A8h+var_14, sp, r2
  FFF5F067  EF91              mov.l   r9, r1
  FFF5F069  397423            bsr.w   sub_FFF613DD  ; XREF OUT: 0xFFF613DD:sub_FFF613DD
  FFF5F06C  754244            mov.l   #44h, r2 ; 'D'
  FFF5F06F  39EFDE            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF5F072  EF16              mov.l   r1, r6
  FFF5F074  7501FB            cmp     #-5, r1
  FFF5F077  2111              bne.b   loc_FFF5F088  ; XREF OUT: 0xFFF5F088:loc_FFF5F088
  FFF5F079  ED8505            mov.l   14h[r8], r5
  FFF5F07C  F85600            mov.l   #0, [r5]
  FFF5F07F  ED8504            mov.l   10h[r8], r5
  FFF5F082  F85600            mov.l   #0, [r5]
  FFF5F085  383F01            bra.w   loc_FFF5F1C4  ; XREF OUT: 0xFFF5F1C4:loc_FFF5F1C4
loc_FFF5F088:
  ; XREF IN: 0xFFF5F077(Code_Near_Jump)
  FFF5F088  6106              cmp     #0, r6
  FFF5F08A  3B3A01            bne.w   loc_FFF5F1C4  ; XREF OUT: 0xFFF5F1C4:loc_FFF5F1C4
  FFF5F08D  660A              mov.l   #0, r10
  FFF5F08F  5882              movu.b  [r8], r2
  FFF5F091  EFA1              mov.l   r10, r1
  FFF5F093  3942EC            bsr.w   sub_FFF5DCD5  ; XREF OUT: 0xFFF5DCD5:sub_FFF5DCD5
  FFF5F096  5881              movu.b  [r8], r1
  FFF5F098  ED8705            mov.l   14h[r8], r7
  FFF5F09B  05835A00          bsr.a   sub_FFF64B1E  ; XREF OUT: 0xFFF64B1E:sub_FFF64B1E
  FFF5F09F  EF16              mov.l   r1, r6
  FFF5F0A1  5881              movu.b  [r8], r1
  FFF5F0A3  056D5A00          bsr.a   sub_FFF64B10  ; XREF OUT: 0xFFF64B10:sub_FFF64B10
  FFF5F0A7  7EAA              push.l  r10
  FFF5F0A9  7EA1              push.l  r1
  FFF5F0AB  7EA6              push.l  r6
  FFF5F0AD  6040              sub     #4, sp
  FFF5F0AF  ED0129            mov.l   0B8h+var_14[sp], r1
  FFF5F0B2  F8090101          mov.w   #101h, 0B8h+var_B8[sp]
  FFF5F0B6  7204A800          add     #0B8h+var_10, sp, r4
  FFF5F0BA  7203AC00          add     #0B8h+var_C, sp, r3
  FFF5F0BE  EF72              mov.l   r7, r2
  FFF5F0C0  396D23            bsr.w   sub_FFF6142D  ; XREF OUT: 0xFFF6142D:sub_FFF6142D
  FFF5F0C3  710010            add     #10h, sp, sp
  FFF5F0C6  754244            mov.l   #44h, r2 ; 'D'
  FFF5F0C9  3995DE            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF5F0CC  EF16              mov.l   r1, r6
  FFF5F0CE  ED0125            mov.l   0A8h+var_14[sp], r1
  FFF5F0D1  393423            bsr.w   sub_FFF61405  ; XREF OUT: 0xFFF61405:sub_FFF61405
  FFF5F0D4  754244            mov.l   #44h, r2 ; 'D'
  FFF5F0D7  3987DE            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF5F0DA  6106              cmp     #0, r6
  FFF5F0DC  3BE800            bne.w   loc_FFF5F1C4  ; XREF OUT: 0xFFF5F1C4:loc_FFF5F1C4
  FFF5F0DF  ED8405            mov.l   14h[r8], r4
  FFF5F0E2  ED850B            mov.l   2Ch[r8], r5
  FFF5F0E5  71011C            add     #0A8h+var_8C, sp, r1
  FFF5F0E8  E045              mov.l   [r4], [r5]
  FFF5F0EA  ED850A            mov.l   28h[r8], r5
  FFF5F0ED  EF92              mov.l   r9, r2
  FFF5F0EF  E10527            mov.l   0A8h+var_C[sp], [r5]
  FFF5F0F2  ED8507            mov.l   1Ch[r8], r5
  FFF5F0F5  FB36FF            mov.l   #-1, r3
  FFF5F0F8  E10526            mov.l   0A8h+var_10[sp], [r5]
  FFF5F0FB  ED850C            mov.l   30h[r8], r5
  FFF5F0FE  F85400            mov.b   #0, [r5]
  FFF5F101  ED8508            mov.l   20h[r8], r5
  FFF5F104  F859FFFF          mov.w   #-1, [r5]
  FFF5F108  7F87              smovu
  FFF5F10A  F9062800          mov.l   #0, 0A8h+var_8[sp]
  FFF5F10E  71020B            add     #0A8h+var_9D, sp, r2
  FFF5F111  7201A000          add     #0A8h+var_8, sp, r1
  FFF5F115  6663              mov.l   #6, r3
  FFF5F117  05A3BDFB          bsr.a   sub_FFF1AEBA  ; XREF OUT: 0xFFF1AEBA:sub_FFF1AEBA
  FFF5F11B  ED8502            mov.l   8[r8], r5
  FFF5F11E  71011C            add     #0A8h+var_8C, sp, r1
  FFF5F121  E10528            mov.l   0A8h+var_8[sp], [r5]
  FFF5F124  6602              mov.l   #0, r2
  FFF5F126  FB36FF            mov.l   #-1, r3
  FFF5F129  7F80              suntil.b
  FFF5F12B  710208            add     #0A8h+var_A0, sp, r2
  FFF5F12E  6011              sub     #1, r1
  FFF5F130  7F87              smovu
  FFF5F132  71015C            add     #0A8h+var_4C, sp, r1
  FFF5F135  39C5DC            bsr.w   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF5F138  71035C            add     #0A8h+var_4C, sp, r3
  FFF5F13B  72029400          add     #0A8h+var_14, sp, r2
  FFF5F13F  71011C            add     #0A8h+var_8C, sp, r1
  FFF5F142  399B22            bsr.w   sub_FFF613DD  ; XREF OUT: 0xFFF613DD:sub_FFF613DD
  FFF5F145  754244            mov.l   #44h, r2 ; 'D'
  FFF5F148  3916DE            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF5F14B  EF16              mov.l   r1, r6
  FFF5F14D  7501FB            cmp     #-5, r1
  FFF5F150  2110              bne.b   loc_FFF5F160  ; XREF OUT: 0xFFF5F160:loc_FFF5F160
  FFF5F152  ED8504            mov.l   10h[r8], r5
  FFF5F155  F85600            mov.l   #0, [r5]
  FFF5F158  ED8503            mov.l   0Ch[r8], r5
  FFF5F15B  F85400            mov.b   #0, [r5]
  FFF5F15E  2E66              bra.b   loc_FFF5F1C4  ; XREF OUT: 0xFFF5F1C4:loc_FFF5F1C4
loc_FFF5F160:
  ; XREF IN: 0xFFF5F150(Code_Near_Jump)
  FFF5F160  6106              cmp     #0, r6
  FFF5F162  2162              bne.b   loc_FFF5F1C4  ; XREF OUT: 0xFFF5F1C4:loc_FFF5F1C4
  FFF5F164  ED8503            mov.l   0Ch[r8], r5
  FFF5F167  EFA1              mov.l   r10, r1
  FFF5F169  F85401            mov.b   #1, [r5]
  FFF5F16C  5882              movu.b  [r8], r2
  FFF5F16E  393DEB            bsr.w   sub_FFF5DCAB  ; XREF OUT: 0xFFF5DCAB:sub_FFF5DCAB
  FFF5F171  5881              movu.b  [r8], r1
  FFF5F173  05A45900          bsr.a   sub_FFF64B17  ; XREF OUT: 0xFFF64B17:sub_FFF64B17
  FFF5F177  EF16              mov.l   r1, r6
  FFF5F179  5881              movu.b  [r8], r1
  FFF5F17B  058E5900          bsr.a   sub_FFF64B09  ; XREF OUT: 0xFFF64B09:sub_FFF64B09
  FFF5F17F  F50A28            push.l  0A8h+var_8[sp]
  FFF5F182  7EA1              push.l  r1
  FFF5F184  7EA6              push.l  r6
  FFF5F186  6040              sub     #4, sp
  FFF5F188  ED0129            mov.l   0B8h+var_14[sp], r1
  FFF5F18B  F8090201          mov.w   #102h, 0B8h+var_B8[sp]
  FFF5F18F  7204A800          add     #0B8h+var_10, sp, r4
  FFF5F193  718310            add     #10h, r8, r3
  FFF5F196  7202B400          add     #0B8h+var_4, sp, r2
  FFF5F19A  399322            bsr.w   sub_FFF6142D  ; XREF OUT: 0xFFF6142D:sub_FFF6142D
  FFF5F19D  710010            add     #10h, sp, sp
  FFF5F1A0  754244            mov.l   #44h, r2 ; 'D'
  FFF5F1A3  39BBDD            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF5F1A6  EF16              mov.l   r1, r6
  FFF5F1A8  ED0125            mov.l   0A8h+var_14[sp], r1
  FFF5F1AB  395A22            bsr.w   sub_FFF61405  ; XREF OUT: 0xFFF61405:sub_FFF61405
  FFF5F1AE  754244            mov.l   #44h, r2 ; 'D'
  FFF5F1B1  39ADDD            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF5F1B4  6106              cmp     #0, r6
  FFF5F1B6  1F                bne.s   loc_FFF5F1BD  ; XREF OUT: 0xFFF5F1BD:loc_FFF5F1BD
  FFF5F1B7  ED850D            mov.l   34h[r8], r5
  FFF5F1BA  F85400            mov.b   #0, [r5]
loc_FFF5F1BD:
  ; XREF IN: 0xFFF5F1B6(Code_Near_Jump)
  FFF5F1BD  ED8509            mov.l   24h[r8], r5
  FFF5F1C0  F859FFFF          mov.w   #-1, [r5]
loc_FFF5F1C4:
  ; XREF IN: 0xFFF5F085(Code_Near_Jump), 0xFFF5F08A(Code_Near_Jump), 0xFFF5F0DC(Code_Near_Jump), 0xFFF5F15E(Code_Near_Jump), 0xFFF5F162(Code_Near_Jump)
  FFF5F1C4  EF61              mov.l   r6, r1
  FFF5F1C6  3F6A2F            rtsd    #0BCh, r6-r10
