; ============================================================================
; Function: sub_FFF5E522
; Address:  0xFFF5E522 - 0xFFF5E772 (size=592 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF5E4C9 (sub_FFF5E4A0) [Code_Near_Call]
;   <- 0xFFF5E932 (sub_FFF5E91A) [Code_Near_Call]
;   <- 0xFFF5F011 (sub_FFF5EF90) [Code_Near_Call]
;   <- 0xFFF6D3F2 (sub_FFF6D3AB) [Code_Near_Call]
;   <- 0xFFF6E761 (sub_FFF6E71A) [Code_Near_Call]
;   <- 0xFFF6F84E (sub_FFF6F81B) [Code_Near_Call]
;   <- 0xFFF79BD6 (sub_FFF79B1D) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF0068C (sub_FFF0068C) [Code_Near_Call]
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF5D0F8 (sub_FFF5D0F8) [Code_Near_Call]
;   -> 0xFFF5E2BC (sub_FFF5E2BC) [Code_Near_Call]
;   -> 0xFFF64ADB (sub_FFF64ADB) [Code_Near_Call]
;   -> 0xFFF00650 (sub_FFF00650) [Code_Near_Call]
; Strings referenced (9):
;   0xFFF9EF95: 'C:\\IC-7100'
;   0xFFF9EFC2: 'C:\\IC-7100\\Setting'
;   0xFFF9EFAF: 'C:\\IC-7100\\Voice'
;   0xFFF9EFD5: 'C:\\IC-7100\\Reply'
;   0xFFF9EFE6: 'C:\\IC-7100\\VoiceTx'
;   0xFFF9EFF9: 'C:\\IC-7100\\QsoLog'
;   0xFFF9F00B: 'C:\\IC-7100\\RxLog'
;   0xFFF9F01C: 'C:\\IC-7100\\Decode'
;   0xFFF9F02E: 'C:\\IC-7100\\Decode\\Rtty'
; ============================================================================

sub_FFF5E522:
  ; XREF IN: 0xFFF5E4C9(Code_Near_Call), 0xFFF5E932(Code_Near_Call), 0xFFF5F011(Code_Near_Call), 0xFFF6D3F2(Code_Near_Call), 0xFFF6E761(Code_Near_Call), 0xFFF6F84E(Code_Near_Call), 0xFFF79BD6(Code_Near_Call)
  FFF5E522  6E69              pushm   r6-r9
  FFF5E524  720070FF          add     #-90h, sp, sp
  FFF5E528  EF17              mov.l   r1, r7
  FFF5E52A  5B39              movu.b  r3, r9
  FFF5E52C  66B1              mov.l   #0Bh, r1
  FFF5E52E  EF28              mov.l   r2, r8
  FFF5E530  055C21FA          bsr.a   sub_FFF0068C  ; XREF OUT: 0xFFF0068C:sub_FFF0068C
  FFF5E534  6109              cmp     #0, r9
  FFF5E536  2045              beq.b   loc_FFF5E57B  ; XREF OUT: 0xFFF5E57B:loc_FFF5E57B
  FFF5E538  6602              mov.l   #0, r2
  FFF5E53A  FB421D160100      mov.l   #byte_1161D, r4  ; XREF OUT: 0x0001161D:byte_1161D
  FFF5E540  C342              mov.b   r2, [r4]
  FFF5E542  FB421E160100      mov.l   #byte_1161E, r4  ; XREF OUT: 0x0001161E:byte_1161E
  FFF5E548  C342              mov.b   r2, [r4]
  FFF5E54A  FB421F160100      mov.l   #byte_1161F, r4  ; XREF OUT: 0x0001161F:byte_1161F
  FFF5E550  C342              mov.b   r2, [r4]
  FFF5E552  FB4220160100      mov.l   #byte_11620, r4  ; XREF OUT: 0x00011620:byte_11620
  FFF5E558  C342              mov.b   r2, [r4]
  FFF5E55A  FB4289160100      mov.l   #byte_11689, r4  ; XREF OUT: 0x00011689:byte_11689
  FFF5E560  F84401            mov.b   #1, [r4]
  FFF5E563  FB42A7160100      mov.l   #byte_116A7, r4  ; XREF OUT: 0x000116A7:byte_116A7
  FFF5E569  C342              mov.b   r2, [r4]
  FFF5E56B  FB42A8160100      mov.l   #byte_116A8, r4  ; XREF OUT: 0x000116A8:byte_116A8
  FFF5E571  C342              mov.b   r2, [r4]
  FFF5E573  EF01              mov.l   sp, r1
  FFF5E575  754338            mov.l   #38h, r3 ; '8'
  FFF5E578  7F88              sstr.b
  FFF5E57A  0E                bra.s   loc_FFF5E580  ; XREF OUT: 0xFFF5E580:loc_FFF5E580
loc_FFF5E57B:
  ; XREF IN: 0xFFF5E536(Code_Near_Jump)
  FFF5E57B  EF01              mov.l   sp, r1
  FFF5E57D  397DE8            bsr.w   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
loc_FFF5E580:
  ; XREF IN: 0xFFF5E57A(Code_Near_Jump)
  FFF5E580  F874FF            mov.b   #-1, [r7]
  FFF5E583  710138            add     #90h+var_58, sp, r1
  FFF5E586  FB2295EFF9FF      mov.l   #aCIc7100_0, r2; "C:\\IC-7100"  ; XREF OUT: 0xFFF9EF95:aCIc7100_0
  FFF5E58C  66B3              mov.l   #0Bh, r3
  FFF5E58E  7F87              smovu
  FFF5E590  EF02              mov.l   sp, r2
  FFF5E592  710138            add     #90h+var_58, sp, r1
  FFF5E595  3963EB            bsr.w   sub_FFF5D0F8  ; XREF OUT: 0xFFF5D0F8:sub_FFF5D0F8
  FFF5E598  711600            add     #0, r1, r6
  FFF5E59B  2013              beq.b   loc_FFF5E5AE  ; XREF OUT: 0xFFF5E5AE:loc_FFF5E5AE
  FFF5E59D  EF02              mov.l   sp, r2
  FFF5E59F  710138            add     #90h+var_58, sp, r1
  FFF5E5A2  391AFD            bsr.w   sub_FFF5E2BC  ; XREF OUT: 0xFFF5E2BC:sub_FFF5E2BC
  FFF5E5A5  711600            add     #0, r1, r6
  FFF5E5A8  3BBF01            bne.w   loc_FFF5E767  ; XREF OUT: 0xFFF5E767:loc_FFF5E767
  FFF5E5AB  F87400            mov.b   #0, [r7]
loc_FFF5E5AE:
  ; XREF IN: 0xFFF5E59B(Code_Near_Jump)
  FFF5E5AE  FB4230140000      mov.l   #byte_1430, r4  ; XREF OUT: 0x00001430:byte_1430
  FFF5E5B4  EF85              mov.l   r8, r5
  FFF5E5B6  E10404            mov.l   90h+var_80[sp], [r4]
  FFF5E5B9  6415              and     #1, r5
  FFF5E5BB  202B              beq.b   loc_FFF5E5E6  ; XREF OUT: 0xFFF5E5E6:loc_FFF5E5E6
  FFF5E5BD  710138            add     #90h+var_58, sp, r1
  FFF5E5C0  FB22C2EFF9FF      mov.l   #aCIc7100Setting_0, r2; "C:\\IC-7100\\Setting"  ; XREF OUT: 0xFFF9EFC2:aCIc7100Setting_0
  FFF5E5C6  754313            mov.l   #13h, r3
  FFF5E5C9  7F87              smovu
  FFF5E5CB  EF02              mov.l   sp, r2
  FFF5E5CD  710138            add     #90h+var_58, sp, r1
  FFF5E5D0  3928EB            bsr.w   sub_FFF5D0F8  ; XREF OUT: 0xFFF5D0F8:sub_FFF5D0F8
  FFF5E5D3  711600            add     #0, r1, r6
  FFF5E5D6  2010              beq.b   loc_FFF5E5E6  ; XREF OUT: 0xFFF5E5E6:loc_FFF5E5E6
  FFF5E5D8  EF02              mov.l   sp, r2
  FFF5E5DA  710138            add     #90h+var_58, sp, r1
  FFF5E5DD  39DFFC            bsr.w   sub_FFF5E2BC  ; XREF OUT: 0xFFF5E2BC:sub_FFF5E2BC
  FFF5E5E0  711600            add     #0, r1, r6
  FFF5E5E3  3B8401            bne.w   loc_FFF5E767  ; XREF OUT: 0xFFF5E767:loc_FFF5E767
loc_FFF5E5E6:
  ; XREF IN: 0xFFF5E5BB(Code_Near_Jump), 0xFFF5E5D6(Code_Near_Jump)
  FFF5E5E6  EF85              mov.l   r8, r5
  FFF5E5E8  6425              and     #2, r5
  FFF5E5EA  2046              beq.b   loc_FFF5E630  ; XREF OUT: 0xFFF5E630:loc_FFF5E630
  FFF5E5EC  710138            add     #90h+var_58, sp, r1
  FFF5E5EF  FB22AFEFF9FF      mov.l   #aCIc7100Voice_1, r2; "C:\\IC-7100\\Voice"  ; XREF OUT: 0xFFF9EFAF:aCIc7100Voice_1
  FFF5E5F5  754311            mov.l   #11h, r3
  FFF5E5F8  7F87              smovu
  FFF5E5FA  EF02              mov.l   sp, r2
  FFF5E5FC  710138            add     #90h+var_58, sp, r1
  FFF5E5FF  39F9EA            bsr.w   sub_FFF5D0F8  ; XREF OUT: 0xFFF5D0F8:sub_FFF5D0F8
  FFF5E602  711600            add     #0, r1, r6
  FFF5E605  2022              beq.b   loc_FFF5E627  ; XREF OUT: 0xFFF5E627:loc_FFF5E627
  FFF5E607  EF02              mov.l   sp, r2
  FFF5E609  710138            add     #90h+var_58, sp, r1
  FFF5E60C  39B0FC            bsr.w   sub_FFF5E2BC  ; XREF OUT: 0xFFF5E2BC:sub_FFF5E2BC
  FFF5E60F  711600            add     #0, r1, r6
  FFF5E612  3B5501            bne.w   loc_FFF5E767  ; XREF OUT: 0xFFF5E767:loc_FFF5E767
  FFF5E615  6109              cmp     #0, r9
  FFF5E617  1A                bne.s   loc_FFF5E621  ; XREF OUT: 0xFFF5E621:loc_FFF5E621
  FFF5E618  FB4208180000      mov.l   #byte_1808, r4  ; XREF OUT: 0x00001808:byte_1808
  FFF5E61E  F84600            mov.l   #0, [r4]
loc_FFF5E621:
  ; XREF IN: 0xFFF5E617(Code_Near_Jump)
  FFF5E621  6601              mov.l   #0, r1
  FFF5E623  05B86400          bsr.a   sub_FFF64ADB  ; XREF OUT: 0xFFF64ADB:sub_FFF64ADB
loc_FFF5E627:
  ; XREF IN: 0xFFF5E605(Code_Near_Jump)
  FFF5E627  FB4238140000      mov.l   #byte_1438, r4  ; XREF OUT: 0x00001438:byte_1438
  FFF5E62D  E10404            mov.l   90h+var_80[sp], [r4]
loc_FFF5E630:
  ; XREF IN: 0xFFF5E5EA(Code_Near_Jump)
  FFF5E630  EF85              mov.l   r8, r5
  FFF5E632  6445              and     #4, r5
  FFF5E634  202B              beq.b   loc_FFF5E65F  ; XREF OUT: 0xFFF5E65F:loc_FFF5E65F
  FFF5E636  710138            add     #90h+var_58, sp, r1
  FFF5E639  FB22D5EFF9FF      mov.l   #aCIc7100Reply, r2; "C:\\IC-7100\\Reply"  ; XREF OUT: 0xFFF9EFD5:aCIc7100Reply
  FFF5E63F  754311            mov.l   #11h, r3
  FFF5E642  7F87              smovu
  FFF5E644  EF02              mov.l   sp, r2
  FFF5E646  710138            add     #90h+var_58, sp, r1
  FFF5E649  39AFEA            bsr.w   sub_FFF5D0F8  ; XREF OUT: 0xFFF5D0F8:sub_FFF5D0F8
  FFF5E64C  711600            add     #0, r1, r6
  FFF5E64F  2010              beq.b   loc_FFF5E65F  ; XREF OUT: 0xFFF5E65F:loc_FFF5E65F
  FFF5E651  EF02              mov.l   sp, r2
  FFF5E653  710138            add     #90h+var_58, sp, r1
  FFF5E656  3966FC            bsr.w   sub_FFF5E2BC  ; XREF OUT: 0xFFF5E2BC:sub_FFF5E2BC
  FFF5E659  711600            add     #0, r1, r6
  FFF5E65C  3B0B01            bne.w   loc_FFF5E767  ; XREF OUT: 0xFFF5E767:loc_FFF5E767
loc_FFF5E65F:
  ; XREF IN: 0xFFF5E634(Code_Near_Jump), 0xFFF5E64F(Code_Near_Jump)
  FFF5E65F  EF85              mov.l   r8, r5
  FFF5E661  752510            and     #10h, r5
  FFF5E664  202B              beq.b   loc_FFF5E68F  ; XREF OUT: 0xFFF5E68F:loc_FFF5E68F
  FFF5E666  710138            add     #90h+var_58, sp, r1
  FFF5E669  FB22E6EFF9FF      mov.l   #aCIc7100Voicetx_0, r2; "C:\\IC-7100\\VoiceTx"  ; XREF OUT: 0xFFF9EFE6:aCIc7100Voicetx_0
  FFF5E66F  754313            mov.l   #13h, r3
  FFF5E672  7F87              smovu
  FFF5E674  EF02              mov.l   sp, r2
  FFF5E676  710138            add     #90h+var_58, sp, r1
  FFF5E679  397FEA            bsr.w   sub_FFF5D0F8  ; XREF OUT: 0xFFF5D0F8:sub_FFF5D0F8
  FFF5E67C  711600            add     #0, r1, r6
  FFF5E67F  2010              beq.b   loc_FFF5E68F  ; XREF OUT: 0xFFF5E68F:loc_FFF5E68F
  FFF5E681  EF02              mov.l   sp, r2
  FFF5E683  710138            add     #90h+var_58, sp, r1
  FFF5E686  3936FC            bsr.w   sub_FFF5E2BC  ; XREF OUT: 0xFFF5E2BC:sub_FFF5E2BC
  FFF5E689  711600            add     #0, r1, r6
  FFF5E68C  3BDB00            bne.w   loc_FFF5E767  ; XREF OUT: 0xFFF5E767:loc_FFF5E767
loc_FFF5E68F:
  ; XREF IN: 0xFFF5E664(Code_Near_Jump), 0xFFF5E67F(Code_Near_Jump)
  FFF5E68F  EF85              mov.l   r8, r5
  FFF5E691  752540            and     #40h, r5 ; '@'
  FFF5E694  2034              beq.b   loc_FFF5E6C8  ; XREF OUT: 0xFFF5E6C8:loc_FFF5E6C8
  FFF5E696  710138            add     #90h+var_58, sp, r1
  FFF5E699  FB22F9EFF9FF      mov.l   #aCIc7100Qsolog_0, r2; "C:\\IC-7100\\QsoLog"  ; XREF OUT: 0xFFF9EFF9:aCIc7100Qsolog_0
  FFF5E69F  754312            mov.l   #12h, r3
  FFF5E6A2  7F87              smovu
  FFF5E6A4  EF02              mov.l   sp, r2
  FFF5E6A6  710138            add     #90h+var_58, sp, r1
  FFF5E6A9  394FEA            bsr.w   sub_FFF5D0F8  ; XREF OUT: 0xFFF5D0F8:sub_FFF5D0F8
  FFF5E6AC  711600            add     #0, r1, r6
  FFF5E6AF  2010              beq.b   loc_FFF5E6BF  ; XREF OUT: 0xFFF5E6BF:loc_FFF5E6BF
  FFF5E6B1  EF02              mov.l   sp, r2
  FFF5E6B3  710138            add     #90h+var_58, sp, r1
  FFF5E6B6  3906FC            bsr.w   sub_FFF5E2BC  ; XREF OUT: 0xFFF5E2BC:sub_FFF5E2BC
  FFF5E6B9  711600            add     #0, r1, r6
  FFF5E6BC  3BAB00            bne.w   loc_FFF5E767  ; XREF OUT: 0xFFF5E767:loc_FFF5E767
loc_FFF5E6BF:
  ; XREF IN: 0xFFF5E6AF(Code_Near_Jump)
  FFF5E6BF  FB4244140000      mov.l   #byte_1444, r4  ; XREF OUT: 0x00001444:byte_1444
  FFF5E6C5  E10404            mov.l   90h+var_80[sp], [r4]
loc_FFF5E6C8:
  ; XREF IN: 0xFFF5E694(Code_Near_Jump)
  FFF5E6C8  EF85              mov.l   r8, r5
  FFF5E6CA  76258000          and     #80h, r5
  FFF5E6CE  2033              beq.b   loc_FFF5E701  ; XREF OUT: 0xFFF5E701:loc_FFF5E701
  FFF5E6D0  710138            add     #90h+var_58, sp, r1
  FFF5E6D3  FB220BF0F9FF      mov.l   #aCIc7100Rxlog_0, r2; "C:\\IC-7100\\RxLog"  ; XREF OUT: 0xFFF9F00B:aCIc7100Rxlog_0
  FFF5E6D9  754311            mov.l   #11h, r3
  FFF5E6DC  7F87              smovu
  FFF5E6DE  EF02              mov.l   sp, r2
  FFF5E6E0  710138            add     #90h+var_58, sp, r1
  FFF5E6E3  3915EA            bsr.w   sub_FFF5D0F8  ; XREF OUT: 0xFFF5D0F8:sub_FFF5D0F8
  FFF5E6E6  711600            add     #0, r1, r6
  FFF5E6E9  200F              beq.b   loc_FFF5E6F8  ; XREF OUT: 0xFFF5E6F8:loc_FFF5E6F8
  FFF5E6EB  EF02              mov.l   sp, r2
  FFF5E6ED  710138            add     #90h+var_58, sp, r1
  FFF5E6F0  39CCFB            bsr.w   sub_FFF5E2BC  ; XREF OUT: 0xFFF5E2BC:sub_FFF5E2BC
  FFF5E6F3  711600            add     #0, r1, r6
  FFF5E6F6  2171              bne.b   loc_FFF5E767  ; XREF OUT: 0xFFF5E767:loc_FFF5E767
loc_FFF5E6F8:
  ; XREF IN: 0xFFF5E6E9(Code_Near_Jump)
  FFF5E6F8  FB4240140000      mov.l   #byte_1440, r4  ; XREF OUT: 0x00001440:byte_1440
  FFF5E6FE  E10404            mov.l   90h+var_80[sp], [r4]
loc_FFF5E701:
  ; XREF IN: 0xFFF5E6CE(Code_Near_Jump)
  FFF5E701  6488              and     #8, r8
  FFF5E703  6108              cmp     #0, r8
  FFF5E705  2062              beq.b   loc_FFF5E767  ; XREF OUT: 0xFFF5E767:loc_FFF5E767
  FFF5E707  710138            add     #90h+var_58, sp, r1
  FFF5E70A  FB221CF0F9FF      mov.l   #aCIc7100Decode, r2; "C:\\IC-7100\\Decode"  ; XREF OUT: 0xFFF9F01C:aCIc7100Decode
  FFF5E710  754312            mov.l   #12h, r3
  FFF5E713  7F87              smovu
  FFF5E715  EF02              mov.l   sp, r2
  FFF5E717  710138            add     #90h+var_58, sp, r1
  FFF5E71A  39DEE9            bsr.w   sub_FFF5D0F8  ; XREF OUT: 0xFFF5D0F8:sub_FFF5D0F8
  FFF5E71D  6101              cmp     #0, r1
  FFF5E71F  200F              beq.b   loc_FFF5E72E  ; XREF OUT: 0xFFF5E72E:loc_FFF5E72E
  FFF5E721  EF02              mov.l   sp, r2
  FFF5E723  710138            add     #90h+var_58, sp, r1
  FFF5E726  3996FB            bsr.w   sub_FFF5E2BC  ; XREF OUT: 0xFFF5E2BC:sub_FFF5E2BC
  FFF5E729  711600            add     #0, r1, r6
  FFF5E72C  213B              bne.b   loc_FFF5E767  ; XREF OUT: 0xFFF5E767:loc_FFF5E767
loc_FFF5E72E:
  ; XREF IN: 0xFFF5E71F(Code_Near_Jump)
  FFF5E72E  FB4248140000      mov.l   #byte_1448, r4  ; XREF OUT: 0x00001448:byte_1448
  FFF5E734  E10404            mov.l   90h+var_80[sp], [r4]
  FFF5E737  710138            add     #90h+var_58, sp, r1
  FFF5E73A  FB222EF0F9FF      mov.l   #aCIc7100DecodeR_0, r2; "C:\\IC-7100\\Decode\\Rtty"  ; XREF OUT: 0xFFF9F02E:aCIc7100DecodeR_0
  FFF5E740  754317            mov.l   #17h, r3
  FFF5E743  7F87              smovu
  FFF5E745  EF02              mov.l   sp, r2
  FFF5E747  710138            add     #90h+var_58, sp, r1
  FFF5E74A  39AEE9            bsr.w   sub_FFF5D0F8  ; XREF OUT: 0xFFF5D0F8:sub_FFF5D0F8
  FFF5E74D  711600            add     #0, r1, r6
  FFF5E750  200E              beq.b   loc_FFF5E75E  ; XREF OUT: 0xFFF5E75E:loc_FFF5E75E
  FFF5E752  EF02              mov.l   sp, r2
  FFF5E754  710138            add     #90h+var_58, sp, r1
  FFF5E757  3965FB            bsr.w   sub_FFF5E2BC  ; XREF OUT: 0xFFF5E2BC:sub_FFF5E2BC
  FFF5E75A  711600            add     #0, r1, r6
  FFF5E75D  1A                bne.s   loc_FFF5E767  ; XREF OUT: 0xFFF5E767:loc_FFF5E767
loc_FFF5E75E:
  ; XREF IN: 0xFFF5E750(Code_Near_Jump)
  FFF5E75E  FB424C140000      mov.l   #byte_144C, r4  ; XREF OUT: 0x0000144C:byte_144C
  FFF5E764  E10404            mov.l   90h+var_80[sp], [r4]
loc_FFF5E767:
  ; XREF IN: 0xFFF5E5A8(Code_Near_Jump), 0xFFF5E5E3(Code_Near_Jump), 0xFFF5E612(Code_Near_Jump), 0xFFF5E65C(Code_Near_Jump), 0xFFF5E68C(Code_Near_Jump), 0xFFF5E6BC(Code_Near_Jump), 0xFFF5E6F6(Code_Near_Jump), 0xFFF5E705(Code_Near_Jump), ... (+2)
  FFF5E767  66B1              mov.l   #0Bh, r1
  FFF5E769  05E71EFA          bsr.a   sub_FFF00650  ; XREF OUT: 0xFFF00650:sub_FFF00650
  FFF5E76D  EF61              mov.l   r6, r1
  FFF5E76F  3F6928            rtsd    #0A0h, r6-r9
