; ============================================================================
; Function: sub_FFF7AFB4
; Address:  0xFFF7AFB4 - 0xFFF7B349 (size=917 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1B20A (sub_FFF1AF5E) [Code_Near_Call]
;   <- 0xFFF54442 (sub_FFF54111) [Code_Near_Call]
;   <- 0xFFF7C1B6 (sub_FFF7C0B4) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF7BAA9 (sub_FFF7BAA9) [Code_Near_Call]
;   -> 0xFFF7C861 (sub_FFF7C861) [Code_Near_Call]
;   -> 0xFFF7BBF0 (sub_FFF7BBF0) [Code_Near_Call]
;   -> 0xFFF7AE42 (sub_FFF7AE42) [Code_Near_Call]
;   -> 0xFFF7B834 (sub_FFF7B834) [Code_Near_Call]
;   -> 0xFFF7BD59 (sub_FFF7BD59) [Code_Near_Call]
;   -> 0xFFF7B83B (sub_FFF7B83B) [Code_Near_Call]
;   -> 0xFFF7B729 (sub_FFF7B729) [Code_Near_Call]
;   -> 0xFFF7AF85 (sub_FFF7AF85) [Code_Near_Call]
; ============================================================================

sub_FFF7AFB4:
  ; XREF IN: 0xFFF1B20A(Code_Near_Call), 0xFFF54442(Code_Near_Call), 0xFFF7C1B6(Code_Near_Call)
  FFF7AFB4  6E67              pushm   r6-r7
  FFF7AFB6  6080              sub     #8, sp
  FFF7AFB8  E302              mov.l   r2, 8+var_8[sp]
  FFF7AFBA  A009              mov.l   r1, 8+var_4[sp]
  FFF7AFBC  EC01              mov.l   8+var_8[sp], r1
  FFF7AFBE  FB420000F07F      mov.l   #7FF00000h, r4
  FFF7AFC4  FF4514            and     r1, r4, r5
  FFF7AFC7  4745              cmp     r4, r5
  FFF7AFC9  3A7803            beq.w   loc_FFF7B341  ; XREF OUT: 0xFFF7B341:loc_FFF7B341
  FFF7AFCC  EC02              mov.l   8+var_8[sp], r2
  FFF7AFCE  A809              mov.l   8+var_4[sp], r1
  FFF7AFD0  6603              mov.l   #0, r3
  FFF7AFD2  EF34              mov.l   r3, r4
  FFF7AFD4  05D50A00          bsr.a   sub_FFF7BAA9  ; XREF OUT: 0xFFF7BAA9:sub_FFF7BAA9
  FFF7AFD8  6101              cmp     #0, r1
  FFF7AFDA  10                beq.s   loc_FFF7AFE2  ; XREF OUT: 0xFFF7AFE2:loc_FFF7AFE2
  FFF7AFDB  EC02              mov.l   8+var_8[sp], r2
  FFF7AFDD  A809              mov.l   8+var_4[sp], r1
  FFF7AFDF  3F6704            rtsd    #10h, r6-r7
loc_FFF7AFE2:
  ; XREF IN: 0xFFF7AFDA(Code_Near_Jump)
  FFF7AFE2  EC02              mov.l   8+var_8[sp], r2
  FFF7AFE4  A809              mov.l   8+var_4[sp], r1
  FFF7AFE6  6603              mov.l   #0, r3
  FFF7AFE8  EF34              mov.l   r3, r4
  FFF7AFEA  05771800          bsr.a   sub_FFF7C861  ; XREF OUT: 0xFFF7C861:sub_FFF7C861
  FFF7AFEE  6101              cmp     #0, r1
  FFF7AFF0  3A9801            beq.w   loc_FFF7B188  ; XREF OUT: 0xFFF7B188:loc_FFF7B188
  FFF7AFF3  EC02              mov.l   8+var_8[sp], r2
  FFF7AFF5  A809              mov.l   8+var_4[sp], r1
  FFF7AFF7  FB329A999999      mov.l   #-66666666h, r3
  FFF7AFFD  FB429999D93F      mov.l   #3FD99999h, r4
  FFF7B003  05ED0B00          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF7B007  6101              cmp     #0, r1
  FFF7B009  200C              beq.b   loc_FFF7B015  ; XREF OUT: 0xFFF7B015:loc_FFF7B015
  FFF7B00B  EC02              mov.l   8+var_8[sp], r2
  FFF7B00D  A809              mov.l   8+var_4[sp], r1
  FFF7B00F  3933FE            bsr.w   sub_FFF7AE42  ; XREF OUT: 0xFFF7AE42:sub_FFF7AE42
  FFF7B012  3F6704            rtsd    #10h, r6-r7
loc_FFF7B015:
  ; XREF IN: 0xFFF7B009(Code_Near_Jump)
  FFF7B015  EC02              mov.l   8+var_8[sp], r2
  FFF7B017  A809              mov.l   8+var_4[sp], r1
  FFF7B019  FB320AD7A370      mov.l   #70A3D70Ah, r3
  FFF7B01F  FB423D0AE73F      mov.l   #3FE70A3Dh, r4
  FFF7B025  05CB0B00          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF7B029  6101              cmp     #0, r1
  FFF7B02B  2050              beq.b   loc_FFF7B07B  ; XREF OUT: 0xFFF7B07B:loc_FFF7B07B
  FFF7B02D  EC02              mov.l   8+var_8[sp], r2
  FFF7B02F  A809              mov.l   8+var_4[sp], r1
  FFF7B031  6603              mov.l   #0, r3
  FFF7B033  FB420000E03F      mov.l   #3FE00000h, r4
  FFF7B039  05FB0700          bsr.a   sub_FFF7B834  ; XREF OUT: 0xFFF7B834:sub_FFF7B834
  FFF7B03D  EF16              mov.l   r1, r6
  FFF7B03F  EF27              mov.l   r2, r7
  FFF7B041  EC02              mov.l   8+var_8[sp], r2
  FFF7B043  A809              mov.l   8+var_4[sp], r1
  FFF7B045  6603              mov.l   #0, r3
  FFF7B047  FB420000E03F      mov.l   #3FE00000h, r4
  FFF7B04D  050C0D00          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7B051  6603              mov.l   #0, r3
  FFF7B053  FB420000F03F      mov.l   #3FF00000h, r4
  FFF7B059  05E20700          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7B05D  EF13              mov.l   r1, r3
  FFF7B05F  EF24              mov.l   r2, r4
  FFF7B061  EF72              mov.l   r7, r2
  FFF7B063  EF61              mov.l   r6, r1
  FFF7B065  05C40600          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF7B069  39D9FD            bsr.w   sub_FFF7AE42  ; XREF OUT: 0xFFF7AE42:sub_FFF7AE42
  FFF7B06C  FB324FBB6105      mov.l   #561BB4Fh, r3
  FFF7B072  FB4267ACDD3F      mov.l   #3FDDAC67h, r4
  FFF7B078  380901            bra.w   loc_FFF7B181  ; XREF OUT: 0xFFF7B181:loc_FFF7B181
loc_FFF7B07B:
  ; XREF IN: 0xFFF7B02B(Code_Near_Jump)
  FFF7B07B  EC02              mov.l   8+var_8[sp], r2
  FFF7B07D  A809              mov.l   8+var_4[sp], r1
  FFF7B07F  FB3266666666      mov.l   #66666666h, r3
  FFF7B085  FB426666F63F      mov.l   #3FF66666h, r4
  FFF7B08B  05650B00          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF7B08F  6101              cmp     #0, r1
  FFF7B091  2044              beq.b   loc_FFF7B0D5  ; XREF OUT: 0xFFF7B0D5:loc_FFF7B0D5
  FFF7B093  EC02              mov.l   8+var_8[sp], r2
  FFF7B095  A809              mov.l   8+var_4[sp], r1
  FFF7B097  6603              mov.l   #0, r3
  FFF7B099  FB420000F03F      mov.l   #3FF00000h, r4
  FFF7B09F  05950700          bsr.a   sub_FFF7B834  ; XREF OUT: 0xFFF7B834:sub_FFF7B834
  FFF7B0A3  EF16              mov.l   r1, r6
  FFF7B0A5  EF27              mov.l   r2, r7
  FFF7B0A7  EC02              mov.l   8+var_8[sp], r2
  FFF7B0A9  A809              mov.l   8+var_4[sp], r1
  FFF7B0AB  6603              mov.l   #0, r3
  FFF7B0AD  FB420000F03F      mov.l   #3FF00000h, r4
  FFF7B0B3  05880700          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7B0B7  EF13              mov.l   r1, r3
  FFF7B0B9  EF24              mov.l   r2, r4
  FFF7B0BB  EF72              mov.l   r7, r2
  FFF7B0BD  EF61              mov.l   r6, r1
  FFF7B0BF  056A0600          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF7B0C3  397FFD            bsr.w   sub_FFF7AE42  ; XREF OUT: 0xFFF7AE42:sub_FFF7AE42
  FFF7B0C6  FB32182D4454      mov.l   #54442D18h, r3
  FFF7B0CC  FB42FB21E93F      mov.l   #3FE921FBh, r4
  FFF7B0D2  38AF00            bra.w   loc_FFF7B181  ; XREF OUT: 0xFFF7B181:loc_FFF7B181
loc_FFF7B0D5:
  ; XREF IN: 0xFFF7B091(Code_Near_Jump)
  FFF7B0D5  EC02              mov.l   8+var_8[sp], r2
  FFF7B0D7  A809              mov.l   8+var_4[sp], r1
  FFF7B0D9  6603              mov.l   #0, r3
  FFF7B0DB  FB4200000840      mov.l   #40080000h, r4
  FFF7B0E1  050F0B00          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF7B0E5  6101              cmp     #0, r1
  FFF7B0E7  204F              beq.b   loc_FFF7B136  ; XREF OUT: 0xFFF7B136:loc_FFF7B136
  FFF7B0E9  EC02              mov.l   8+var_8[sp], r2
  FFF7B0EB  A809              mov.l   8+var_4[sp], r1
  FFF7B0ED  6603              mov.l   #0, r3
  FFF7B0EF  FB4200000040      mov.l   #40000000h, r4
  FFF7B0F5  053F0700          bsr.a   sub_FFF7B834  ; XREF OUT: 0xFFF7B834:sub_FFF7B834
  FFF7B0F9  EF17              mov.l   r1, r7
  FFF7B0FB  EF26              mov.l   r2, r6
  FFF7B0FD  EC02              mov.l   8+var_8[sp], r2
  FFF7B0FF  A809              mov.l   8+var_4[sp], r1
  FFF7B101  6603              mov.l   #0, r3
  FFF7B103  FB4200000040      mov.l   #40000000h, r4
  FFF7B109  05500C00          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7B10D  6603              mov.l   #0, r3
  FFF7B10F  FB420000F03F      mov.l   #3FF00000h, r4
  FFF7B115  05260700          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7B119  EF13              mov.l   r1, r3
  FFF7B11B  EF24              mov.l   r2, r4
  FFF7B11D  EF62              mov.l   r6, r2
  FFF7B11F  EF71              mov.l   r7, r1
  FFF7B121  05080600          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF7B125  391DFD            bsr.w   sub_FFF7AE42  ; XREF OUT: 0xFFF7AE42:sub_FFF7AE42
  FFF7B128  FB3244BEEB92      mov.l   #-6D1441BCh, r3
  FFF7B12E  FB42E1B6F13F      mov.l   #3FF1B6E1h, r4
  FFF7B134  2E4D              bra.b   loc_FFF7B181  ; XREF OUT: 0xFFF7B181:loc_FFF7B181
loc_FFF7B136:
  ; XREF IN: 0xFFF7B0E7(Code_Near_Jump)
  FFF7B136  EC02              mov.l   8+var_8[sp], r2
  FFF7B138  A809              mov.l   8+var_4[sp], r1
  FFF7B13A  6603              mov.l   #0, r3
  FFF7B13C  FB4200001440      mov.l   #40140000h, r4
  FFF7B142  05F20600          bsr.a   sub_FFF7B834  ; XREF OUT: 0xFFF7B834:sub_FFF7B834
  FFF7B146  EF16              mov.l   r1, r6
  FFF7B148  EF27              mov.l   r2, r7
  FFF7B14A  EC02              mov.l   8+var_8[sp], r2
  FFF7B14C  A809              mov.l   8+var_4[sp], r1
  FFF7B14E  6603              mov.l   #0, r3
  FFF7B150  FB4200001440      mov.l   #40140000h, r4
  FFF7B156  05030C00          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7B15A  6603              mov.l   #0, r3
  FFF7B15C  FB420000F03F      mov.l   #3FF00000h, r4
  FFF7B162  05D90600          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7B166  EF13              mov.l   r1, r3
  FFF7B168  EF24              mov.l   r2, r4
  FFF7B16A  EF72              mov.l   r7, r2
  FFF7B16C  EF61              mov.l   r6, r1
  FFF7B16E  05BB0500          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF7B172  39D0FC            bsr.w   sub_FFF7AE42  ; XREF OUT: 0xFFF7AE42:sub_FFF7AE42
  FFF7B175  FB3257482515      mov.l   #15254857h, r3
  FFF7B17B  FB4273F9F53F      mov.l   #3FF5F973h, r4
loc_FFF7B181:
  ; XREF IN: 0xFFF7B078(Code_Near_Jump), 0xFFF7B0D2(Code_Near_Jump), 0xFFF7B134(Code_Near_Jump)
  FFF7B181  05BA0600          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7B185  3F6704            rtsd    #10h, r6-r7
loc_FFF7B188:
  ; XREF IN: 0xFFF7AFF0(Code_Near_Jump)
  FFF7B188  E5000101          mov.l   8+var_4[sp], 8+var_4[sp]
  FFF7B18C  EC02              mov.l   8+var_8[sp], r2
  FFF7B18E  A809              mov.l   8+var_4[sp], r1
  FFF7B190  FD70D200000080    xor     #80000000h, r2
  FFF7B197  E302              mov.l   r2, 8+var_8[sp]
  FFF7B199  FB329A999999      mov.l   #-66666666h, r3
  FFF7B19F  FB429999D93F      mov.l   #3FD99999h, r4
  FFF7B1A5  054B0A00          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF7B1A9  6101              cmp     #0, r1
  FFF7B1AB  2013              beq.b   loc_FFF7B1BE  ; XREF OUT: 0xFFF7B1BE:loc_FFF7B1BE
  FFF7B1AD  EC02              mov.l   8+var_8[sp], r2
  FFF7B1AF  A809              mov.l   8+var_4[sp], r1
  FFF7B1B1  3991FC            bsr.w   sub_FFF7AE42  ; XREF OUT: 0xFFF7AE42:sub_FFF7AE42
  FFF7B1B4  FD70D200000080    xor     #80000000h, r2
  FFF7B1BB  3F6704            rtsd    #10h, r6-r7
loc_FFF7B1BE:
  ; XREF IN: 0xFFF7B1AB(Code_Near_Jump)
  FFF7B1BE  EC02              mov.l   8+var_8[sp], r2
  FFF7B1C0  A809              mov.l   8+var_4[sp], r1
  FFF7B1C2  FB320AD7A370      mov.l   #70A3D70Ah, r3
  FFF7B1C8  FB423D0AE73F      mov.l   #3FE70A3Dh, r4
  FFF7B1CE  05220A00          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF7B1D2  6101              cmp     #0, r1
  FFF7B1D4  2054              beq.b   loc_FFF7B228  ; XREF OUT: 0xFFF7B228:loc_FFF7B228
  FFF7B1D6  EC02              mov.l   8+var_8[sp], r2
  FFF7B1D8  A809              mov.l   8+var_4[sp], r1
  FFF7B1DA  6603              mov.l   #0, r3
  FFF7B1DC  FB420000E03F      mov.l   #3FE00000h, r4
  FFF7B1E2  05520600          bsr.a   sub_FFF7B834  ; XREF OUT: 0xFFF7B834:sub_FFF7B834
  FFF7B1E6  EF17              mov.l   r1, r7
  FFF7B1E8  EF26              mov.l   r2, r6
  FFF7B1EA  EC02              mov.l   8+var_8[sp], r2
  FFF7B1EC  A809              mov.l   8+var_4[sp], r1
  FFF7B1EE  6603              mov.l   #0, r3
  FFF7B1F0  FB420000E03F      mov.l   #3FE00000h, r4
  FFF7B1F6  05630B00          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7B1FA  6603              mov.l   #0, r3
  FFF7B1FC  FB420000F03F      mov.l   #3FF00000h, r4
  FFF7B202  05390600          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7B206  EF13              mov.l   r1, r3
  FFF7B208  EF24              mov.l   r2, r4
  FFF7B20A  EF62              mov.l   r6, r2
  FFF7B20C  EF71              mov.l   r7, r1
  FFF7B20E  051B0500          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF7B212  3930FC            bsr.w   sub_FFF7AE42  ; XREF OUT: 0xFFF7AE42:sub_FFF7AE42
  FFF7B215  EF13              mov.l   r1, r3
  FFF7B217  EF24              mov.l   r2, r4
  FFF7B219  FB124FBB6105      mov.l   #561BB4Fh, r1
  FFF7B21F  FB2267ACDDBF      mov.l   #-40225399h, r2
  FFF7B225  381501            bra.w   loc_FFF7B33A  ; XREF OUT: 0xFFF7B33A:loc_FFF7B33A
loc_FFF7B228:
  ; XREF IN: 0xFFF7B1D4(Code_Near_Jump)
  FFF7B228  EC02              mov.l   8+var_8[sp], r2
  FFF7B22A  A809              mov.l   8+var_4[sp], r1
  FFF7B22C  FB3266666666      mov.l   #66666666h, r3
  FFF7B232  FB426666F63F      mov.l   #3FF66666h, r4
  FFF7B238  05B80900          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF7B23C  6101              cmp     #0, r1
  FFF7B23E  2048              beq.b   loc_FFF7B286  ; XREF OUT: 0xFFF7B286:loc_FFF7B286
  FFF7B240  EC02              mov.l   8+var_8[sp], r2
  FFF7B242  A809              mov.l   8+var_4[sp], r1
  FFF7B244  6603              mov.l   #0, r3
  FFF7B246  FB420000F03F      mov.l   #3FF00000h, r4
  FFF7B24C  05E80500          bsr.a   sub_FFF7B834  ; XREF OUT: 0xFFF7B834:sub_FFF7B834
  FFF7B250  EF17              mov.l   r1, r7
  FFF7B252  EF26              mov.l   r2, r6
  FFF7B254  EC02              mov.l   8+var_8[sp], r2
  FFF7B256  A809              mov.l   8+var_4[sp], r1
  FFF7B258  6603              mov.l   #0, r3
  FFF7B25A  FB420000F03F      mov.l   #3FF00000h, r4
  FFF7B260  05DB0500          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7B264  EF13              mov.l   r1, r3
  FFF7B266  EF24              mov.l   r2, r4
  FFF7B268  EF62              mov.l   r6, r2
  FFF7B26A  EF71              mov.l   r7, r1
  FFF7B26C  05BD0400          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF7B270  39D2FB            bsr.w   sub_FFF7AE42  ; XREF OUT: 0xFFF7AE42:sub_FFF7AE42
  FFF7B273  EF13              mov.l   r1, r3
  FFF7B275  EF24              mov.l   r2, r4
  FFF7B277  FB12182D4454      mov.l   #54442D18h, r1
  FFF7B27D  FB22FB21E9BF      mov.l   #-4016DE05h, r2
  FFF7B283  38B700            bra.w   loc_FFF7B33A  ; XREF OUT: 0xFFF7B33A:loc_FFF7B33A
loc_FFF7B286:
  ; XREF IN: 0xFFF7B23E(Code_Near_Jump)
  FFF7B286  EC02              mov.l   8+var_8[sp], r2
  FFF7B288  A809              mov.l   8+var_4[sp], r1
  FFF7B28A  6603              mov.l   #0, r3
  FFF7B28C  FB4200000840      mov.l   #40080000h, r4
  FFF7B292  055E0900          bsr.a   sub_FFF7BBF0  ; XREF OUT: 0xFFF7BBF0:sub_FFF7BBF0
  FFF7B296  6101              cmp     #0, r1
  FFF7B298  2053              beq.b   loc_FFF7B2EB  ; XREF OUT: 0xFFF7B2EB:loc_FFF7B2EB
  FFF7B29A  EC02              mov.l   8+var_8[sp], r2
  FFF7B29C  A809              mov.l   8+var_4[sp], r1
  FFF7B29E  6603              mov.l   #0, r3
  FFF7B2A0  FB4200000040      mov.l   #40000000h, r4
  FFF7B2A6  058E0500          bsr.a   sub_FFF7B834  ; XREF OUT: 0xFFF7B834:sub_FFF7B834
  FFF7B2AA  EF16              mov.l   r1, r6
  FFF7B2AC  EF27              mov.l   r2, r7
  FFF7B2AE  EC02              mov.l   8+var_8[sp], r2
  FFF7B2B0  A809              mov.l   8+var_4[sp], r1
  FFF7B2B2  6603              mov.l   #0, r3
  FFF7B2B4  FB4200000040      mov.l   #40000000h, r4
  FFF7B2BA  059F0A00          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7B2BE  6603              mov.l   #0, r3
  FFF7B2C0  FB420000F03F      mov.l   #3FF00000h, r4
  FFF7B2C6  05750500          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7B2CA  EF13              mov.l   r1, r3
  FFF7B2CC  EF24              mov.l   r2, r4
  FFF7B2CE  EF72              mov.l   r7, r2
  FFF7B2D0  EF61              mov.l   r6, r1
  FFF7B2D2  05570400          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF7B2D6  396CFB            bsr.w   sub_FFF7AE42  ; XREF OUT: 0xFFF7AE42:sub_FFF7AE42
  FFF7B2D9  EF13              mov.l   r1, r3
  FFF7B2DB  EF24              mov.l   r2, r4
  FFF7B2DD  FB1244BEEB92      mov.l   #-6D1441BCh, r1
  FFF7B2E3  FB22E1B6F1BF      mov.l   #-400E491Fh, r2
  FFF7B2E9  2E51              bra.b   loc_FFF7B33A  ; XREF OUT: 0xFFF7B33A:loc_FFF7B33A
loc_FFF7B2EB:
  ; XREF IN: 0xFFF7B298(Code_Near_Jump)
  FFF7B2EB  EC02              mov.l   8+var_8[sp], r2
  FFF7B2ED  A809              mov.l   8+var_4[sp], r1
  FFF7B2EF  6603              mov.l   #0, r3
  FFF7B2F1  FB4200001440      mov.l   #40140000h, r4
  FFF7B2F7  053D0500          bsr.a   sub_FFF7B834  ; XREF OUT: 0xFFF7B834:sub_FFF7B834
  FFF7B2FB  EF16              mov.l   r1, r6
  FFF7B2FD  EF27              mov.l   r2, r7
  FFF7B2FF  EC02              mov.l   8+var_8[sp], r2
  FFF7B301  A809              mov.l   8+var_4[sp], r1
  FFF7B303  6603              mov.l   #0, r3
  FFF7B305  FB4200001440      mov.l   #40140000h, r4
  FFF7B30B  054E0A00          bsr.a   sub_FFF7BD59  ; XREF OUT: 0xFFF7BD59:sub_FFF7BD59
  FFF7B30F  6603              mov.l   #0, r3
  FFF7B311  FB420000F03F      mov.l   #3FF00000h, r4
  FFF7B317  05240500          bsr.a   sub_FFF7B83B  ; XREF OUT: 0xFFF7B83B:sub_FFF7B83B
  FFF7B31B  EF13              mov.l   r1, r3
  FFF7B31D  EF24              mov.l   r2, r4
  FFF7B31F  EF72              mov.l   r7, r2
  FFF7B321  EF61              mov.l   r6, r1
  FFF7B323  05060400          bsr.a   sub_FFF7B729  ; XREF OUT: 0xFFF7B729:sub_FFF7B729
  FFF7B327  391BFB            bsr.w   sub_FFF7AE42  ; XREF OUT: 0xFFF7AE42:sub_FFF7AE42
  FFF7B32A  EF13              mov.l   r1, r3
  FFF7B32C  EF24              mov.l   r2, r4
  FFF7B32E  FB1257482515      mov.l   #15254857h, r1
  FFF7B334  FB2273F9F5BF      mov.l   #-400A068Dh, r2
loc_FFF7B33A:
  ; XREF IN: 0xFFF7B225(Code_Near_Jump), 0xFFF7B283(Code_Near_Jump), 0xFFF7B2E9(Code_Near_Jump)
  FFF7B33A  05FA0400          bsr.a   sub_FFF7B834  ; XREF OUT: 0xFFF7B834:sub_FFF7B834
  FFF7B33E  3F6704            rtsd    #10h, r6-r7
loc_FFF7B341:
  ; XREF IN: 0xFFF7AFC9(Code_Near_Jump)
  FFF7B341  A80A              mov.l   8+var_4[sp], r2
  FFF7B343  3942FC            bsr.w   sub_FFF7AF85  ; XREF OUT: 0xFFF7AF85:sub_FFF7AF85
  FFF7B346  3F6704            rtsd    #10h, r6-r7
