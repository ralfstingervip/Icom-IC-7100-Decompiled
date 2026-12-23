; ============================================================================
; Function: sub_FFF1AF5E
; Address:  0xFFF1AF5E - 0xFFF1B259 (size=763 bytes, chunks=1)
; Callees (9):
;   -> 0xFFF7B834 (sub_FFF7B834) [Code_Near_Call]
;   -> 0xFFF7BBF0 (sub_FFF7BBF0) [Code_Near_Call]
;   -> 0xFFF7BD59 (sub_FFF7BD59) [Code_Near_Call]
;   -> 0xFFF7B729 (sub_FFF7B729) [Code_Near_Call]
;   -> 0xFFF7B389 (sub_FFF7B389) [Code_Near_Call]
;   -> 0xFFF7B4D3 (sub_FFF7B4D3) [Code_Near_Call]
;   -> 0xFFF7B83B (sub_FFF7B83B) [Code_Near_Call]
;   -> 0xFFF7ADB7 (sub_FFF7ADB7) [Code_Near_Call]
;   -> 0xFFF7AFB4 (sub_FFF7AFB4) [Code_Near_Call]
; ============================================================================

sub_FFF1AF5E:
  FFF1AF5E  6E6A              pushm   r6-r10
  FFF1AF60  710098            add     #-68h, sp, sp
  FFF1AF63  EF38              mov.l   r3, r8
  FFF1AF65  EF26              mov.l   r2, r6
  FFF1AF67  EF1A              mov.l   r1, r10
  FFF1AF69  6124              cmp     #2, r4
  FFF1AF6B  17                beq.s   loc_FFF1AF72  ; XREF OUT: 0xFFF1AF72:loc_FFF1AF72
  FFF1AF6C  6114              cmp     #1, r4
  FFF1AF6E  202F              beq.b   loc_FFF1AF9D  ; XREF OUT: 0xFFF1AF9D:loc_FFF1AF9D
  FFF1AF70  2E58              bra.b   loc_FFF1AFC8  ; XREF OUT: 0xFFF1AFC8:loc_FFF1AFC8
loc_FFF1AF72:
  ; XREF IN: 0xFFF1AF6B(Code_Near_Jump)
  FFF1AF72  F80267F6AE40      mov.l   #40AEF667h, 68h+var_68[sp]
  FFF1AF78  F9020196438B6C    mov.l   #6C8B4396h, 68h+var_64[sp]
  FFF1AF7F  F90202D3DBAE40    mov.l   #40AEDBD3h, 68h+var_60[sp]
  FFF1AF86  F9020317D9CEF7    mov.l   #-83126E9h, 68h+var_5C[sp]
  FFF1AF8D  F902041EE9AE40    mov.l   #40AEE91Eh, 68h+var_58[sp]
  FFF1AF94  F90205EE7C3F35    mov.l   #353F7CEEh, 68h+var_54[sp]
  FFF1AF9B  2E56              bra.b   loc_FFF1AFF1  ; XREF OUT: 0xFFF1AFF1:loc_FFF1AFF1
loc_FFF1AF9D:
  ; XREF IN: 0xFFF1AF6E(Code_Near_Jump)
  FFF1AF9D  F802D7E7AA40      mov.l   #40AAE7D7h, 68h+var_68[sp]
  FFF1AFA3  F90201A4703D0A    mov.l   #0A3D70A4h, 68h+var_64[sp]
  FFF1AFAA  F90202BED0AA40    mov.l   #40AAD0BEh, 68h+var_60[sp]
  FFF1AFB1  F90203D122DBF9    mov.l   #-624DD2Fh, 68h+var_5C[sp]
  FFF1AFB8  F902044BDCAA40    mov.l   #40AADC4Bh, 68h+var_58[sp]
  FFF1AFBF  F9020506819543    mov.l   #43958106h, 68h+var_54[sp]
  FFF1AFC6  2E2B              bra.b   loc_FFF1AFF1  ; XREF OUT: 0xFFF1AFF1:loc_FFF1AFF1
loc_FFF1AFC8:
  ; XREF IN: 0xFFF1AF70(Code_Near_Jump)
  FFF1AFC8  F80223EAB840      mov.l   #40B8EA23h, 68h+var_68[sp]
  FFF1AFCE  F90201713D0AD7    mov.l   #-28F5C28Fh, 68h+var_64[sp]
  FFF1AFD5  F90202C1D4B840    mov.l   #40B8D4C1h, 68h+var_60[sp]
  FFF1AFDC  F902037B14AE47    mov.l   #47AE147Bh, 68h+var_5C[sp]
  FFF1AFE3  F9020472DFB840    mov.l   #40B8DF72h, 68h+var_58[sp]
  FFF1AFEA  F902059CC420B0    mov.l   #-4FDF3B64h, 68h+var_54[sp]
loc_FFF1AFF1:
  ; XREF IN: 0xFFF1AF9B(Code_Near_Jump), 0xFFF1AFC6(Code_Near_Jump)
  FFF1AFF1  A8E2              mov.l   8[r6], r2
  FFF1AFF3  A8E9              mov.l   0Ch[r6], r1
  FFF1AFF5  ED8402            mov.l   8[r8], r4
  FFF1AFF8  ED8303            mov.l   0Ch[r8], r3
  FFF1AFFB  05390806          bsr.a   sub_FFF7B834  ; XREF OUT: 0xFFF7B834:sub_FFF7B834
  FFF1AFFF  A182              mov.l   r2, 68h+var_50[sp]
  FFF1B001  A189              mov.l   r1, 68h+var_4C[sp]
  FFF1B003  EF24              mov.l   r2, r4
  FFF1B005  EF13              mov.l   r1, r3
  FFF1B007  6601              mov.l   #0, r1
  FFF1B009  FB220018C540      mov.l   #40C51800h, r2
  FFF1B00F  05E10B06          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF1B013  6101              cmp     #0, r1
  FFF1B015  2016              beq.b   loc_FFF1B02B  ; XREF OUT: 0xFFF1B02B:loc_FFF1B02B
  FFF1B017  A984              mov.l   68h+var_50[sp], r4
  FFF1B019  A98B              mov.l   68h+var_4C[sp], r3
  FFF1B01B  6601              mov.l   #0, r1
  FFF1B01D  FB220018D540      mov.l   #40D51800h, r2
  FFF1B023  05110806          bsr.a   sub_FFF7B834  ; XREF OUT: 0xFFF7B834:sub_FFF7B834
  FFF1B027  A182              mov.l   r2, 68h+var_50[sp]
  FFF1B029  A189              mov.l   r1, 68h+var_4C[sp]
loc_FFF1B02B:
  ; XREF IN: 0xFFF1B015(Code_Near_Jump)
  FFF1B02B  A982              mov.l   68h+var_50[sp], r2
  FFF1B02D  A989              mov.l   68h+var_4C[sp], r1
  FFF1B02F  6603              mov.l   #0, r3
  FFF1B031  FB420018C5C0      mov.l   #-3F3AE800h, r4
  FFF1B037  05B90B06          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF1B03B  6101              cmp     #0, r1
  FFF1B03D  2016              beq.b   loc_FFF1B053  ; XREF OUT: 0xFFF1B053:loc_FFF1B053
  FFF1B03F  A984              mov.l   68h+var_50[sp], r4
  FFF1B041  A98B              mov.l   68h+var_4C[sp], r3
  FFF1B043  6601              mov.l   #0, r1
  FFF1B045  FB220018D5C0      mov.l   #-3F2AE800h, r2
  FFF1B04B  05E90706          bsr.a   sub_FFF7B834  ; XREF OUT: 0xFFF7B834:sub_FFF7B834
  FFF1B04F  A182              mov.l   r2, 68h+var_50[sp]
  FFF1B051  A189              mov.l   r1, 68h+var_4C[sp]
loc_FFF1B053:
  ; XREF IN: 0xFFF1B03D(Code_Near_Jump)
  FFF1B053  EC82              mov.l   [r8], r2
  FFF1B055  ED8101            mov.l   4[r8], r1
  FFF1B058  FB3250455254      mov.l   #54524550h, r3
  FFF1B05E  FB42FB210940      mov.l   #400921FBh, r4
  FFF1B064  05F50C06          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF1B068  6603              mov.l   #0, r3
  FFF1B06A  FB420018C540      mov.l   #40C51800h, r4
  FFF1B070  05B90606          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF1B074  A202              mov.l   r2, 68h+var_48[sp]
  FFF1B076  A209              mov.l   r1, 68h+var_44[sp]
  FFF1B078  EC62              mov.l   [r6], r2
  FFF1B07A  A869              mov.l   4[r6], r1
  FFF1B07C  FB3250455254      mov.l   #54524550h, r3
  FFF1B082  FB42FB210940      mov.l   #400921FBh, r4
  FFF1B088  05D10C06          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF1B08C  6603              mov.l   #0, r3
  FFF1B08E  FB420018C540      mov.l   #40C51800h, r4
  FFF1B094  05950606          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF1B098  A282              mov.l   r2, 68h+var_40[sp]
  FFF1B09A  A289              mov.l   r1, 68h+var_3C[sp]
  FFF1B09C  A982              mov.l   68h+var_50[sp], r2
  FFF1B09E  A989              mov.l   68h+var_4C[sp], r1
  FFF1B0A0  FB3250455254      mov.l   #54524550h, r3
  FFF1B0A6  FB42FB210940      mov.l   #400921FBh, r4
  FFF1B0AC  05AD0C06          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF1B0B0  6603              mov.l   #0, r3
  FFF1B0B2  FB420018C540      mov.l   #40C51800h, r4
  FFF1B0B8  05710606          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF1B0BC  A182              mov.l   r2, 68h+var_50[sp]
  FFF1B0BE  A189              mov.l   r1, 68h+var_4C[sp]
  FFF1B0C0  AA02              mov.l   68h+var_48[sp], r2
  FFF1B0C2  AA09              mov.l   68h+var_44[sp], r1
  FFF1B0C4  05C50206          bsr.a   sub_FFF7B389  ; XREF OUT: 0xFFF7B389:sub_FFF7B389
  FFF1B0C8  A302              mov.l   r2, 68h+var_38[sp]
  FFF1B0CA  A309              mov.l   r1, 68h+var_34[sp]
  FFF1B0CC  AA02              mov.l   68h+var_48[sp], r2
  FFF1B0CE  AA09              mov.l   68h+var_44[sp], r1
  FFF1B0D0  05030406          bsr.a   sub_FFF7B4D3  ; XREF OUT: 0xFFF7B4D3:sub_FFF7B4D3
  FFF1B0D4  A382              mov.l   r2, 68h+var_30[sp]
  FFF1B0D6  A389              mov.l   r1, 68h+var_2C[sp]
  FFF1B0D8  AA82              mov.l   68h+var_40[sp], r2
  FFF1B0DA  AA89              mov.l   68h+var_3C[sp], r1
  FFF1B0DC  05AD0206          bsr.a   sub_FFF7B389  ; XREF OUT: 0xFFF7B389:sub_FFF7B389
  FFF1B0E0  A402              mov.l   r2, 68h+var_28[sp]
  FFF1B0E2  A409              mov.l   r1, 68h+var_24[sp]
  FFF1B0E4  AA82              mov.l   68h+var_40[sp], r2
  FFF1B0E6  AA89              mov.l   68h+var_3C[sp], r1
  FFF1B0E8  05EB0306          bsr.a   sub_FFF7B4D3  ; XREF OUT: 0xFFF7B4D3:sub_FFF7B4D3
  FFF1B0EC  A482              mov.l   r2, 68h+var_20[sp]
  FFF1B0EE  A489              mov.l   r1, 68h+var_1C[sp]
  FFF1B0F0  A982              mov.l   68h+var_50[sp], r2
  FFF1B0F2  A989              mov.l   68h+var_4C[sp], r1
  FFF1B0F4  05950206          bsr.a   sub_FFF7B389  ; XREF OUT: 0xFFF7B389:sub_FFF7B389
  FFF1B0F8  A502              mov.l   r2, 68h+var_18[sp]
  FFF1B0FA  A509              mov.l   r1, 68h+var_14[sp]
  FFF1B0FC  A982              mov.l   68h+var_50[sp], r2
  FFF1B0FE  A989              mov.l   68h+var_4C[sp], r1
  FFF1B100  05D30306          bsr.a   sub_FFF7B4D3  ; XREF OUT: 0xFFF7B4D3:sub_FFF7B4D3
  FFF1B104  A582              mov.l   r2, 68h+var_10[sp]
  FFF1B106  A589              mov.l   r1, 68h+var_C[sp]
  FFF1B108  AB82              mov.l   68h+var_30[sp], r2
  FFF1B10A  AB89              mov.l   68h+var_2C[sp], r1
  FFF1B10C  AC84              mov.l   68h+var_20[sp], r4
  FFF1B10E  AC8B              mov.l   68h+var_1C[sp], r3
  FFF1B110  05490C06          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF1B114  EF17              mov.l   r1, r7
  FFF1B116  EF26              mov.l   r2, r6
  FFF1B118  AB02              mov.l   68h+var_38[sp], r2
  FFF1B11A  AB09              mov.l   68h+var_34[sp], r1
  FFF1B11C  AC04              mov.l   68h+var_28[sp], r4
  FFF1B11E  AC0B              mov.l   68h+var_24[sp], r3
  FFF1B120  05390C06          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF1B124  AD04              mov.l   68h+var_18[sp], r4
  FFF1B126  AD0B              mov.l   68h+var_14[sp], r3
  FFF1B128  05310C06          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF1B12C  EF13              mov.l   r1, r3
  FFF1B12E  EF24              mov.l   r2, r4
  FFF1B130  EF62              mov.l   r6, r2
  FFF1B132  EF71              mov.l   r7, r1
  FFF1B134  05070706          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF1B138  057FFC05          bsr.a   sub_FFF7ADB7  ; XREF OUT: 0xFFF7ADB7:sub_FFF7ADB7
  FFF1B13C  EC87              mov.l   [r8], r7
  FFF1B13E  ED8601            mov.l   4[r8], r6
  FFF1B141  A602              mov.l   r2, 68h+var_8[sp]
  FFF1B143  A609              mov.l   r1, 68h+var_4[sp]
  FFF1B145  6601              mov.l   #0, r1
  FFF1B147  FB22709934C1      mov.l   #-3ECB6690h, r2
  FFF1B14D  EF74              mov.l   r7, r4
  FFF1B14F  EF63              mov.l   r6, r3
  FFF1B151  059F0A06          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF1B155  6101              cmp     #0, r1
  FFF1B157  201E              beq.b   loc_FFF1B175  ; XREF OUT: 0xFFF1B175:loc_FFF1B175
  FFF1B159  6603              mov.l   #0, r3
  FFF1B15B  FB4270993441      mov.l   #41349970h, r4
  FFF1B161  EF72              mov.l   r7, r2
  FFF1B163  EF61              mov.l   r6, r1
  FFF1B165  058B0A06          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF1B169  6101              cmp     #0, r1
  FFF1B16B  12                beq.s   loc_FFF1B175  ; XREF OUT: 0xFFF1B175:loc_FFF1B175
  FFF1B16C  E40006            mov.l   68h+var_68[sp], 68h+var_50[sp]
  FFF1B16F  E5000107          mov.l   68h+var_64[sp], 68h+var_4C[sp]
  FFF1B173  2E3A              bra.b   loc_FFF1B1AD  ; XREF OUT: 0xFFF1B1AD:loc_FFF1B1AD
loc_FFF1B175:
  ; XREF IN: 0xFFF1B157(Code_Near_Jump), 0xFFF1B16B(Code_Near_Jump)
  FFF1B175  6603              mov.l   #0, r3
  FFF1B177  FB4228E64EC1      mov.l   #-3EB119D8h, r4
  FFF1B17D  EF72              mov.l   r7, r2
  FFF1B17F  EF61              mov.l   r6, r1
  FFF1B181  056F0A06          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF1B185  6101              cmp     #0, r1
  FFF1B187  211E              bne.b   loc_FFF1B1A5  ; XREF OUT: 0xFFF1B1A5:loc_FFF1B1A5
  FFF1B189  6601              mov.l   #0, r1
  FFF1B18B  FB2228E64E41      mov.l   #414EE628h, r2
  FFF1B191  EF74              mov.l   r7, r4
  FFF1B193  EF63              mov.l   r6, r3
  FFF1B195  055B0A06          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF1B199  6101              cmp     #0, r1
  FFF1B19B  1A                bne.s   loc_FFF1B1A5  ; XREF OUT: 0xFFF1B1A5:loc_FFF1B1A5
  FFF1B19C  E5000406          mov.l   68h+var_58[sp], 68h+var_50[sp]
  FFF1B1A0  E5000507          mov.l   68h+var_54[sp], 68h+var_4C[sp]
  FFF1B1A4  09                bra.s   loc_FFF1B1AD  ; XREF OUT: 0xFFF1B1AD:loc_FFF1B1AD
loc_FFF1B1A5:
  ; XREF IN: 0xFFF1B187(Code_Near_Jump), 0xFFF1B19B(Code_Near_Jump)
  FFF1B1A5  E5000206          mov.l   68h+var_60[sp], 68h+var_50[sp]
  FFF1B1A9  E5000307          mov.l   68h+var_5C[sp], 68h+var_4C[sp]
loc_FFF1B1AD:
  ; XREF IN: 0xFFF1B173(Code_Near_Jump), 0xFFF1B1A4(Code_Near_Jump)
  FFF1B1AD  A982              mov.l   68h+var_50[sp], r2
  FFF1B1AF  A989              mov.l   68h+var_4C[sp], r1
  FFF1B1B1  AE04              mov.l   68h+var_8[sp], r4
  FFF1B1B3  AE0B              mov.l   68h+var_4[sp], r3
  FFF1B1B5  05A40B06          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF1B1B9  E3A2              mov.l   r2, [r10]
  FFF1B1BB  E7A101            mov.l   r1, 4[r10]
  FFF1B1BE  AC02              mov.l   68h+var_28[sp], r2
  FFF1B1C0  AC09              mov.l   68h+var_24[sp], r1
  FFF1B1C2  AD84              mov.l   68h+var_10[sp], r4
  FFF1B1C4  AD8B              mov.l   68h+var_C[sp], r3
  FFF1B1C6  05930B06          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF1B1CA  EF19              mov.l   r1, r9
  FFF1B1CC  EF28              mov.l   r2, r8
  FFF1B1CE  AB02              mov.l   68h+var_38[sp], r2
  FFF1B1D0  AB09              mov.l   68h+var_34[sp], r1
  FFF1B1D2  AC84              mov.l   68h+var_20[sp], r4
  FFF1B1D4  AC8B              mov.l   68h+var_1C[sp], r3
  FFF1B1D6  05830B06          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF1B1DA  EF17              mov.l   r1, r7
  FFF1B1DC  EF26              mov.l   r2, r6
  FFF1B1DE  AB82              mov.l   68h+var_30[sp], r2
  FFF1B1E0  AB89              mov.l   68h+var_2C[sp], r1
  FFF1B1E2  AC04              mov.l   68h+var_28[sp], r4
  FFF1B1E4  AC0B              mov.l   68h+var_24[sp], r3
  FFF1B1E6  05730B06          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF1B1EA  AD04              mov.l   68h+var_18[sp], r4
  FFF1B1EC  AD0B              mov.l   68h+var_14[sp], r3
  FFF1B1EE  056B0B06          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF1B1F2  EF13              mov.l   r1, r3
  FFF1B1F4  EF24              mov.l   r2, r4
  FFF1B1F6  EF62              mov.l   r6, r2
  FFF1B1F8  EF71              mov.l   r7, r1
  FFF1B1FA  053A0606          bsr.a   sub_FFF7B834  ; XREF OUT: 0xFFF7B834:sub_FFF7B834
  FFF1B1FE  EF13              mov.l   r1, r3
  FFF1B200  EF24              mov.l   r2, r4
  FFF1B202  EF82              mov.l   r8, r2
  FFF1B204  EF91              mov.l   r9, r1
  FFF1B206  05230506          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF1B20A  05AAFD05          bsr.a   sub_FFF7AFB4  ; XREF OUT: 0xFFF7AFB4:sub_FFF7AFB4
  FFF1B20E  6603              mov.l   #0, r3
  FFF1B210  FB4200806640      mov.l   #40668000h, r4
  FFF1B216  05430B06          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF1B21A  FB3250455254      mov.l   #54524550h, r3
  FFF1B220  FB42FB210940      mov.l   #400921FBh, r4
  FFF1B226  05030506          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF1B22A  6603              mov.l   #0, r3
  FFF1B22C  E7A202            mov.l   r2, 8[r10]
  FFF1B22F  E7A103            mov.l   r1, 0Ch[r10]
  FFF1B232  EF34              mov.l   r3, r4
  FFF1B234  EF27              mov.l   r2, r7
  FFF1B236  EF16              mov.l   r1, r6
  FFF1B238  05B80906          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF1B23C  6101              cmp     #0, r1
  FFF1B23E  2018              beq.b   loc_FFF1B256  ; XREF OUT: 0xFFF1B256:loc_FFF1B256
  FFF1B240  6603              mov.l   #0, r3
  FFF1B242  FB4200807640      mov.l   #40768000h, r4
  FFF1B248  EF72              mov.l   r7, r2
  FFF1B24A  EF61              mov.l   r6, r1
  FFF1B24C  05EF0506          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF1B250  E7A202            mov.l   r2, 8[r10]
  FFF1B253  E7A103            mov.l   r1, 0Ch[r10]
loc_FFF1B256:
  ; XREF IN: 0xFFF1B23E(Code_Near_Jump)
  FFF1B256  3F6A1F            rtsd    #7Ch, r6-r10
