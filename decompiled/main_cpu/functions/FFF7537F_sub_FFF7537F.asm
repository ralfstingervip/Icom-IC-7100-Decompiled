; ============================================================================
; Function: sub_FFF7537F
; Address:  0xFFF7537F - 0xFFF754AE (size=303 bytes, chunks=1)
; Callees (9):
;   -> 0xFFF78801 (sub_FFF78801) [Code_Near_Call]
;   -> 0xFFF7420A (sub_FFF7420A) [Code_Near_Call]
;   -> 0xFFF778DB (sub_FFF778DB) [Code_Near_Call]
;   -> 0xFFF752B1 (sub_FFF752B1) [Code_Near_Call]
;   -> 0xFFF7741B (sub_FFF7741B) [Code_Near_Call]
;   -> 0xFFF773E7 (sub_FFF773E7) [Code_Near_Call]
;   -> 0xFFF75337 (sub_FFF75337) [Code_Near_Call]
;   -> 0xFFF7302B (sub_FFF7302B) [Code_Near_Call]
;   -> 0xFFF77628 (sub_FFF77628) [Code_Near_Call]
; ============================================================================

sub_FFF7537F:
  ; XREF IN: 0xFFF87DF0(Data_Offset)
  FFF7537F  6E69              pushm   r6-r9
  FFF75381  7100C0            add     #-40h, sp, sp
  FFF75384  EF27              mov.l   r2, r7
  FFF75386  6602              mov.l   #0, r2
  FFF75388  EF36              mov.l   r3, r6
  FFF7538A  EF19              mov.l   r1, r9
  FFF7538C  A382              mov.l   r2, 40h+var_8[sp]
  FFF7538E  EF01              mov.l   sp, r1
  FFF75390  754338            mov.l   #38h, r3 ; '8'
  FFF75393  EF48              mov.l   r4, r8
  FFF75395  7F88              sstr.b
  FFF75397  7EA0              push.l  sp
  FFF75399  71053C            add     #44h+var_8, sp, r5
  FFF7539C  7EA5              push.l  r5
  FFF7539E  7EA8              push.l  r8
  FFF753A0  FB4A0210          mov.l   #1002h, r4
  FFF753A4  EF91              mov.l   r9, r1
  FFF753A6  EF72              mov.l   r7, r2
  FFF753A8  EF63              mov.l   r6, r3
  FFF753AA  05573400          bsr.a   sub_FFF78801  ; XREF OUT: 0xFFF78801:sub_FFF78801
  FFF753AE  62C0              add     #0Ch, sp
  FFF753B0  711600            add     #0, r1, r6
  FFF753B3  11                beq.s   loc_FFF753BC  ; XREF OUT: 0xFFF753BC:loc_FFF753BC
  FFF753B4  AD0D              mov.l   40h+arg_0[sp], r5
  FFF753B6  E1050E            mov.l   40h+var_8[sp], [r5]
  FFF753B9  38DB00            bra.w   loc_FFF75494  ; XREF OUT: 0xFFF75494:loc_FFF75494
loc_FFF753BC:
  ; XREF IN: 0xFFF753B3(Code_Near_Jump)
  FFF753BC  AB84              mov.l   40h+var_8[sp], r4
  FFF753BE  A8C5              mov.l   8[r4], r5
  FFF753C0  6215              add     #1, r5
  FFF753C2  A0C5              mov.l   r5, 8[r4]
  FFF753C4  AD85              mov.l   40h+arg_4[sp], r5
  FFF753C6  7EA5              push.l  r5
  FFF753C8  6605              mov.l   #0, r5
  FFF753CA  7EA5              push.l  r5
  FFF753CC  7EA5              push.l  r5
  FFF753CE  AC09              mov.l   4Ch+var_8[sp], r1
  FFF753D0  710448            add     #4Ch+var_4, sp, r4
  FFF753D3  6613              mov.l   #1, r3
  FFF753D5  EF82              mov.l   r8, r2
  FFF753D7  3933EE            bsr.w   sub_FFF7420A  ; XREF OUT: 0xFFF7420A:sub_FFF7420A
  FFF753DA  62C0              add     #0Ch, sp
  FFF753DC  711600            add     #0, r1, r6
  FFF753DF  200F              beq.b   loc_FFF753EE  ; XREF OUT: 0xFFF753EE:loc_FFF753EE
  FFF753E1  AB84              mov.l   40h+var_8[sp], r4
  FFF753E3  6622              mov.l   #2, r2
  FFF753E5  A8C5              mov.l   8[r4], r5
  FFF753E7  6015              sub     #1, r5
  FFF753E9  A0C5              mov.l   r5, 8[r4]
  FFF753EB  38A300            bra.w   loc_FFF7548E  ; XREF OUT: 0xFFF7548E:loc_FFF7548E
loc_FFF753EE:
  ; XREF IN: 0xFFF753DF(Code_Near_Jump)
  FFF753EE  6603              mov.l   #0, r3
  FFF753F0  6644              mov.l   #4, r4
  FFF753F2  EF32              mov.l   r3, r2
  FFF753F4  EF91              mov.l   r9, r1
  FFF753F6  05E52400          bsr.a   sub_FFF778DB  ; XREF OUT: 0xFFF778DB:sub_FFF778DB
  FFF753FA  6101              cmp     #0, r1
  FFF753FC  10                beq.s   loc_FFF75404  ; XREF OUT: 0xFFF75404:loc_FFF75404
  FFF753FD  FB6AFFB9          mov.l   #-4601h, r6
  FFF75401  388300            bra.w   loc_FFF75484  ; XREF OUT: 0xFFF75484:loc_FFF75484
loc_FFF75404:
  ; XREF IN: 0xFFF753FC(Code_Near_Jump)
  FFF75404  FB22DBF7F9FF      mov.l   #asc_FFF9F7DB, r2; "."  ; XREF OUT: 0xFFF9F7DB:asc_FFF9F7DB
  FFF7540A  FB36FF            mov.l   #-1, r3
  FFF7540D  EF81              mov.l   r8, r1
  FFF7540F  7F83              scmpu
  FFF75411  206F              beq.b   loc_FFF75480  ; XREF OUT: 0xFFF75480:loc_FFF75480
  FFF75413  FB22D8F7F9FF      mov.l   #asc_FFF9F7D8, r2; ".."  ; XREF OUT: 0xFFF9F7D8:asc_FFF9F7D8
  FFF75419  FB36FF            mov.l   #-1, r3
  FFF7541C  EF81              mov.l   r8, r1
  FFF7541E  7F83              scmpu
  FFF75420  2060              beq.b   loc_FFF75480  ; XREF OUT: 0xFFF75480:loc_FFF75480
  FFF75422  AB89              mov.l   40h+var_4[sp], r1
  FFF75424  AB83              mov.l   40h+var_8[sp], r3
  FFF75426  A915              mov.l   10h[r1], r5
  FFF75428  06853504          cmp     10h[r3].l, r5
  FFF7542C  2054              beq.b   loc_FFF75480  ; XREF OUT: 0xFFF75480:loc_FFF75480
  FFF7542E  5815              movu.b  [r1], r5
  FFF75430  6125              cmp     #2, r5
  FFF75432  1E                bne.s   loc_FFF75438  ; XREF OUT: 0xFFF75438:loc_FFF75438
  FFF75433  397EFE            bsr.w   sub_FFF752B1  ; XREF OUT: 0xFFF752B1:sub_FFF752B1
  FFF75436  EF16              mov.l   r1, r6
loc_FFF75438:
  ; XREF IN: 0xFFF75432(Code_Near_Jump)
  FFF75438  6106              cmp     #0, r6
  FFF7543A  214A              bne.b   loc_FFF75484  ; XREF OUT: 0xFFF75484:loc_FFF75484
  FFF7543C  AB89              mov.l   40h+var_4[sp], r1
  FFF7543E  05DD1F00          bsr.a   sub_FFF7741B  ; XREF OUT: 0xFFF7741B:sub_FFF7741B
  FFF75442  AB81              mov.l   40h+var_8[sp], r1
  FFF75444  05A31F00          bsr.a   sub_FFF773E7  ; XREF OUT: 0xFFF773E7:sub_FFF773E7
  FFF75448  AB89              mov.l   40h+var_4[sp], r1
  FFF7544A  059D1F00          bsr.a   sub_FFF773E7  ; XREF OUT: 0xFFF773E7:sub_FFF773E7
  FFF7544E  AB89              mov.l   40h+var_4[sp], r1
  FFF75450  A895              mov.l   8[r1], r5
  FFF75452  6115              cmp     #1, r5
  FFF75454  2145              bne.b   loc_FFF75499  ; XREF OUT: 0xFFF75499:loc_FFF75499
  FFF75456  AB92              mov.l   38h[r1], r2
  FFF75458  AB81              mov.l   40h+var_8[sp], r1
  FFF7545A  39DDFE            bsr.w   sub_FFF75337  ; XREF OUT: 0xFFF75337:sub_FFF75337
  FFF7545D  AB89              mov.l   40h+var_4[sp], r1
  FFF7545F  A912              mov.l   10h[r1], r2
  FFF75461  7DF2              btst    #1Fh, r2
  FFF75463  18                bne.s   loc_FFF7546B  ; XREF OUT: 0xFFF7546B:loc_FFF7546B
  FFF75464  6604              mov.l   #0, r4
  FFF75466  EF43              mov.l   r4, r3
  FFF75468  39C3DB            bsr.w   sub_FFF7302B  ; XREF OUT: 0xFFF7302B:sub_FFF7302B
loc_FFF7546B:
  ; XREF IN: 0xFFF75463(Code_Near_Jump)
  FFF7546B  AB89              mov.l   40h+var_4[sp], r1
  FFF7546D  6632              mov.l   #3, r2
  FFF7546F  05B92100          bsr.a   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
  FFF75473  AB81              mov.l   40h+var_8[sp], r1
  FFF75475  6622              mov.l   #2, r2
  FFF75477  05B12100          bsr.a   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
  FFF7547B  6601              mov.l   #0, r1
  FFF7547D  3F6914            rtsd    #50h, r6-r9 ; 'P'
loc_FFF75480:
  ; XREF IN: 0xFFF75411(Code_Near_Jump), 0xFFF75420(Code_Near_Jump), 0xFFF7542C(Code_Near_Jump)
  FFF75480  FB6AF5B9          mov.l   #-460Bh, r6
loc_FFF75484:
  ; XREF IN: 0xFFF75401(Code_Near_Jump), 0xFFF7543A(Code_Near_Jump)
  FFF75484  AB89              mov.l   40h+var_4[sp], r1
  FFF75486  6622              mov.l   #2, r2
  FFF75488  05A02100          bsr.a   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
  FFF7548C  6602              mov.l   #0, r2
loc_FFF7548E:
  ; XREF IN: 0xFFF753EB(Code_Near_Jump)
  FFF7548E  AB81              mov.l   40h+var_8[sp], r1
  FFF75490  05982100          bsr.a   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
loc_FFF75494:
  ; XREF IN: 0xFFF753B9(Code_Near_Jump)
  FFF75494  EF61              mov.l   r6, r1
  FFF75496  3F6914            rtsd    #50h, r6-r9 ; 'P'
loc_FFF75499:
  ; XREF IN: 0xFFF75454(Code_Near_Jump)
  FFF75499  6622              mov.l   #2, r2
  FFF7549B  058D2100          bsr.a   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
  FFF7549F  AB81              mov.l   40h+var_8[sp], r1
  FFF754A1  6622              mov.l   #2, r2
  FFF754A3  05852100          bsr.a   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
  FFF754A7  FB1AF5B9          mov.l   #-460Bh, r1
  FFF754AB  3F6914            rtsd    #50h, r6-r9
