; ============================================================================
; Function: sub_FFF652BD
; Address:  0xFFF652BD - 0xFFF65462 (size=421 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF5D84C (sub_FFF5D840) [Code_Near_Call]
;   <- 0xFFF63FE7 (sub_FFF63FA0) [Code_Near_Call]
;   <- 0xFFF64005 (sub_FFF63FA0) [Code_Near_Call]
;   <- 0xFFF64147 (sub_FFF6408C) [Code_Near_Call]
;   <- 0xFFF64157 (sub_FFF6408C) [Code_Near_Call]
;   <- 0xFFF641A5 (sub_FFF64167) [Code_Near_Call]
;   <- 0xFFF641C3 (sub_FFF64167) [Code_Near_Call]
;   <- 0xFFF6E3A7 (sub_FFF6E3A3) [Code_Near_Call]
;   <- 0xFFF6E3B2 (sub_FFF6E3AE) [Code_Near_Call]
;   <- 0xFFF6E3BD (sub_FFF6E3B9) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF613DD (sub_FFF613DD) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Call]
;   -> 0xFFF61476 (sub_FFF61476) [Code_Near_Call]
;   -> 0xFFF61405 (sub_FFF61405) [Code_Near_Call]
; Strings referenced (5):
;   0xFFF9F1AD: 'C:\\IC-7100\\Gps'
;   0xFFF9F1BC: 'C:\\IC-7100\\QsoLog'
;   0xFFF9F1CE: 'C:\\IC-7100\\RxLog'
;   0xFFF9F19C: 'C:\\IC-7100\\Voice'
;   0xFFF9F1E1: 'C:\\IC-7100\\Decode\\Rtty'
; ============================================================================

sub_FFF652BD:
  ; XREF IN: 0xFFF5D84C(Code_Near_Call), 0xFFF63FE7(Code_Near_Call), 0xFFF64005(Code_Near_Call), 0xFFF64147(Code_Near_Call), 0xFFF64157(Code_Near_Call), 0xFFF641A5(Code_Near_Call), 0xFFF641C3(Code_Near_Call), 0xFFF6E3A7(Code_Near_Call), ... (+2)
  FFF652BD  6E69              pushm   r6-r9
  FFF652BF  710090            add     #-70h, sp, sp
  FFF652C2  59152C            movu.b  2Ch[r1], r5
  FFF652C5  EF39              mov.l   r3, r9
  FFF652C7  EF17              mov.l   r1, r7
  FFF652C9  EF26              mov.l   r2, r6
  FFF652CB  6105              cmp     #0, r5
  FFF652CD  200F              beq.b   loc_FFF652DC  ; XREF OUT: 0xFFF652DC:loc_FFF652DC
  FFF652CF  6115              cmp     #1, r5
  FFF652D1  3AE100            beq.w   loc_FFF653B2  ; XREF OUT: 0xFFF653B2:loc_FFF653B2
  FFF652D4  6125              cmp     #2, r5
  FFF652D6  3A7401            beq.w   loc_FFF6544A  ; XREF OUT: 0xFFF6544A:loc_FFF6544A
  FFF652D9  388601            bra.w   loc_FFF6545F  ; XREF OUT: 0xFFF6545F:loc_FFF6545F
loc_FFF652DC:
  ; XREF IN: 0xFFF652CD(Code_Near_Jump)
  FFF652DC  AAF4              mov.l   28h[r7], r4
  FFF652DE  06857409          cmp     24h[r7].l, r4
  FFF652E2  2305              bltu.b  loc_FFF652E7  ; XREF OUT: 0xFFF652E7:loc_FFF652E7
  FFF652E4  385F01            bra.w   loc_FFF65443  ; XREF OUT: 0xFFF65443:loc_FFF65443
loc_FFF652E7:
  ; XREF IN: 0xFFF652E2(Code_Near_Jump)
  FFF652E7  FB82841A0000      mov.l   #byte_1A84, r8  ; XREF OUT: 0x00001A84:byte_1A84
  FFF652ED  EF81              mov.l   r8, r1
  FFF652EF  75431E            mov.l   #1Eh, r3
  FFF652F2  6602              mov.l   #0, r2
  FFF652F4  7F88              sstr.b
  FFF652F6  5B66              movu.b  r6, r6
  FFF652F8  6126              cmp     #2, r6
  FFF652FA  2111              bne.b   loc_FFF6530B  ; XREF OUT: 0xFFF6530B:loc_FFF6530B
  FFF652FC  EF81              mov.l   r8, r1
  FFF652FE  FB22ADF1F9FF      mov.l   #aCIc7100Gps, r2; "C:\\IC-7100\\Gps"  ; XREF OUT: 0xFFF9F1AD:aCIc7100Gps
  FFF65304  66F3              mov.l   #0Fh, r3
  FFF65306  7F87              smovu
  FFF65308  388200            bra.w   loc_FFF6538A  ; XREF OUT: 0xFFF6538A:loc_FFF6538A
loc_FFF6530B:
  ; XREF IN: 0xFFF652FA(Code_Near_Jump)
  FFF6530B  6156              cmp     #5, r6
  FFF6530D  2111              bne.b   loc_FFF6531E  ; XREF OUT: 0xFFF6531E:loc_FFF6531E
  FFF6530F  EF81              mov.l   r8, r1
  FFF65311  FB22BCF1F9FF      mov.l   #aCIc7100Qsolog_1, r2; "C:\\IC-7100\\QsoLog"  ; XREF OUT: 0xFFF9F1BC:aCIc7100Qsolog_1
  FFF65317  754312            mov.l   #12h, r3
  FFF6531A  7F87              smovu
  FFF6531C  2E6E              bra.b   loc_FFF6538A  ; XREF OUT: 0xFFF6538A:loc_FFF6538A
loc_FFF6531E:
  ; XREF IN: 0xFFF6530D(Code_Near_Jump)
  FFF6531E  6166              cmp     #6, r6
  FFF65320  2111              bne.b   loc_FFF65331  ; XREF OUT: 0xFFF65331:loc_FFF65331
  FFF65322  EF81              mov.l   r8, r1
  FFF65324  FB22CEF1F9FF      mov.l   #aCIc7100Rxlog_1, r2; "C:\\IC-7100\\RxLog"  ; XREF OUT: 0xFFF9F1CE:aCIc7100Rxlog_1
  FFF6532A  754311            mov.l   #11h, r3
  FFF6532D  7F87              smovu
  FFF6532F  2E5B              bra.b   loc_FFF6538A  ; XREF OUT: 0xFFF6538A:loc_FFF6538A
loc_FFF65331:
  ; XREF IN: 0xFFF65320(Code_Near_Jump)
  FFF65331  6106              cmp     #0, r6
  FFF65333  2111              bne.b   loc_FFF65344  ; XREF OUT: 0xFFF65344:loc_FFF65344
  FFF65335  EF81              mov.l   r8, r1
  FFF65337  FB229CF1F9FF      mov.l   #aCIc7100Voice_0, r2; "C:\\IC-7100\\Voice"  ; XREF OUT: 0xFFF9F19C:aCIc7100Voice_0
  FFF6533D  754311            mov.l   #11h, r3
  FFF65340  7F87              smovu
  FFF65342  2E48              bra.b   loc_FFF6538A  ; XREF OUT: 0xFFF6538A:loc_FFF6538A
loc_FFF65344:
  ; XREF IN: 0xFFF65333(Code_Near_Jump)
  FFF65344  6116              cmp     #1, r6
  FFF65346  2133              bne.b   loc_FFF65379  ; XREF OUT: 0xFFF65379:loc_FFF65379
  FFF65348  EF81              mov.l   r8, r1
  FFF6534A  FB229CF1F9FF      mov.l   #aCIc7100Voice_0, r2; "C:\\IC-7100\\Voice"  ; XREF OUT: 0xFFF9F19C:aCIc7100Voice_0
  FFF65350  754311            mov.l   #11h, r3
  FFF65353  7F87              smovu
  FFF65355  EF81              mov.l   r8, r1
  FFF65357  6602              mov.l   #0, r2
  FFF65359  FB36FF            mov.l   #-1, r3
  FFF6535C  7F80              suntil.b
  FFF6535E  FB22DFF1F9FF      mov.l   #asc_FFF9F1DF, r2; "\\"  ; XREF OUT: 0xFFF9F1DF:asc_FFF9F1DF
  FFF65364  6011              sub     #1, r1
  FFF65366  7F87              smovu
  FFF65368  EF81              mov.l   r8, r1
  FFF6536A  6602              mov.l   #0, r2
  FFF6536C  FB36FF            mov.l   #-1, r3
  FFF6536F  7F80              suntil.b
  FFF65371  EF92              mov.l   r9, r2
  FFF65373  6011              sub     #1, r1
  FFF65375  7F87              smovu
  FFF65377  2E13              bra.b   loc_FFF6538A  ; XREF OUT: 0xFFF6538A:loc_FFF6538A
loc_FFF65379:
  ; XREF IN: 0xFFF65346(Code_Near_Jump)
  FFF65379  6176              cmp     #7, r6
  FFF6537B  210F              bne.b   loc_FFF6538A  ; XREF OUT: 0xFFF6538A:loc_FFF6538A
  FFF6537D  EF81              mov.l   r8, r1
  FFF6537F  FB22E1F1F9FF      mov.l   #aCIc7100DecodeR_1, r2; "C:\\IC-7100\\Decode\\Rtty"  ; XREF OUT: 0xFFF9F1E1:aCIc7100DecodeR_1
  FFF65385  754317            mov.l   #17h, r3
  FFF65388  7F87              smovu
loc_FFF6538A:
  ; XREF IN: 0xFFF65308(Code_Near_Jump), 0xFFF6531C(Code_Near_Jump), 0xFFF6532F(Code_Near_Jump), 0xFFF65342(Code_Near_Jump), 0xFFF65377(Code_Near_Jump), 0xFFF6537B(Code_Near_Jump)
  FFF6538A  EF01              mov.l   sp, r1
  FFF6538C  056E7AFF          bsr.a   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF65390  E5700D03          mov.l   34h[r7], 70h+var_64[sp]
  FFF65394  EF03              mov.l   sp, r3
  FFF65396  717230            add     #30h, r7, r2 ; '0'
  FFF65399  EF81              mov.l   r8, r1
  FFF6539B  0542C0FF          bsr.a   sub_FFF613DD  ; XREF OUT: 0xFFF613DD:sub_FFF613DD
  FFF6539F  754244            mov.l   #44h, r2 ; 'D'
  FFF653A2  05BC7BFF          bsr.a   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF653A6  6101              cmp     #0, r1
  FFF653A8  3B9B00            bne.w   loc_FFF65443  ; XREF OUT: 0xFFF65443:loc_FFF65443
  FFF653AB  F9742C01          mov.b   #1, 2Ch[r7]
  FFF653AF  3F6920            rtsd    #80h, r6-r9
loc_FFF653B2:
  ; XREF IN: 0xFFF652D1(Code_Near_Jump)
  FFF653B2  FB62841A0000      mov.l   #byte_1A84, r6  ; XREF OUT: 0x00001A84:byte_1A84
  FFF653B8  710538            add     #70h+var_38, sp, r5
  FFF653BB  A0E5              mov.l   r5, 8[r6]
  FFF653BD  3D6637            mov.w   #37h, 0Ch[r6] ; '7'
  FFF653C0  E5760A0B          mov.l   28h[r7], 2Ch[r6]
  FFF653C4  AB71              mov.l   30h[r7], r1
  FFF653C6  EF62              mov.l   r6, r2
  FFF653C8  05AEC0FF          bsr.a   sub_FFF61476  ; XREF OUT: 0xFFF61476:sub_FFF61476
  FFF653CC  754244            mov.l   #44h, r2 ; 'D'
  FFF653CF  058F7BFF          bsr.a   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF653D3  6101              cmp     #0, r1
  FFF653D5  216E              bne.b   loc_FFF65443  ; XREF OUT: 0xFFF65443:loc_FFF65443
  FFF653D7  B3E5              movu.b  0Eh[r6], r5
  FFF653D9  ED680B            mov.l   2Ch[r6], r8
  FFF653DC  6135              cmp     #3, r5
  FFF653DE  211F              bne.b   loc_FFF653FD  ; XREF OUT: 0xFFF653FD:loc_FFF653FD
  FFF653E0  3D6637            mov.w   #37h, 0Ch[r6] ; '7'
  FFF653E3  E5660C0B          mov.l   30h[r6], 2Ch[r6]
  FFF653E7  AB71              mov.l   30h[r7], r1
  FFF653E9  EF62              mov.l   r6, r2
  FFF653EB  058BC0FF          bsr.a   sub_FFF61476  ; XREF OUT: 0xFFF61476:sub_FFF61476
  FFF653EF  754244            mov.l   #44h, r2 ; 'D'
  FFF653F2  056C7BFF          bsr.a   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF653F6  6101              cmp     #0, r1
  FFF653F8  15                beq.s   loc_FFF653FD  ; XREF OUT: 0xFFF653FD:loc_FFF653FD
  FFF653F9  F9742C02          mov.b   #2, 2Ch[r7]
loc_FFF653FD:
  ; XREF IN: 0xFFF653DE(Code_Near_Jump), 0xFFF653F8(Code_Near_Jump)
  FFF653FD  59752C            movu.b  2Ch[r7], r5
  FFF65400  6125              cmp     #2, r5
  FFF65402  205D              beq.b   loc_FFF6545F  ; XREF OUT: 0xFFF6545F:loc_FFF6545F
  FFF65404  597F20            movu.b  20h[r7], r15
  FFF65407  71F401            add     #1, r15, r4
  FFF6540A  5B44              movu.b  r4, r4
  FFF6540C  EF45              mov.l   r4, r5
  FFF6540E  FD748504          div     #4, r5
  FFF65412  6345              mul     #4, r5
  FFF65414  4354              sub     r5, r4
  FFF65416  5B41              movu.b  r4, r1
  FFF65418  457121            cmp     21h[r7], r1
  FFF6541B  2028              beq.b   loc_FFF65443  ; XREF OUT: 0xFFF65443:loc_FFF65443
  FFF6541D  AAF2              mov.l   28h[r7], r2
  FFF6541F  FF0328            sub     r2, r8, r3
  FFF65422  457338            cmp     38h[r7], r3
  FFF65425  2317              bltu.b  loc_FFF6543C  ; XREF OUT: 0xFFF6543C:loc_FFF6543C
  FFF65427  6C3F              shll    #3, r15
  FFF65429  4B7F              add     r7, r15
  FFF6542B  E3F2              mov.l   r2, [r15]
  FFF6542D  597420            movu.b  20h[r7], r4
  FFF65430  717504            add     #4, r7, r5
  FFF65433  6C34              shll    #3, r4
  FFF65435  4B45              add     r4, r5
  FFF65437  E353              mov.l   r3, [r5]
  FFF65439  C77120            mov.b   r1, 20h[r7]
loc_FFF6543C:
  ; XREF IN: 0xFFF65425(Code_Near_Jump)
  FFF6543C  E5670C0A          mov.l   30h[r6], 28h[r7]
  FFF65440  3F6920            rtsd    #80h, r6-r9
loc_FFF65443:
  ; XREF IN: 0xFFF652E4(Code_Near_Jump), 0xFFF653A8(Code_Near_Jump), 0xFFF653D5(Code_Near_Jump), 0xFFF6541B(Code_Near_Jump)
  FFF65443  F9742C02          mov.b   #2, 2Ch[r7]
  FFF65447  3F6920            rtsd    #80h, r6-r9
loc_FFF6544A:
  ; XREF IN: 0xFFF652D6(Code_Near_Jump)
  FFF6544A  AB71              mov.l   30h[r7], r1
  FFF6544C  05B9BFFF          bsr.a   sub_FFF61405  ; XREF OUT: 0xFFF61405:sub_FFF61405
  FFF65450  754244            mov.l   #44h, r2 ; 'D'
  FFF65453  050B7BFF          bsr.a   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF65457  F9760CFF          mov.l   #-1, 30h[r7]
  FFF6545B  F9742C03          mov.b   #3, 2Ch[r7]
loc_FFF6545F:
  ; XREF IN: 0xFFF652D9(Code_Near_Jump), 0xFFF65402(Code_Near_Jump)
  FFF6545F  3F6920            rtsd    #80h, r6-r9
