; ============================================================================
; Function: sub_FFF1B771
; Address:  0xFFF1B771 - 0xFFF1B9B1 (size=576 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C0B0 (sub_FFF1C0A5) [Code_Near_Call]
; Callees (78):
;   -> 0xFFF1D385 (sub_FFF1D385) [Code_Near_Call]
;   -> 0xFFF1D47D (sub_FFF1D47D) [Code_Near_Call]
;   -> 0xFFFFE037 (sub_FFFFE037) [Code_Near_Call]
;   -> 0xFFF188B6 (sub_FFF188B6) [Code_Near_Call]
;   -> 0xFFF024A2 (sub_FFF024A2) [Code_Near_Call]
;   -> 0xFFF40421 (sub_FFF40421) [Code_Near_Call]
;   -> 0xFFF3DC73 (sub_FFF3DC73) [Code_Near_Call]
;   -> 0xFFF3DBFB (sub_FFF3DBFB) [Code_Near_Call]
;   -> 0xFFF34B41 (sub_FFF34B41) [Code_Near_Call]
;   -> 0xFFF1392D (sub_FFF1392D) [Code_Near_Call]
;   -> 0xFFF52592 (sub_FFF52592) [Code_Near_Call]
;   -> 0xFFF3FDAC (sub_FFF3FDAC) [Code_Near_Call]
;   -> 0xFFF42F80 (sub_FFF42F80) [Code_Near_Call]
;   -> 0xFFF392A5 (sub_FFF392A5) [Code_Near_Call]
;   -> 0xFFF44BE2 (sub_FFF44BE2) [Code_Near_Call]
;   -> 0xFFF4553F (sub_FFF4553F) [Code_Near_Call]
;   -> 0xFFF362FF (sub_FFF362FF) [Code_Near_Call]
;   -> 0xFFF36356 (sub_FFF36356) [Code_Near_Call]
;   -> 0xFFF3DCE6 (sub_FFF3DCE6) [Code_Near_Call]
;   -> 0xFFF35FF2 (sub_FFF35FF2) [Code_Near_Call]
;   -> 0xFFF1B5F8 (sub_FFF1B5F8) [Code_Near_Call]
;   -> 0xFFF1244D (sub_FFF1244D) [Code_Near_Call]
;   -> 0xFFF1374C (sub_FFF1374C) [Code_Near_Call]
;   -> 0xFFF137C6 (sub_FFF137C6) [Code_Near_Call]
;   -> 0xFFF13AA0 (sub_FFF13AA0) [Code_Near_Call]
;   -> 0xFFF4555A (sub_FFF4555A) [Code_Near_Call]
;   -> 0xFFF44D6E (sub_FFF44D6E) [Code_Near_Call]
;   -> 0xFFF458BE (sub_FFF458BE) [Code_Near_Call]
;   -> 0xFFF292D1 (sub_FFF292D1) [Code_Near_Call]
;   -> 0xFFF1D541 (sub_FFF1D541) [Code_Near_Call]
;   -> 0xFFF1D4EB (sub_FFF1D4EB) [Code_Near_Call]
;   -> 0xFFF29342 (sub_FFF29342) [Code_Near_Call]
;   -> 0xFFF04AF0 (sub_FFF04AF0) [Code_Near_Call]
;   -> 0xFFF04A69 (sub_FFF04A69) [Code_Near_Call]
;   -> 0xFFF1D4A7 (sub_FFF1D4A7) [Code_Near_Call]
;   -> 0xFFF04A25 (sub_FFF04A25) [Code_Near_Call]
;   -> 0xFFF1CB43 (sub_FFF1CB43) [Code_Near_Call]
;   -> 0xFFF4577C (sub_FFF4577C) [Code_Near_Call]
;   -> 0xFFF45D6D (sub_FFF45D6D) [Code_Near_Call]
;   -> 0xFFF4E675 (sub_FFF4E675) [Code_Near_Call]
;   -> 0xFFF05BBC (sub_FFF05BBC) [Code_Near_Call]
;   -> 0xFFF05CFB (sub_FFF05CFB) [Code_Near_Call]
;   -> 0xFFF3D96E (sub_FFF3D96E) [Code_Near_Call]
;   -> 0xFFF24496 (sub_FFF24496) [Code_Near_Call]
;   -> 0xFFF57060 (sub_FFF57060) [Code_Near_Call]
;   -> 0xFFF5A5EE (sub_FFF5A5EE) [Code_Near_Call]
;   -> 0xFFF0546D (sub_FFF0546D) [Code_Near_Call]
;   -> 0xFFF143A6 (sub_FFF143A6) [Code_Near_Call]
;   -> 0xFFF180A2 (sub_FFF180A2) [Code_Near_Call]
;   -> 0xFFF2927C (sub_FFF2927C) [Code_Near_Call]
;   ... (28 more callees)
; ============================================================================

sub_FFF1B771:
  ; XREF IN: 0xFFF1C0B0(Code_Near_Call)
  FFF1B771  7EA6              push.l  r6
  FFF1B773  FB42F9AA0000      mov.l   #byte_AAF9, r4  ; XREF OUT: 0x0000AAF9:byte_AAF9
  FFF1B779  F84401            mov.b   #1, [r4]
  FFF1B77C  39091C            bsr.w   sub_FFF1D385  ; XREF OUT: 0xFFF1D385:sub_FFF1D385
  FFF1B77F  FB5210D60000      mov.l   #byte_D610, r5  ; XREF OUT: 0x0000D610:byte_D610
  FFF1B785  F057              bset    #7, [r5].b
  FFF1B787  39F61C            bsr.w   sub_FFF1D47D  ; XREF OUT: 0xFFF1D47D:sub_FFF1D47D
  FFF1B78A  05AD280E          bsr.a   sub_FFFFE037  ; XREF OUT: 0xFFFFE037:sub_FFFFE037
  FFF1B78E  0528D1FF          bsr.a   sub_FFF188B6  ; XREF OUT: 0xFFF188B6:sub_FFF188B6
  FFF1B792  7541C8            mov.l   #-38h, r1
  FFF1B795  050D6DFE          bsr.a   sub_FFF024A2  ; XREF OUT: 0xFFF024A2:sub_FFF024A2
  FFF1B799  754164            mov.l   #64h, r1 ; 'd'
  FFF1B79C  05066DFE          bsr.a   sub_FFF024A2  ; XREF OUT: 0xFFF024A2:sub_FFF024A2
  FFF1B7A0  05814C02          bsr.a   sub_FFF40421  ; XREF OUT: 0xFFF40421:sub_FFF40421
  FFF1B7A4  05CF2402          bsr.a   sub_FFF3DC73  ; XREF OUT: 0xFFF3DC73:sub_FFF3DC73
  FFF1B7A8  05532402          bsr.a   sub_FFF3DBFB  ; XREF OUT: 0xFFF3DBFB:sub_FFF3DBFB
  FFF1B7AC  05959301          bsr.a   sub_FFF34B41  ; XREF OUT: 0xFFF34B41:sub_FFF34B41
  FFF1B7B0  057D81FF          bsr.a   sub_FFF1392D  ; XREF OUT: 0xFFF1392D:sub_FFF1392D
  FFF1B7B4  05DE6D03          bsr.a   sub_FFF52592  ; XREF OUT: 0xFFF52592:sub_FFF52592
  FFF1B7B8  05F44502          bsr.a   sub_FFF3FDAC  ; XREF OUT: 0xFFF3FDAC:sub_FFF3FDAC
  FFF1B7BC  05C47702          bsr.a   sub_FFF42F80  ; XREF OUT: 0xFFF42F80:sub_FFF42F80
  FFF1B7C0  05E5DA01          bsr.a   sub_FFF392A5  ; XREF OUT: 0xFFF392A5:sub_FFF392A5
  FFF1B7C4  051E9402          bsr.a   sub_FFF44BE2  ; XREF OUT: 0xFFF44BE2:sub_FFF44BE2
  FFF1B7C8  05779D02          bsr.a   sub_FFF4553F  ; XREF OUT: 0xFFF4553F:sub_FFF4553F
  FFF1B7CC  FB5E07C008        mov.l   #byte_8C007, r5  ; XREF OUT: 0x0008C007:byte_8C007
  FFF1B7D1  F15C20            bclr    #4, 20h[r5].b
  FFF1B7D4  FB622BDA0000      mov.l   #byte_DA2B, r6  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF1B7DA  F86400            mov.b   #0, [r6]
loc_FFF1B7DD:
  ; XREF IN: 0xFFF1B7E2(Code_Near_Jump)
  FFF1B7DD  5865              movu.b  [r6], r5
  FFF1B7DF  75554B            cmp     #4Bh, r5 ; 'K'
  FFF1B7E2  23FB              bltu.b  loc_FFF1B7DD  ; XREF OUT: 0xFFF1B7DD:loc_FFF1B7DD
  FFF1B7E4  051BAB01          bsr.a   sub_FFF362FF  ; XREF OUT: 0xFFF362FF:sub_FFF362FF
  FFF1B7E8  056EAB01          bsr.a   sub_FFF36356  ; XREF OUT: 0xFFF36356:sub_FFF36356
  FFF1B7EC  FB42F6AA0000      mov.l   #byte_AAF6, r4  ; XREF OUT: 0x0000AAF6:byte_AAF6
  FFF1B7F2  F84400            mov.b   #0, [r4]
  FFF1B7F5  05F12402          bsr.a   sub_FFF3DCE6  ; XREF OUT: 0xFFF3DCE6:sub_FFF3DCE6
  FFF1B7F9  754164            mov.l   #64h, r1 ; 'd'
  FFF1B7FC  05A66CFE          bsr.a   sub_FFF024A2  ; XREF OUT: 0xFFF024A2:sub_FFF024A2
  FFF1B800  FB5E09C008        mov.l   #byte_8C009, r5  ; XREF OUT: 0x0008C009:byte_8C009
  FFF1B805  F15920            bclr    #1, 20h[r5].b
  FFF1B808  6611              mov.l   #1, r1
  FFF1B80A  F15220            bset    #2, 20h[r5].b
  FFF1B80D  05956CFE          bsr.a   sub_FFF024A2  ; XREF OUT: 0xFFF024A2:sub_FFF024A2
  FFF1B811  05E1A701          bsr.a   sub_FFF35FF2  ; XREF OUT: 0xFFF35FF2:sub_FFF35FF2
  FFF1B815  39E3FD            bsr.w   sub_FFF1B5F8  ; XREF OUT: 0xFFF1B5F8:sub_FFF1B5F8
  FFF1B818  05356CFF          bsr.a   sub_FFF1244D  ; XREF OUT: 0xFFF1244D:sub_FFF1244D
  FFF1B81C  05307FFF          bsr.a   sub_FFF1374C  ; XREF OUT: 0xFFF1374C:sub_FFF1374C
  FFF1B820  05A67FFF          bsr.a   sub_FFF137C6  ; XREF OUT: 0xFFF137C6:sub_FFF137C6
  FFF1B824  057C82FF          bsr.a   sub_FFF13AA0  ; XREF OUT: 0xFFF13AA0:sub_FFF13AA0
  FFF1B828  05329D02          bsr.a   sub_FFF4555A  ; XREF OUT: 0xFFF4555A:sub_FFF4555A
  FFF1B82C  6611              mov.l   #1, r1
  FFF1B82E  05409502          bsr.a   sub_FFF44D6E  ; XREF OUT: 0xFFF44D6E:sub_FFF44D6E
  FFF1B832  058CA002          bsr.a   sub_FFF458BE  ; XREF OUT: 0xFFF458BE:sub_FFF458BE
  FFF1B836  059BDA00          bsr.a   sub_FFF292D1  ; XREF OUT: 0xFFF292D1:sub_FFF292D1
  FFF1B83A  39071D            bsr.w   sub_FFF1D541  ; XREF OUT: 0xFFF1D541:sub_FFF1D541
  FFF1B83D  6101              cmp     #0, r1
  FFF1B83F  2016              beq.b   loc_FFF1B855  ; XREF OUT: 0xFFF1B855:loc_FFF1B855
  FFF1B841  39AA1C            bsr.w   sub_FFF1D4EB  ; XREF OUT: 0xFFF1D4EB:sub_FFF1D4EB
  FFF1B844  05FEDA00          bsr.a   sub_FFF29342  ; XREF OUT: 0xFFF29342:sub_FFF29342
  FFF1B848  05A892FE          bsr.a   sub_FFF04AF0  ; XREF OUT: 0xFFF04AF0:sub_FFF04AF0
  FFF1B84C  6611              mov.l   #1, r1
  FFF1B84E  051B92FE          bsr.a   sub_FFF04A69  ; XREF OUT: 0xFFF04A69:sub_FFF04A69
  FFF1B852  39551C            bsr.w   sub_FFF1D4A7  ; XREF OUT: 0xFFF1D4A7:sub_FFF1D4A7
loc_FFF1B855:
  ; XREF IN: 0xFFF1B83F(Code_Near_Jump)
  FFF1B855  6611              mov.l   #1, r1
  FFF1B857  05CE91FE          bsr.a   sub_FFF04A25  ; XREF OUT: 0xFFF04A25:sub_FFF04A25
  FFF1B85B  39E812            bsr.w   sub_FFF1CB43  ; XREF OUT: 0xFFF1CB43:sub_FFF1CB43
  FFF1B85E  F86400            mov.b   #0, [r6]
  FFF1B861  2E11              bra.b   loc_FFF1B872  ; XREF OUT: 0xFFF1B872:loc_FFF1B872
loc_FFF1B863:
  ; XREF IN: 0xFFF1B878(Code_Near_Jump)
  FFF1B863  5865              movu.b  [r6], r5
  FFF1B865  7555FA            cmp     #-6, r5
  FFF1B868  2212              bgeu.b  loc_FFF1B87A  ; XREF OUT: 0xFFF1B87A:loc_FFF1B87A
  FFF1B86A  0554A002          bsr.a   sub_FFF458BE  ; XREF OUT: 0xFFF458BE:sub_FFF458BE
  FFF1B86E  050E9F02          bsr.a   sub_FFF4577C  ; XREF OUT: 0xFFF4577C:sub_FFF4577C
loc_FFF1B872:
  ; XREF IN: 0xFFF1B861(Code_Near_Jump)
  FFF1B872  05FBA402          bsr.a   sub_FFF45D6D  ; XREF OUT: 0xFFF45D6D:sub_FFF45D6D
  FFF1B876  6101              cmp     #0, r1
  FFF1B878  20EB              beq.b   loc_FFF1B863  ; XREF OUT: 0xFFF1B863:loc_FFF1B863
loc_FFF1B87A:
  ; XREF IN: 0xFFF1B868(Code_Near_Jump)
  FFF1B87A  05FB2D03          bsr.a   sub_FFF4E675  ; XREF OUT: 0xFFF4E675:sub_FFF4E675
  FFF1B87E  053EA3FE          bsr.a   sub_FFF05BBC  ; XREF OUT: 0xFFF05BBC:sub_FFF05BBC
  FFF1B882  0579A4FE          bsr.a   sub_FFF05CFB  ; XREF OUT: 0xFFF05CFB:sub_FFF05CFB
  FFF1B886  05E82002          bsr.a   sub_FFF3D96E  ; XREF OUT: 0xFFF3D96E:sub_FFF3D96E
  FFF1B88A  050C8C00          bsr.a   sub_FFF24496  ; XREF OUT: 0xFFF24496:sub_FFF24496
  FFF1B88E  FB125CD00000      mov.l   #byte_D05C, r1  ; XREF OUT: 0x0000D05C:byte_D05C
  FFF1B894  05CCB703          bsr.a   sub_FFF57060  ; XREF OUT: 0xFFF57060:sub_FFF57060
  FFF1B898  0556ED03          bsr.a   sub_FFF5A5EE  ; XREF OUT: 0xFFF5A5EE:sub_FFF5A5EE
  FFF1B89C  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF1B8A2  F059              bclr    #1, [r5].b
  FFF1B8A4  05C99BFE          bsr.a   sub_FFF0546D  ; XREF OUT: 0xFFF0546D:sub_FFF0546D
  FFF1B8A8  05FE8AFF          bsr.a   sub_FFF143A6  ; XREF OUT: 0xFFF143A6:sub_FFF143A6
  FFF1B8AC  05F6C7FF          bsr.a   sub_FFF180A2  ; XREF OUT: 0xFFF180A2:sub_FFF180A2
  FFF1B8B0  6605              mov.l   #0, r5
  FFF1B8B2  FB42F2AA0000      mov.l   #byte_AAF2, r4  ; XREF OUT: 0x0000AAF2:byte_AAF2
  FFF1B8B8  FB32F3AA0000      mov.l   #byte_AAF3, r3  ; XREF OUT: 0x0000AAF3:byte_AAF3
  FFF1B8BE  C345              mov.b   r5, [r4]
  FFF1B8C0  C335              mov.b   r5, [r3]
  FFF1B8C2  05BAD900          bsr.a   sub_FFF2927C  ; XREF OUT: 0xFFF2927C:sub_FFF2927C
  FFF1B8C6  6101              cmp     #0, r1
  FFF1B8C8  2154              bne.b   loc_FFF1B91C  ; XREF OUT: 0xFFF1B91C:loc_FFF1B91C
  FFF1B8CA  39150A            bsr.w   sub_FFF1C2DF  ; XREF OUT: 0xFFF1C2DF:sub_FFF1C2DF
  FFF1B8CD  FB42F2AA0000      mov.l   #byte_AAF2, r4  ; XREF OUT: 0x0000AAF2:byte_AAF2
  FFF1B8D3  C341              mov.b   r1, [r4]
  FFF1B8D5  6101              cmp     #0, r1
  FFF1B8D7  2145              bne.b   loc_FFF1B91C  ; XREF OUT: 0xFFF1B91C:loc_FFF1B91C
  FFF1B8D9  399C1C            bsr.w   sub_FFF1D575  ; XREF OUT: 0xFFF1D575:sub_FFF1D575
  FFF1B8DC  6101              cmp     #0, r1
  FFF1B8DE  213E              bne.b   loc_FFF1B91C  ; XREF OUT: 0xFFF1B91C:loc_FFF1B91C
  FFF1B8E0  05071EFF          bsr.a   sub_FFF0D6E7  ; XREF OUT: 0xFFF0D6E7:sub_FFF0D6E7
  FFF1B8E4  6101              cmp     #0, r1
  FFF1B8E6  2136              bne.b   loc_FFF1B91C  ; XREF OUT: 0xFFF1B91C:loc_FFF1B91C
  FFF1B8E8  7541FF            mov.l   #-1, r1
  FFF1B8EB  396D1D            bsr.w   sub_FFF1D658  ; XREF OUT: 0xFFF1D658:sub_FFF1D658
  FFF1B8EE  6101              cmp     #0, r1
  FFF1B8F0  212C              bne.b   loc_FFF1B91C  ; XREF OUT: 0xFFF1B91C:loc_FFF1B91C
  FFF1B8F2  39100A            bsr.w   sub_FFF1C302  ; XREF OUT: 0xFFF1C302:sub_FFF1C302
  FFF1B8F5  FB32F3AA0000      mov.l   #byte_AAF3, r3  ; XREF OUT: 0x0000AAF3:byte_AAF3
  FFF1B8FB  C331              mov.b   r1, [r3]
  FFF1B8FD  6101              cmp     #0, r1
  FFF1B8FF  2115              bne.b   loc_FFF1B914  ; XREF OUT: 0xFFF1B914:loc_FFF1B914
  FFF1B901  39EC1C            bsr.w   sub_FFF1D5ED  ; XREF OUT: 0xFFF1D5ED:sub_FFF1D5ED
  FFF1B904  6101              cmp     #0, r1
  FFF1B906  200E              beq.b   loc_FFF1B914  ; XREF OUT: 0xFFF1B914:loc_FFF1B914
  FFF1B908  39181D            bsr.w   sub_FFF1D620  ; XREF OUT: 0xFFF1D620:sub_FFF1D620
  FFF1B90B  6101              cmp     #0, r1
  FFF1B90D  2116              bne.b   loc_FFF1B923  ; XREF OUT: 0xFFF1B923:loc_FFF1B923
  FFF1B90F  393F0E            bsr.w   sub_FFF1C74E  ; XREF OUT: 0xFFF1C74E:sub_FFF1C74E
  FFF1B912  2E11              bra.b   loc_FFF1B923  ; XREF OUT: 0xFFF1B923:loc_FFF1B923
loc_FFF1B914:
  ; XREF IN: 0xFFF1B8FF(Code_Near_Jump), 0xFFF1B906(Code_Near_Jump)
  FFF1B914  0512D3FF          bsr.a   sub_FFF18C26  ; XREF OUT: 0xFFF18C26:sub_FFF18C26
  FFF1B918  39210E            bsr.w   sub_FFF1C739  ; XREF OUT: 0xFFF1C739:sub_FFF1C739
  FFF1B91B  08                bra.s   loc_FFF1B923  ; XREF OUT: 0xFFF1B923:loc_FFF1B923
loc_FFF1B91C:
  ; XREF IN: 0xFFF1B8C8(Code_Near_Jump), 0xFFF1B8D7(Code_Near_Jump), 0xFFF1B8DE(Code_Near_Jump), 0xFFF1B8E6(Code_Near_Jump), 0xFFF1B8F0(Code_Near_Jump)
  FFF1B91C  050AD3FF          bsr.a   sub_FFF18C26  ; XREF OUT: 0xFFF18C26:sub_FFF18C26
  FFF1B920  39010E            bsr.w   sub_FFF1C721  ; XREF OUT: 0xFFF1C721:sub_FFF1C721
loc_FFF1B923:
  ; XREF IN: 0xFFF1B90D(Code_Near_Jump), 0xFFF1B912(Code_Near_Jump), 0xFFF1B91B(Code_Near_Jump)
  FFF1B923  055DF700          bsr.a   sub_FFF2B080  ; XREF OUT: 0xFFF2B080:sub_FFF2B080
  FFF1B927  39DE09            bsr.w   sub_FFF1C305  ; XREF OUT: 0xFFF1C305:sub_FFF1C305
  FFF1B92A  FB52F4AA0000      mov.l   #byte_AAF4, r5  ; XREF OUT: 0x0000AAF4:byte_AAF4
  FFF1B930  C351              mov.b   r1, [r5]
  FFF1B932  05636C02          bsr.a   sub_FFF42595  ; XREF OUT: 0xFFF42595:sub_FFF42595
  FFF1B936  FB5294DA0000      mov.l   #byte_DA94, r5  ; XREF OUT: 0x0000DA94:byte_DA94
  FFF1B93C  6601              mov.l   #0, r1
  FFF1B93E  F456              btst    #6, [r5].b
  FFF1B940  200D              beq.b   loc_FFF1B94D  ; XREF OUT: 0xFFF1B94D:loc_FFF1B94D
  FFF1B942  FB5293DA0000      mov.l   #byte_DA93, r5  ; XREF OUT: 0x0000DA93:byte_DA93
  FFF1B948  F457              btst    #7, [r5].b
  FFF1B94A  1B                bne.s   loc_FFF1B94D  ; XREF OUT: 0xFFF1B94D:loc_FFF1B94D
  FFF1B94B  6611              mov.l   #1, r1
loc_FFF1B94D:
  ; XREF IN: 0xFFF1B940(Code_Near_Jump), 0xFFF1B94A(Code_Near_Jump)
  FFF1B94D  05F77102          bsr.a   sub_FFF42B44  ; XREF OUT: 0xFFF42B44:sub_FFF42B44
  FFF1B951  39FF0B            bsr.w   sub_FFF1C550  ; XREF OUT: 0xFFF1C550:sub_FFF1C550
  FFF1B954  39350C            bsr.w   sub_FFF1C589  ; XREF OUT: 0xFFF1C589:sub_FFF1C589
  FFF1B957  05F208FF          bsr.a   sub_FFF0C249  ; XREF OUT: 0xFFF0C249:sub_FFF0C249
  FFF1B95B  053C2303          bsr.a   sub_FFF4DC97  ; XREF OUT: 0xFFF4DC97:sub_FFF4DC97
  FFF1B95F  39ED08            bsr.w   sub_FFF1C24C  ; XREF OUT: 0xFFF1C24C:sub_FFF1C24C
  FFF1B962  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF1B968  F84400            mov.b   #0, [r4]
  FFF1B96B  FB42B9D50000      mov.l   #byte_D5B9, r4  ; XREF OUT: 0x0000D5B9:byte_D5B9
  FFF1B971  5845              movu.b  [r4], r5
  FFF1B973  6105              cmp     #0, r5
  FFF1B975  2139              bne.b   loc_FFF1B9AE  ; XREF OUT: 0xFFF1B9AE:loc_FFF1B9AE
  FFF1B977  39D909            bsr.w   sub_FFF1C350  ; XREF OUT: 0xFFF1C350:sub_FFF1C350
  FFF1B97A  39090A            bsr.w   sub_FFF1C383  ; XREF OUT: 0xFFF1C383:sub_FFF1C383
  FFF1B97D  39580C            bsr.w   sub_FFF1C5D5  ; XREF OUT: 0xFFF1C5D5:sub_FFF1C5D5
  FFF1B980  39A60C            bsr.w   sub_FFF1C626  ; XREF OUT: 0xFFF1C626:sub_FFF1C626
  FFF1B983  39360D            bsr.w   sub_FFF1C6B9  ; XREF OUT: 0xFFF1C6B9:sub_FFF1C6B9
  FFF1B986  39580A            bsr.w   sub_FFF1C3DE  ; XREF OUT: 0xFFF1C3DE:sub_FFF1C3DE
  FFF1B989  39F708            bsr.w   sub_FFF1C280  ; XREF OUT: 0xFFF1C280:sub_FFF1C280
  FFF1B98C  FB42B9D50000      mov.l   #byte_D5B9, r4  ; XREF OUT: 0x0000D5B9:byte_D5B9
  FFF1B992  5845              movu.b  [r4], r5
  FFF1B994  6105              cmp     #0, r5
  FFF1B996  2118              bne.b   loc_FFF1B9AE  ; XREF OUT: 0xFFF1B9AE:loc_FFF1B9AE
  FFF1B998  395B0B            bsr.w   sub_FFF1C4F3  ; XREF OUT: 0xFFF1C4F3:sub_FFF1C4F3
  FFF1B99B  FB5206D90000      mov.l   #byte_D906, r5  ; XREF OUT: 0x0000D906:byte_D906
  FFF1B9A1  F05F              bclr    #7, [r5].b
  FFF1B9A3  FB42B8D50000      mov.l   #byte_D5B8, r4  ; XREF OUT: 0x0000D5B8:byte_D5B8
  FFF1B9A9  F84400            mov.b   #0, [r4]
  FFF1B9AC  F05E              bclr    #6, [r5].b
loc_FFF1B9AE:
  ; XREF IN: 0xFFF1B975(Code_Near_Jump), 0xFFF1B996(Code_Near_Jump)
  FFF1B9AE  3F6601            rtsd    #4, r6-r6
