; ============================================================================
; Function: sub_FFF28C7C
; Address:  0xFFF28C7C - 0xFFF28ED0 (size=596 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C13F (sub_FFF1C0A5) [Code_Near_Call]
; Callees (112):
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
;   -> 0xFFF1D3C9 (sub_FFF1D3C9) [Code_Near_Call]
;   -> 0xFFF39314 (sub_FFF39314) [Code_Near_Call]
;   -> 0xFFF39516 (sub_FFF39516) [Code_Near_Call]
;   -> 0xFFF0F487 (sub_FFF0F487) [Code_Near_Call]
;   -> 0xFFF107BA (sub_FFF107BA) [Code_Near_Call]
;   -> 0xFFF43283 (sub_FFF43283) [Code_Near_Call]
;   -> 0xFFF19934 (sub_FFF19934) [Code_Near_Call]
;   -> 0xFFF1DECF (sub_FFF1DECF) [Code_Near_Call]
;   -> 0xFFF2433E (sub_FFF2433E) [Code_Near_Call]
;   -> 0xFFF3CEFD (sub_FFF3CEFD) [Code_Near_Call]
;   -> 0xFFF0C94B (sub_FFF0C94B) [Code_Near_Call]
;   -> 0xFFF06F67 (sub_FFF06F67) [Code_Near_Call]
;   -> 0xFFF06F87 (sub_FFF06F87) [Code_Near_Call]
;   -> 0xFFF238A3 (sub_FFF238A3) [Code_Near_Call]
;   -> 0xFFF1F4C7 (sub_FFF1F4C7) [Code_Near_Call]
;   -> 0xFFF57EA9 (sub_FFF57EA9) [Code_Near_Call]
;   -> 0xFFF1769D (sub_FFF1769D) [Code_Near_Call]
;   -> 0xFFF140C9 (sub_FFF140C9) [Code_Near_Call]
;   -> 0xFFF43173 (sub_FFF43173) [Code_Near_Call]
;   -> 0xFFF0EC95 (sub_FFF0EC95) [Code_Near_Call]
;   -> 0xFFF362DD (sub_FFF362DD) [Code_Near_Call]
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF688F6 (sub_FFF688F6) [Code_Near_Call]
;   -> 0xFFF50579 (sub_FFF50579) [Code_Near_Call]
;   -> 0xFFF41339 (sub_FFF41339) [Code_Near_Call]
;   -> 0xFFF416F9 (sub_FFF416F9) [Code_Near_Call]
;   -> 0xFFF4184B (sub_FFF4184B) [Code_Near_Call]
;   -> 0xFFF3A24B (sub_FFF3A24B) [Code_Near_Call]
;   -> 0xFFF3698E (sub_FFF3698E) [Code_Near_Call]
;   -> 0xFFF423C3 (sub_FFF423C3) [Code_Near_Call]
;   -> 0xFFF05B26 (sub_FFF05B26) [Code_Near_Call]
;   -> 0xFFF43863 (sub_FFF43863) [Code_Near_Call]
;   -> 0xFFF4394F (sub_FFF4394F) [Code_Near_Call]
;   -> 0xFFF42830 (sub_FFF42830) [Code_Near_Call]
;   -> 0xFFF42681 (sub_FFF42681) [Code_Near_Call]
;   -> 0xFFF42A6F (sub_FFF42A6F) [Code_Near_Call]
;   -> 0xFFF18D60 (sub_FFF18D60) [Code_Near_Call]
;   -> 0xFFF18F4B (sub_FFF18F4B) [Code_Near_Call]
;   -> 0xFFF3AD60 (sub_FFF3AD60) [Code_Near_Call]
;   -> 0xFFF3E76F (sub_FFF3E76F) [Code_Near_Call]
;   -> 0xFFF0EB84 (sub_FFF0EB84) [Code_Near_Call]
;   -> 0xFFF1A450 (sub_FFF1A450) [Code_Near_Call]
;   -> 0xFFF54F27 (sub_FFF54F27) [Code_Near_Call]
;   -> 0xFFF504F8 (sub_FFF504F8) [Code_Near_Call]
;   -> 0xFFF20CDB (sub_FFF20CDB) [Code_Near_Call]
;   -> 0xFFF05C1A (sub_FFF05C0F) [Code_Near_Call]
;   -> 0xFFF3D6F5 (sub_FFF3D6F5) [Code_Near_Call]
;   -> 0xFFF19636 (sub_FFF19636) [Code_Near_Call]
;   -> 0xFFF1987A (sub_FFF1987A) [Code_Near_Call]
;   ... (62 more callees)
; ============================================================================

sub_FFF28C7C:
  ; XREF IN: 0xFFF1C13F(Code_Near_Call)
  FFF28C7C  6E68              pushm   r6-r8
  FFF28C7E  FB32B8D50000      mov.l   #byte_D5B8, r3  ; XREF OUT: 0x0000D5B8:byte_D5B8
  FFF28C84  5835              movu.b  [r3], r5
  FFF28C86  6105              cmp     #0, r5
  FFF28C88  2121              bne.b   loc_FFF28CA9  ; XREF OUT: 0xFFF28CA9:loc_FFF28CA9
  FFF28C8A  FB5206D90000      mov.l   #byte_D906, r5  ; XREF OUT: 0x0000D906:byte_D906
  FFF28C90  F457              btst    #7, [r5].b
  FFF28C92  2117              bne.b   loc_FFF28CA9  ; XREF OUT: 0xFFF28CA9:loc_FFF28CA9
  FFF28C94  F456              btst    #6, [r5].b
  FFF28C96  2113              bne.b   loc_FFF28CA9  ; XREF OUT: 0xFFF28CA9:loc_FFF28CA9
  FFF28C98  FB4202D60000      mov.l   #byte_D602, r4  ; XREF OUT: 0x0000D602:byte_D602
  FFF28C9E  5845              movu.b  [r4], r5
  FFF28CA0  6105              cmp     #0, r5
  FFF28CA2  1F                bne.s   loc_FFF28CA9  ; XREF OUT: 0xFFF28CA9:loc_FFF28CA9
  FFF28CA3  6611              mov.l   #1, r1
  FFF28CA5  052BCFFD          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
loc_FFF28CA9:
  ; XREF IN: 0xFFF28C88(Code_Near_Jump), 0xFFF28C92(Code_Near_Jump), 0xFFF28C96(Code_Near_Jump), 0xFFF28CA2(Code_Near_Jump)
  FFF28CA9  052047FF          bsr.a   sub_FFF1D3C9  ; XREF OUT: 0xFFF1D3C9:sub_FFF1D3C9
  FFF28CAD  FB62EAD50000      mov.l   #byte_D5EA, r6  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF28CB3  B3ED              movu.b  0Fh[r6], r5
  FFF28CB5  FB7219AF0000      mov.l   #byte_AF19, r7  ; XREF OUT: 0x0000AF19:byte_AF19
  FFF28CBB  64F5              and     #0Fh, r5
  FFF28CBD  C375              mov.b   r5, [r7]
  FFF28CBF  62E6              add     #0Eh, r6
  FFF28CC1  FB82B9D50000      mov.l   #byte_D5B9, r8  ; XREF OUT: 0x0000D5B9:byte_D5B9
loc_FFF28CC7:
  ; XREF IN: 0xFFF28EC4(Code_Near_Jump), 0xFFF28ECA(Code_Near_Jump)
  FFF28CC7  054D0601          bsr.a   sub_FFF39314  ; XREF OUT: 0xFFF39314:sub_FFF39314
  FFF28CCB  054B0801          bsr.a   sub_FFF39516  ; XREF OUT: 0xFFF39516:sub_FFF39516
  FFF28CCF  05B867FE          bsr.a   sub_FFF0F487  ; XREF OUT: 0xFFF0F487:sub_FFF0F487
  FFF28CD3  6601              mov.l   #0, r1
  FFF28CD5  05E57AFE          bsr.a   sub_FFF107BA  ; XREF OUT: 0xFFF107BA:sub_FFF107BA
  FFF28CD9  6611              mov.l   #1, r1
  FFF28CDB  05DF7AFE          bsr.a   sub_FFF107BA  ; XREF OUT: 0xFFF107BA:sub_FFF107BA
  FFF28CDF  05A4A501          bsr.a   sub_FFF43283  ; XREF OUT: 0xFFF43283:sub_FFF43283
  FFF28CE3  05510CFF          bsr.a   sub_FFF19934  ; XREF OUT: 0xFFF19934:sub_FFF19934
  FFF28CE7  05E851FF          bsr.a   sub_FFF1DECF  ; XREF OUT: 0xFFF1DECF:sub_FFF1DECF
  FFF28CEB  0553B6FF          bsr.a   sub_FFF2433E  ; XREF OUT: 0xFFF2433E:sub_FFF2433E
  FFF28CEF  050E4201          bsr.a   sub_FFF3CEFD  ; XREF OUT: 0xFFF3CEFD:sub_FFF3CEFD
  FFF28CF3  05583CFE          bsr.a   sub_FFF0C94B  ; XREF OUT: 0xFFF0C94B:sub_FFF0C94B
  FFF28CF7  0570E2FD          bsr.a   sub_FFF06F67  ; XREF OUT: 0xFFF06F67:sub_FFF06F67
  FFF28CFB  058CE2FD          bsr.a   sub_FFF06F87  ; XREF OUT: 0xFFF06F87:sub_FFF06F87
  FFF28CFF  05A4ABFF          bsr.a   sub_FFF238A3  ; XREF OUT: 0xFFF238A3:sub_FFF238A3
  FFF28D03  05C467FF          bsr.a   sub_FFF1F4C7  ; XREF OUT: 0xFFF1F4C7:sub_FFF1F4C7
  FFF28D07  05A2F102          bsr.a   sub_FFF57EA9  ; XREF OUT: 0xFFF57EA9:sub_FFF57EA9
  FFF28D0B  0592E9FE          bsr.a   sub_FFF1769D  ; XREF OUT: 0xFFF1769D:sub_FFF1769D
  FFF28D0F  05BAB3FE          bsr.a   sub_FFF140C9  ; XREF OUT: 0xFFF140C9:sub_FFF140C9
  FFF28D13  0560A401          bsr.a   sub_FFF43173  ; XREF OUT: 0xFFF43173:sub_FFF43173
  FFF28D17  057E5FFE          bsr.a   sub_FFF0EC95  ; XREF OUT: 0xFFF0EC95:sub_FFF0EC95
  FFF28D1B  05C2D500          bsr.a   sub_FFF362DD  ; XREF OUT: 0xFFF362DD:sub_FFF362DD
  FFF28D1F  B06D              movu.b  1[r6], r5
  FFF28D21  64F5              and     #0Fh, r5
  FFF28D23  4475              cmp     [r7], r5
  FFF28D25  2014              beq.b   loc_FFF28D39  ; XREF OUT: 0xFFF28D39:loc_FFF28D39
  FFF28D27  05AFE000          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF28D2B  6101              cmp     #0, r1
  FFF28D2D  210C              bne.b   loc_FFF28D39  ; XREF OUT: 0xFFF28D39:loc_FFF28D39
  FFF28D2F  B06D              movu.b  1[r6], r5
  FFF28D31  64F5              and     #0Fh, r5
  FFF28D33  C375              mov.b   r5, [r7]
  FFF28D35  05C1FB03          bsr.a   sub_FFF688F6  ; XREF OUT: 0xFFF688F6:sub_FFF688F6
loc_FFF28D39:
  ; XREF IN: 0xFFF28D25(Code_Near_Jump), 0xFFF28D2D(Code_Near_Jump)
  FFF28D39  05407802          bsr.a   sub_FFF50579  ; XREF OUT: 0xFFF50579:sub_FFF50579
  FFF28D3D  05FC8501          bsr.a   sub_FFF41339  ; XREF OUT: 0xFFF41339:sub_FFF41339
  FFF28D41  05B88901          bsr.a   sub_FFF416F9  ; XREF OUT: 0xFFF416F9:sub_FFF416F9
  FFF28D45  05068B01          bsr.a   sub_FFF4184B  ; XREF OUT: 0xFFF4184B:sub_FFF4184B
  FFF28D49  05021501          bsr.a   sub_FFF3A24B  ; XREF OUT: 0xFFF3A24B:sub_FFF3A24B
  FFF28D4D  0541DC00          bsr.a   sub_FFF3698E  ; XREF OUT: 0xFFF3698E:sub_FFF3698E
  FFF28D51  05729601          bsr.a   sub_FFF423C3  ; XREF OUT: 0xFFF423C3:sub_FFF423C3
  FFF28D55  05D1CDFD          bsr.a   sub_FFF05B26  ; XREF OUT: 0xFFF05B26:sub_FFF05B26
  FFF28D59  050AAB01          bsr.a   sub_FFF43863  ; XREF OUT: 0xFFF43863:sub_FFF43863
  FFF28D5D  05F2AB01          bsr.a   sub_FFF4394F  ; XREF OUT: 0xFFF4394F:sub_FFF4394F
  FFF28D61  05CF9A01          bsr.a   sub_FFF42830  ; XREF OUT: 0xFFF42830:sub_FFF42830
  FFF28D65  051C9901          bsr.a   sub_FFF42681  ; XREF OUT: 0xFFF42681:sub_FFF42681
  FFF28D69  05069D01          bsr.a   sub_FFF42A6F  ; XREF OUT: 0xFFF42A6F:sub_FFF42A6F
  FFF28D6D  05F3FFFE          bsr.a   sub_FFF18D60  ; XREF OUT: 0xFFF18D60:sub_FFF18D60
  FFF28D71  05DA01FF          bsr.a   sub_FFF18F4B  ; XREF OUT: 0xFFF18F4B:sub_FFF18F4B
  FFF28D75  05EB1F01          bsr.a   sub_FFF3AD60  ; XREF OUT: 0xFFF3AD60:sub_FFF3AD60
  FFF28D79  05F65901          bsr.a   sub_FFF3E76F  ; XREF OUT: 0xFFF3E76F:sub_FFF3E76F
  FFF28D7D  05075EFE          bsr.a   sub_FFF0EB84  ; XREF OUT: 0xFFF0EB84:sub_FFF0EB84
  FFF28D81  05CF16FF          bsr.a   sub_FFF1A450  ; XREF OUT: 0xFFF1A450:sub_FFF1A450
  FFF28D85  05A2C102          bsr.a   sub_FFF54F27  ; XREF OUT: 0xFFF54F27:sub_FFF54F27
  FFF28D89  056F7702          bsr.a   sub_FFF504F8  ; XREF OUT: 0xFFF504F8:sub_FFF504F8
  FFF28D8D  054E7FFF          bsr.a   sub_FFF20CDB  ; XREF OUT: 0xFFF20CDB:sub_FFF20CDB
  FFF28D91  0589CEFD          bsr.a   loc_FFF05C1A  ; XREF OUT: 0xFFF05C1A:loc_FFF05C1A
  FFF28D95  05604901          bsr.a   sub_FFF3D6F5  ; XREF OUT: 0xFFF3D6F5:sub_FFF3D6F5
  FFF28D99  059D08FF          bsr.a   sub_FFF19636  ; XREF OUT: 0xFFF19636:sub_FFF19636
  FFF28D9D  05DD0AFF          bsr.a   sub_FFF1987A  ; XREF OUT: 0xFFF1987A:sub_FFF1987A
  FFF28DA1  05CCCF00          bsr.a   sub_FFF35D6D  ; XREF OUT: 0xFFF35D6D:sub_FFF35D6D
  FFF28DA5  05EA98FE          bsr.a   sub_FFF1268F  ; XREF OUT: 0xFFF1268F:sub_FFF1268F
  FFF28DA9  05BC09FF          bsr.a   sub_FFF19765  ; XREF OUT: 0xFFF19765:sub_FFF19765
  FFF28DAD  05135E02          bsr.a   sub_FFF4EBC0  ; XREF OUT: 0xFFF4EBC0:sub_FFF4EBC0
  FFF28DB1  050DCB01          bsr.a   sub_FFF458BE  ; XREF OUT: 0xFFF458BE:sub_FFF458BE
  FFF28DB5  05C7C901          bsr.a   sub_FFF4577C  ; XREF OUT: 0xFFF4577C:sub_FFF4577C
  FFF28DB9  0541B001          bsr.a   sub_FFF43DFA  ; XREF OUT: 0xFFF43DFA:sub_FFF43DFA
  FFF28DBD  05B4B101          bsr.a   sub_FFF43F71  ; XREF OUT: 0xFFF43F71:sub_FFF43F71
  FFF28DC1  05C6B301          bsr.a   sub_FFF44187  ; XREF OUT: 0xFFF44187:sub_FFF44187
  FFF28DC5  051CB401          bsr.a   sub_FFF441E1  ; XREF OUT: 0xFFF441E1:sub_FFF441E1
  FFF28DC9  0548B401          bsr.a   sub_FFF44211  ; XREF OUT: 0xFFF44211:sub_FFF44211
  FFF28DCD  059BB501          bsr.a   sub_FFF44368  ; XREF OUT: 0xFFF44368:sub_FFF44368
  FFF28DD1  05F1B401          bsr.a   sub_FFF442C2  ; XREF OUT: 0xFFF442C2:sub_FFF442C2
  FFF28DD5  0515B001          bsr.a   sub_FFF43DEA  ; XREF OUT: 0xFFF43DEA:sub_FFF43DEA
  FFF28DD9  0580D301          bsr.a   sub_FFF46159  ; XREF OUT: 0xFFF46159:sub_FFF46159
  FFF28DDD  0536ED01          bsr.a   sub_FFF47B13  ; XREF OUT: 0xFFF47B13:sub_FFF47B13
  FFF28DE1  05A25802          bsr.a   sub_FFF4E683  ; XREF OUT: 0xFFF4E683:sub_FFF4E683
  FFF28DE5  059DD001          bsr.a   sub_FFF45E82  ; XREF OUT: 0xFFF45E82:sub_FFF45E82
  FFF28DE9  0544F5FE          bsr.a   sub_FFF1832D  ; XREF OUT: 0xFFF1832D:sub_FFF1832D
  FFF28DED  6601              mov.l   #0, r1
  FFF28DEF  05B6D500          bsr.a   sub_FFF363A5  ; XREF OUT: 0xFFF363A5:sub_FFF363A5
  FFF28DF3  05AF06FF          bsr.a   sub_FFF194A2  ; XREF OUT: 0xFFF194A2:sub_FFF194A2
  FFF28DF7  05F902FF          bsr.a   sub_FFF190F0  ; XREF OUT: 0xFFF190F0:sub_FFF190F0
  FFF28DFB  05E505FF          bsr.a   sub_FFF193E0  ; XREF OUT: 0xFFF193E0:sub_FFF193E0
  FFF28DFF  05CC08FF          bsr.a   sub_FFF196CB  ; XREF OUT: 0xFFF196CB:sub_FFF196CB
  FFF28E03  0569A8FE          bsr.a   sub_FFF1366C  ; XREF OUT: 0xFFF1366C:sub_FFF1366C
  FFF28E07  059C5001          bsr.a   sub_FFF3DEA3  ; XREF OUT: 0xFFF3DEA3:sub_FFF3DEA3
  FFF28E0B  05BFC000          bsr.a   sub_FFF34ECA  ; XREF OUT: 0xFFF34ECA:sub_FFF34ECA
  FFF28E0F  0518C300          bsr.a   sub_FFF35127  ; XREF OUT: 0xFFF35127:sub_FFF35127
  FFF28E13  05C8CB00          bsr.a   sub_FFF359DB  ; XREF OUT: 0xFFF359DB:sub_FFF359DB
  FFF28E17  05B37901          bsr.a   sub_FFF407CA  ; XREF OUT: 0xFFF407CA:sub_FFF407CA
  FFF28E1B  05B9BB02          bsr.a   sub_FFF549D4  ; XREF OUT: 0xFFF549D4:sub_FFF549D4
  FFF28E1F  05B2BD02          bsr.a   sub_FFF54BD1  ; XREF OUT: 0xFFF54BD1:sub_FFF54BD1
  FFF28E23  05A5BE02          bsr.a   sub_FFF54CC8  ; XREF OUT: 0xFFF54CC8:sub_FFF54CC8
  FFF28E27  0546C0FF          bsr.a   sub_FFF24E6D  ; XREF OUT: 0xFFF24E6D:sub_FFF24E6D
  FFF28E2B  05883903          bsr.a   sub_FFF5C7B3  ; XREF OUT: 0xFFF5C7B3:sub_FFF5C7B3
  FFF28E2F  05D86F02          bsr.a   sub_FFF4FE07  ; XREF OUT: 0xFFF4FE07:sub_FFF4FE07
  FFF28E33  0526A702          bsr.a   sub_FFF53559  ; XREF OUT: 0xFFF53559:sub_FFF53559
  FFF28E37  054ED802          bsr.a   sub_FFF56685  ; XREF OUT: 0xFFF56685:sub_FFF56685
  FFF28E3B  054A3B02          bsr.a   sub_FFF4C985  ; XREF OUT: 0xFFF4C985:sub_FFF4C985
  FFF28E3F  05743802          bsr.a   sub_FFF4C6B3  ; XREF OUT: 0xFFF4C6B3:sub_FFF4C6B3
  FFF28E43  39A3FD            bsr.w   sub_FFF28BE6  ; XREF OUT: 0xFFF28BE6:sub_FFF28BE6
  FFF28E46  051FC1FF          bsr.a   sub_FFF24F65  ; XREF OUT: 0xFFF24F65:sub_FFF24F65
  FFF28E4A  056FAF02          bsr.a   sub_FFF53DB9  ; XREF OUT: 0xFFF53DB9:sub_FFF53DB9
  FFF28E4E  052E8502          bsr.a   sub_FFF5137C  ; XREF OUT: 0xFFF5137C:sub_FFF5137C
  FFF28E52  059482FE          bsr.a   sub_FFF110E6  ; XREF OUT: 0xFFF110E6:sub_FFF110E6
  FFF28E56  05E2A302          bsr.a   sub_FFF53238  ; XREF OUT: 0xFFF53238:sub_FFF53238
  FFF28E5A  053BB000          bsr.a   sub_FFF33E95  ; XREF OUT: 0xFFF33E95:sub_FFF33E95
  FFF28E5E  0541BDFF          bsr.a   sub_FFF24B9F  ; XREF OUT: 0xFFF24B9F:sub_FFF24B9F
  FFF28E62  0581C1FF          bsr.a   sub_FFF24FE3  ; XREF OUT: 0xFFF24FE3:sub_FFF24FE3
  FFF28E66  0595B8FF          bsr.a   sub_FFF246FB  ; XREF OUT: 0xFFF246FB:sub_FFF246FB
  FFF28E6A  05FAA001          bsr.a   sub_FFF42F64  ; XREF OUT: 0xFFF42F64:sub_FFF42F64
  FFF28E6E  0590BF03          bsr.a   sub_FFF64DFE  ; XREF OUT: 0xFFF64DFE:sub_FFF64DFE
  FFF28E72  05481404          bsr.a   sub_FFF6A2BA  ; XREF OUT: 0xFFF6A2BA:sub_FFF6A2BA
  FFF28E76  05F3BB00          bsr.a   sub_FFF34A69  ; XREF OUT: 0xFFF34A69:sub_FFF34A69
  FFF28E7A  057A5702          bsr.a   sub_FFF4E5F4  ; XREF OUT: 0xFFF4E5F4:sub_FFF4E5F4
  FFF28E7E  05F9B5FE          bsr.a   sub_FFF14477  ; XREF OUT: 0xFFF14477:sub_FFF14477
  FFF28E82  059CF2FE          bsr.a   sub_FFF1811E  ; XREF OUT: 0xFFF1811E:sub_FFF1811E
  FFF28E86  FB32B8D50000      mov.l   #byte_D5B8, r3  ; XREF OUT: 0x0000D5B8:byte_D5B8
  FFF28E8C  5835              movu.b  [r3], r5
  FFF28E8E  6105              cmp     #0, r5
  FFF28E90  213D              bne.b   loc_FFF28ECD  ; XREF OUT: 0xFFF28ECD:loc_FFF28ECD
  FFF28E92  05EB32FE          bsr.a   sub_FFF0C17D  ; XREF OUT: 0xFFF0C17D:sub_FFF0C17D
  FFF28E96  6121              cmp     #2, r1
  FFF28E98  2035              beq.b   loc_FFF28ECD  ; XREF OUT: 0xFFF28ECD:loc_FFF28ECD
  FFF28E9A  6131              cmp     #3, r1
  FFF28E9C  2031              beq.b   loc_FFF28ECD  ; XREF OUT: 0xFFF28ECD:loc_FFF28ECD
  FFF28E9E  6111              cmp     #1, r1
  FFF28EA0  202D              beq.b   loc_FFF28ECD  ; XREF OUT: 0xFFF28ECD:loc_FFF28ECD
  FFF28EA2  6601              mov.l   #0, r1
  FFF28EA4  0506B6FF          bsr.a   sub_FFF244AA  ; XREF OUT: 0xFFF244AA:sub_FFF244AA
  FFF28EA8  5885              movu.b  [r8], r5
  FFF28EAA  6105              cmp     #0, r5
  FFF28EAC  2121              bne.b   loc_FFF28ECD  ; XREF OUT: 0xFFF28ECD:loc_FFF28ECD
  FFF28EAE  05FCB4FF          bsr.a   sub_FFF243AA  ; XREF OUT: 0xFFF243AA:sub_FFF243AA
  FFF28EB2  058045FF          bsr.a   sub_FFF1D432  ; XREF OUT: 0xFFF1D432:sub_FFF1D432
  FFF28EB6  5885              movu.b  [r8], r5
  FFF28EB8  6105              cmp     #0, r5
  FFF28EBA  2113              bne.b   loc_FFF28ECD  ; XREF OUT: 0xFFF28ECD:loc_FFF28ECD
  FFF28EBC  FB5E03C008        mov.l   #byte_8C003, r5  ; XREF OUT: 0x0008C003:byte_8C003
  FFF28EC1  F55440            btst    #4, 40h[r5].b
  FFF28EC4  3B03FE            bne.w   loc_FFF28CC7  ; XREF OUT: 0xFFF28CC7:loc_FFF28CC7
  FFF28EC7  397202            bsr.w   sub_FFF29139  ; XREF OUT: 0xFFF29139:sub_FFF29139
  FFF28ECA  38FDFD            bra.w   loc_FFF28CC7  ; XREF OUT: 0xFFF28CC7:loc_FFF28CC7
loc_FFF28ECD:
  ; XREF IN: 0xFFF28E90(Code_Near_Jump), 0xFFF28E98(Code_Near_Jump), 0xFFF28E9C(Code_Near_Jump), 0xFFF28EA0(Code_Near_Jump), 0xFFF28EAC(Code_Near_Jump), 0xFFF28EBA(Code_Near_Jump)
  FFF28ECD  3F6803            rtsd    #0Ch, r6-r8
