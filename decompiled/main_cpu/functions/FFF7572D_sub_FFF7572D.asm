; ============================================================================
; Function: sub_FFF7572D
; Address:  0xFFF7572D - 0xFFF758B6 (size=393 bytes, chunks=1)
; Callees (10):
;   -> 0xFFF73FA3 (sub_FFF73FA3) [Code_Near_Call]
;   -> 0xFFF724C0 (sub_FFF724C0) [Code_Near_Call]
;   -> 0xFFF7741B (sub_FFF7741B) [Code_Near_Call]
;   -> 0xFFF77733 (sub_FFF77733) [Code_Near_Call]
;   -> 0xFFF773E7 (sub_FFF773E7) [Code_Near_Call]
;   -> 0xFFF7248E (sub_FFF7248E) [Code_Near_Call]
;   -> 0xFFF77628 (sub_FFF77628) [Code_Near_Call]
;   -> 0xFFF7945D (sub_FFF7945D) [Code_Near_Call]
;   -> 0xFFF727D7 (sub_FFF727D7) [Code_Near_Call]
;   -> 0xFFF72066 (sub_FFF72066) [Code_Near_Call]
; ============================================================================

sub_FFF7572D:
  ; XREF IN: 0xFFF87E04(Data_Offset)
  FFF7572D  6E6C              pushm   r6-r12
  FFF7572F  7100EC            add     #-14h, sp, sp
  FFF75732  AB1D              mov.l   34h[r1], r5
  FFF75734  EF29              mov.l   r2, r9
  FFF75736  ED5C1E            mov.l   78h[r5], r12
  FFF75739  5815              movu.b  [r1], r5
  FFF7573B  EF18              mov.l   r1, r8
  FFF7573D  660B              mov.l   #0, r11
  FFF7573F  FB1AEDB9          mov.l   #-4613h, r1
  FFF75743  6125              cmp     #2, r5
  FFF75745  3B6E01            bne.w   loc_FFF758B3  ; XREF OUT: 0xFFF758B3:loc_FFF758B3
  FFF75748  ED950B            mov.l   2Ch[r9], r5
  FFF7574B  FB1AEAB9          mov.l   #-4616h, r1
  FFF7574F  75251F            and     #1Fh, r5
  FFF75752  3B6101            bne.w   loc_FFF758B3  ; XREF OUT: 0xFFF758B3:loc_FFF758B3
  FFF75755  6605              mov.l   #0, r5
  FFF75757  E305              mov.l   r5, 14h+var_14[sp]
  FFF75759  A085              mov.l   r5, 14h+var_C[sp]
  FFF7575B  EF02              mov.l   sp, r2
  FFF7575D  EF81              mov.l   r8, r1
  FFF7575F  EF93              mov.l   r9, r3
  FFF75761  3942E8            bsr.w   sub_FFF73FA3  ; XREF OUT: 0xFFF73FA3:sub_FFF73FA3
  FFF75764  711A00            add     #0, r1, r10
  FFF75767  2A05              bgt.b   loc_FFF7576C  ; XREF OUT: 0xFFF7576C:loc_FFF7576C
  FFF75769  383E01            bra.w   loc_FFF758A7  ; XREF OUT: 0xFFF758A7:loc_FFF758A7
loc_FFF7576C:
  ; XREF IN: 0xFFF75767(Code_Near_Jump)
  FFF7576C  59940E            movu.b  0Eh[r9], r4
  FFF7576F  6114              cmp     #1, r4
  FFF75771  16                beq.s   loc_FFF75777  ; XREF OUT: 0xFFF75777:loc_FFF75777
  FFF75772  6124              cmp     #2, r4
  FFF75774  3BA600            bne.w   loc_FFF7581A  ; XREF OUT: 0xFFF7581A:loc_FFF7581A
loc_FFF75777:
  ; XREF IN: 0xFFF75771(Code_Near_Jump)
  FFF75777  ED9601            mov.l   4[r9], r6
  FFF7577A  06858604          cmp     10h[r8].l, r6
  FFF7577E  1A                bne.s   loc_FFF75788  ; XREF OUT: 0xFFF75788:loc_FFF75788
  FFF7577F  6124              cmp     #2, r4
  FFF75781  1F                bne.s   loc_FFF75788  ; XREF OUT: 0xFFF75788:loc_FFF75788
  FFF75782  E70804            mov.l   r8, 14h+var_4[sp]
  FFF75785  38A500            bra.w   loc_FFF7582A  ; XREF OUT: 0xFFF7582A:loc_FFF7582A
loc_FFF75788:
  ; XREF IN: 0xFFF7577E(Code_Near_Jump), 0xFFF75781(Code_Near_Jump)
  FFF75788  ED9102            mov.l   8[r9], r1
  FFF7578B  FB22D8F7F9FF      mov.l   #asc_FFF9F7D8, r2; ".."  ; XREF OUT: 0xFFF9F7D8:asc_FFF9F7D8
  FFF75791  FB36FF            mov.l   #-1, r3
  FFF75794  7F83              scmpu
  FFF75796  FCDB70            sceq.l  r7
  FFF75799  6106              cmp     #0, r6
  FFF7579B  212F              bne.b   loc_FFF757CA  ; XREF OUT: 0xFFF757CA:loc_FFF757CA
  FFF7579D  6107              cmp     #0, r7
  FFF7579F  2123              bne.b   loc_FFF757C2  ; XREF OUT: 0xFFF757C2:loc_FFF757C2
  FFF757A1  59950E            movu.b  0Eh[r9], r5
  FFF757A4  6115              cmp     #1, r5
  FFF757A6  211C              bne.b   loc_FFF757C2  ; XREF OUT: 0xFFF757C2:loc_FFF757C2
  FFF757A8  ED930C            mov.l   30h[r9], r3
  FFF757AB  ED8204            mov.l   10h[r8], r2
  FFF757AE  ED8103            mov.l   0Ch[r8], r1
  FFF757B1  6604              mov.l   #0, r4
  FFF757B3  390DCD            bsr.w   sub_FFF724C0  ; XREF OUT: 0xFFF724C0:sub_FFF724C0
  FFF757B6  EF16              mov.l   r1, r6
  FFF757B8  7401FFFFFF7F      cmp     #7FFFFFFFh, r1
  FFF757BE  3AE900            beq.w   loc_FFF758A7  ; XREF OUT: 0xFFF758A7:loc_FFF758A7
  FFF757C1  09                bra.s   loc_FFF757CA  ; XREF OUT: 0xFFF757CA:loc_FFF757CA
loc_FFF757C2:
  ; XREF IN: 0xFFF7579F(Code_Near_Jump), 0xFFF757A6(Code_Near_Jump)
  FFF757C2  EDC50B            mov.l   2Ch[r12], r5
  FFF757C5  6105              cmp     #0, r5
  FFF757C7  13                beq.s   loc_FFF757CA  ; XREF OUT: 0xFFF757CA:loc_FFF757CA
  FFF757C8  EF56              mov.l   r5, r6
loc_FFF757CA:
  ; XREF IN: 0xFFF7579B(Code_Near_Jump), 0xFFF757C1(Code_Near_Jump), 0xFFF757C7(Code_Near_Jump)
  FFF757CA  6107              cmp     #0, r7
  FFF757CC  17                beq.s   loc_FFF757D3  ; XREF OUT: 0xFFF757D3:loc_FFF757D3
  FFF757CD  EF81              mov.l   r8, r1
  FFF757CF  054C1C00          bsr.a   sub_FFF7741B  ; XREF OUT: 0xFFF7741B:sub_FFF7741B
loc_FFF757D3:
  ; XREF IN: 0xFFF757CC(Code_Near_Jump)
  FFF757D3  59950E            movu.b  0Eh[r9], r5
  FFF757D6  ED810D            mov.l   34h[r8], r1
  FFF757D9  710410            add     #14h+var_4, sp, r4
  FFF757DC  6125              cmp     #2, r5
  FFF757DE  FCDB30            sceq.l  r3
  FFF757E1  EF62              mov.l   r6, r2
  FFF757E3  05501F00          bsr.a   sub_FFF77733  ; XREF OUT: 0xFFF77733:sub_FFF77733
  FFF757E7  EF1B              mov.l   r1, r11
  FFF757E9  6107              cmp     #0, r7
  FFF757EB  17                beq.s   loc_FFF757F2  ; XREF OUT: 0xFFF757F2:loc_FFF757F2
  FFF757EC  EF81              mov.l   r8, r1
  FFF757EE  05F91B00          bsr.a   sub_FFF773E7  ; XREF OUT: 0xFFF773E7:sub_FFF773E7
loc_FFF757F2:
  ; XREF IN: 0xFFF757EB(Code_Near_Jump)
  FFF757F2  610B              cmp     #0, r11
  FFF757F4  2036              beq.b   loc_FFF7582A  ; XREF OUT: 0xFFF7582A:loc_FFF7582A
  FFF757F6  A905              mov.l   14h+var_4[sp], r5
  FFF757F8  6105              cmp     #0, r5
  FFF757FA  2030              beq.b   loc_FFF7582A  ; XREF OUT: 0xFFF7582A:loc_FFF7582A
  FFF757FC  F85402            mov.b   #2, [r5]
  FFF757FF  ED8103            mov.l   0Ch[r8], r1
  FFF75802  398CCC            bsr.w   sub_FFF7248E  ; XREF OUT: 0xFFF7248E:sub_FFF7248E
  FFF75805  6101              cmp     #0, r1
  FFF75807  2118              bne.b   loc_FFF7581F  ; XREF OUT: 0xFFF7581F:loc_FFF7581F
  FFF75809  A904              mov.l   14h+var_4[sp], r4
  FFF7580B  6632              mov.l   #3, r2
  FFF7580D  F14002            bset    #0, 2[r4].b
  FFF75810  A901              mov.l   14h+var_4[sp], r1
  FFF75812  FBAAF7B9          mov.l   #-4609h, r10
  FFF75816  05121E00          bsr.a   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
loc_FFF7581A:
  ; XREF IN: 0xFFF75774(Code_Near_Jump)
  FFF7581A  3E0400            mov.l   #0, 14h+var_4[sp]
  FFF7581D  2E0D              bra.b   loc_FFF7582A  ; XREF OUT: 0xFFF7582A:loc_FFF7582A
loc_FFF7581F:
  ; XREF IN: 0xFFF75807(Code_Near_Jump)
  FFF7581F  A905              mov.l   14h+var_4[sp], r5
  FFF75821  A3D1              mov.l   r1, 38h[r5]
  FFF75823  A904              mov.l   14h+var_4[sp], r4
  FFF75825  711518            add     #18h, r1, r5
  FFF75828  A345              mov.l   r5, 30h[r4]
loc_FFF7582A:
  ; XREF IN: 0xFFF75785(Code_Near_Jump), 0xFFF757F4(Code_Near_Jump), 0xFFF757FA(Code_Near_Jump), 0xFFF7581D(Code_Near_Jump)
  FFF7582A  A901              mov.l   14h+var_4[sp], r1
  FFF7582C  6101              cmp     #0, r1
  FFF7582E  2079              beq.b   loc_FFF758A7  ; XREF OUT: 0xFFF758A7:loc_FFF758A7
  FFF75830  B81D              movu.w  2[r1], r5
  FFF75832  7C55              btst    #5, r5
  FFF75834  2025              beq.b   loc_FFF75859  ; XREF OUT: 0xFFF75859:loc_FFF75859
  FFF75836  EF92              mov.l   r9, r2
  FFF75838  ED980B            mov.l   2Ch[r9], r8
  FFF7583B  ED970C            mov.l   30h[r9], r7
  FFF7583E  051F3C00          bsr.a   sub_FFF7945D  ; XREF OUT: 0xFFF7945D:sub_FFF7945D
  FFF75842  EF16              mov.l   r1, r6
  FFF75844  A901              mov.l   14h+var_4[sp], r1
  FFF75846  6622              mov.l   #2, r2
  FFF75848  05E01D00          bsr.a   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
  FFF7584C  6106              cmp     #0, r6
  FFF7584E  13                beq.s   loc_FFF75851  ; XREF OUT: 0xFFF75851:loc_FFF75851
  FFF7584F  EF6A              mov.l   r6, r10
loc_FFF75851:
  ; XREF IN: 0xFFF7584E(Code_Near_Jump)
  FFF75851  E7980B            mov.l   r8, 2Ch[r9]
  FFF75854  E7970C            mov.l   r7, 30h[r9]
  FFF75857  2E50              bra.b   loc_FFF758A7  ; XREF OUT: 0xFFF758A7:loc_FFF758A7
loc_FFF75859:
  ; XREF IN: 0xFFF75834(Code_Near_Jump)
  FFF75859  5815              movu.b  [r1], r5
  FFF7585B  6125              cmp     #2, r5
  FFF7585D  210E              bne.b   loc_FFF7586B  ; XREF OUT: 0xFFF7586B:loc_FFF7586B
  FFF7585F  719214            add     #14h, r9, r2
  FFF75862  3975CF            bsr.w   sub_FFF727D7  ; XREF OUT: 0xFFF727D7:sub_FFF727D7
  FFF75865  6101              cmp     #0, r1
  FFF75867  10                beq.s   loc_FFF7586F  ; XREF OUT: 0xFFF7586F:loc_FFF7586F
  FFF75868  EF1A              mov.l   r1, r10
  FFF7586A  0D                bra.s   loc_FFF7586F  ; XREF OUT: 0xFFF7586F:loc_FFF7586F
loc_FFF7586B:
  ; XREF IN: 0xFFF7585D(Code_Near_Jump)
  FFF7586B  E5190505          mov.l   14h[r1], 14h[r9]
loc_FFF7586F:
  ; XREF IN: 0xFFF75867(Code_Near_Jump), 0xFFF7586A(Code_Near_Jump)
  FFF7586F  610B              cmp     #0, r11
  FFF75871  200D              beq.b   loc_FFF7587E  ; XREF OUT: 0xFFF7587E:loc_FFF7587E
  FFF75873  A904              mov.l   14h+var_4[sp], r4
  FFF75875  6632              mov.l   #3, r2
  FFF75877  F14002            bset    #0, 2[r4].b
  FFF7587A  A901              mov.l   14h+var_4[sp], r1
  FFF7587C  2E27              bra.b   loc_FFF758A3  ; XREF OUT: 0xFFF758A3:loc_FFF758A3
loc_FFF7587E:
  ; XREF IN: 0xFFF75871(Code_Near_Jump)
  FFF7587E  A901              mov.l   14h+var_4[sp], r1
  FFF75880  E5190104          mov.l   4[r1], 10h[r9]
  FFF75884  A901              mov.l   14h+var_4[sp], r1
  FFF75886  E5190606          mov.l   18h[r1], 18h[r9]
  FFF7588A  A901              mov.l   14h+var_4[sp], r1
  FFF7588C  E5190707          mov.l   1Ch[r1], 1Ch[r9]
  FFF75890  A901              mov.l   14h+var_4[sp], r1
  FFF75892  E5190808          mov.l   20h[r1], 20h[r9]
  FFF75896  A901              mov.l   14h+var_4[sp], r1
  FFF75898  E5190909          mov.l   24h[r1], 24h[r9]
  FFF7589C  A901              mov.l   14h+var_4[sp], r1
  FFF7589E  4781              cmp     r8, r1
  FFF758A0  17                beq.s   loc_FFF758A7  ; XREF OUT: 0xFFF758A7:loc_FFF758A7
  FFF758A1  6622              mov.l   #2, r2
loc_FFF758A3:
  ; XREF IN: 0xFFF7587C(Code_Near_Jump)
  FFF758A3  05851D00          bsr.a   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
loc_FFF758A7:
  ; XREF IN: 0xFFF75769(Code_Near_Jump), 0xFFF757BE(Code_Near_Jump), 0xFFF7582E(Code_Near_Jump), 0xFFF75857(Code_Near_Jump), 0xFFF758A0(Code_Near_Jump)
  FFF758A7  EC05              mov.l   14h+var_14[sp], r5
  FFF758A9  6105              cmp     #0, r5
  FFF758AB  16                beq.s   loc_FFF758B1  ; XREF OUT: 0xFFF758B1:loc_FFF758B1
  FFF758AC  EF01              mov.l   sp, r1
  FFF758AE  39B8C7            bsr.w   sub_FFF72066  ; XREF OUT: 0xFFF72066:sub_FFF72066
loc_FFF758B1:
  ; XREF IN: 0xFFF758AB(Code_Near_Jump)
  FFF758B1  EFA1              mov.l   r10, r1
loc_FFF758B3:
  ; XREF IN: 0xFFF75745(Code_Near_Jump), 0xFFF75752(Code_Near_Jump)
  FFF758B3  3F6C0C            rtsd    #30h, r6-r12
