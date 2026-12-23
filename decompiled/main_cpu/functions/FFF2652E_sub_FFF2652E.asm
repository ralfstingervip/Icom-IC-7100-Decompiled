; ============================================================================
; Function: sub_FFF2652E
; Address:  0xFFF2652E - 0xFFF266AD (size=584 bytes, chunks=2)
; Callers (2):
;   <- 0xFFF289B2 (sub_FFF288CC) [Code_Near_Call]
;   <- 0xFFF28A11 (sub_FFF288CC) [Code_Near_Call]
; Callees (40):
;   -> 0xFFF68850 (sub_FFF68850) [Code_Near_Call]
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF261D8 (sub_FFF261D8) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Call]
;   -> 0xFFF2616C (sub_FFF2616C) [Code_Near_Call]
;   -> 0xFFF2B194 (sub_FFF2B194) [Code_Near_Call]
;   -> 0xFFF2B0F0 (sub_FFF2B0F0) [Code_Near_Call]
;   -> 0xFFF2BE21 (sub_FFF2BE21) [Code_Near_Call]
;   -> 0xFFF1B387 (sub_FFF1B387) [Code_Near_Call]
;   -> 0xFFF26196 (sub_FFF26196) [Code_Near_Call]
;   -> 0xFFF25296 (sub_FFF25296) [Code_Near_Call]
;   -> 0xFFF253A1 (sub_FFF253A1) [Code_Near_Call]
;   -> 0xFFF253DE (sub_FFF253DE) [Code_Near_Call]
;   -> 0xFFF25585 (sub_FFF25585) [Code_Near_Call]
;   -> 0xFFF258BD (sub_FFF258BD) [Code_Near_Call]
;   -> 0xFFF25BA3 (sub_FFF25BA3) [Code_Near_Call]
;   -> 0xFFF25BF3 (sub_FFF25BF3) [Code_Near_Call]
;   -> 0xFFF25D2F (sub_FFF25D2F) [Code_Near_Call]
;   -> 0xFFF2596A (sub_FFF2596A) [Code_Near_Call]
;   -> 0xFFF25996 (sub_FFF25996) [Code_Near_Call]
;   -> 0xFFF25E09 (sub_FFF25E09) [Code_Near_Call]
;   -> 0xFFF255AC (sub_FFF255AC) [Code_Near_Call]
;   -> 0xFFF256AA (sub_FFF256AA) [Code_Near_Call]
;   -> 0xFFF25A11 (sub_FFF25A11) [Code_Near_Call]
;   -> 0xFFF25AA8 (sub_FFF25AA8) [Code_Near_Call]
;   -> 0xFFF259BC (sub_FFF259BC) [Code_Near_Call]
;   -> 0xFFF25B4E (sub_FFF25B4E) [Code_Near_Call]
;   -> 0xFFF25E7C (sub_FFF25E7C) [Code_Near_Call]
;   -> 0xFFF25C17 (sub_FFF25C17) [Code_Near_Call]
;   -> 0xFFF25D0C (sub_FFF25D0C) [Code_Near_Call]
;   -> 0xFFF25D6C (sub_FFF25D6C) [Code_Near_Call]
;   -> 0xFFF25903 (sub_FFF25903) [Code_Near_Call]
;   -> 0xFFF25DAE (sub_FFF25DAE) [Code_Near_Call]
;   -> 0xFFF25DE6 (sub_FFF25DE6) [Code_Near_Call]
;   -> 0xFFF25F11 (sub_FFF25F11) [Code_Near_Call]
;   -> 0xFFF25F88 (sub_FFF25F88) [Code_Near_Call]
;   -> 0xFFF260D3 (sub_FFF260D3) [Code_Near_Call]
;   -> 0xFFF26510 (sub_FFF26510) [Code_Near_Call]
;   -> 0xFFF259EA (sub_FFF259EA) [Code_Near_Call]
;   -> 0xFFF25A4F (sub_FFF25A4F) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF2652E..0xFFF266AD ---
sub_FFF2652E:
  ; XREF IN: 0xFFF289B2(Code_Near_Call), 0xFFF28A11(Code_Near_Call)
  FFF2652E  6E6A              pushm   r6-r10
  FFF26530  5B18              movu.b  r1, r8
  FFF26532  5B2A              movu.b  r2, r10
  FFF26534  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2653A  6108              cmp     #0, r8
  FFF2653C  2029              beq.b   loc_FFF26565  ; XREF OUT: 0xFFF26565:loc_FFF26565
  FFF2653E  FBF210C40000      mov.l   #byte_C410, r15  ; XREF OUT: 0x0000C410:byte_C410
  FFF26544  3C4A02            mov.b   #2, 0Ah[r4]
  FFF26547  F5F001            btst    #0, 1[r15].b
  FFF2654A  FCF54209          bmgeu   #5, 9[r4].b
  FFF2654E  398AFC            bsr.w   sub_FFF261D8  ; XREF OUT: 0xFFF261D8:sub_FFF261D8
  FFF26551  FB2220B20000      mov.l   #byte_B220, r2  ; XREF OUT: 0x0000B220:byte_B220
  FFF26557  6601              mov.l   #0, r1
  FFF26559  39C6EA            bsr.w   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
  FFF2655C  FB92BED30000      mov.l   #byte_D3BE, r9  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF26562  38DD00            bra.w   loc_FFF2663F  ; XREF OUT: 0xFFF2663F:loc_FFF2663F
loc_FFF26565:
  ; XREF IN: 0xFFF2653C(Code_Near_Jump)
  FFF26565  3C4A01            mov.b   #1, 0Ah[r4]
  FFF26568  6606              mov.l   #0, r6
  FFF2656A  3902FC            bsr.w   sub_FFF2616C  ; XREF OUT: 0xFFF2616C:sub_FFF2616C
  FFF2656D  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF26573  EF67              mov.l   r6, r7
  FFF26575  EF59              mov.l   r5, r9
  FFF26577  F5574A            btst    #7, 4Ah[r5].b
  FFF2657A  1E                bne.s   loc_FFF26580  ; XREF OUT: 0xFFF26580:loc_FFF26580
  FFF2657B  F5964A            btst    #6, 4Ah[r9].b
  FFF2657E  205B              beq.b   loc_FFF265D9  ; XREF OUT: 0xFFF265D9:loc_FFF265D9
loc_FFF26580:
  ; XREF IN: 0xFFF2657A(Code_Near_Jump)
  FFF26580  6101              cmp     #0, r1
  FFF26582  2157              bne.b   loc_FFF265D9  ; XREF OUT: 0xFFF265D9:loc_FFF265D9
  FFF26584  FBF210C40000      mov.l   #byte_C410, r15  ; XREF OUT: 0x0000C410:byte_C410
  FFF2658A  58F5              movu.b  [r15], r5
  FFF2658C  6115              cmp     #1, r5
  FFF2658E  15                beq.s   loc_FFF26593  ; XREF OUT: 0xFFF26593:loc_FFF26593
  FFF2658F  6125              cmp     #2, r5
  FFF26591  2167              bne.b   loc_FFF265F8  ; XREF OUT: 0xFFF265F8:loc_FFF265F8
loc_FFF26593:
  ; XREF IN: 0xFFF2658E(Code_Near_Jump)
  FFF26593  05014C00          bsr.a   sub_FFF2B194  ; XREF OUT: 0xFFF2B194:sub_FFF2B194
  FFF26597  05594B00          bsr.a   sub_FFF2B0F0  ; XREF OUT: 0xFFF2B0F0:sub_FFF2B0F0
  FFF2659B  05865800          bsr.a   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF2659F  EF13              mov.l   r1, r3
  FFF265A1  FB1296D50000      mov.l   #byte_D596, r1  ; XREF OUT: 0x0000D596:byte_D596
  FFF265A7  754210            mov.l   #10h, r2
  FFF265AA  05DD4DFF          bsr.a   sub_FFF1B387  ; XREF OUT: 0xFFF1B387:sub_FFF1B387
  FFF265AE  6101              cmp     #0, r1
  FFF265B0  2B48              ble.b   loc_FFF265F8  ; XREF OUT: 0xFFF265F8:loc_FFF265F8
  FFF265B2  FBF210C40000      mov.l   #byte_C410, r15  ; XREF OUT: 0x0000C410:byte_C410
  FFF265B8  58F5              movu.b  [r15], r5
  FFF265BA  6115              cmp     #1, r5
  FFF265BC  1C                bne.s   loc_FFF265C0  ; XREF OUT: 0xFFF265C0:loc_FFF265C0
  FFF265BD  6605              mov.l   #0, r5
  FFF265BF  0B                bra.s   loc_FFF265C2  ; XREF OUT: 0xFFF265C2:loc_FFF265C2
loc_FFF265C0:
  ; XREF IN: 0xFFF265BC(Code_Near_Jump)
  FFF265C0  6615              mov.l   #1, r5
loc_FFF265C2:
  ; XREF IN: 0xFFF265BF(Code_Near_Jump)
  FFF265C2  FB1231B20000      mov.l   #byte_B231, r1  ; XREF OUT: 0x0000B231:byte_B231
  FFF265C8  FB2296D50000      mov.l   #byte_D596, r2  ; XREF OUT: 0x0000D596:byte_D596
  FFF265CE  754310            mov.l   #10h, r3
  FFF265D1  EF56              mov.l   r5, r6
  FFF265D3  6617              mov.l   #1, r7
  FFF265D5  7F8F              smovf
  FFF265D7  2E21              bra.b   loc_FFF265F8  ; XREF OUT: 0xFFF265F8:loc_FFF265F8
loc_FFF265D9:
  ; XREF IN: 0xFFF2657E(Code_Near_Jump), 0xFFF26582(Code_Near_Jump)
  FFF265D9  6111              cmp     #1, r1
  FFF265DB  211D              bne.b   loc_FFF265F8  ; XREF OUT: 0xFFF265F8:loc_FFF265F8
  FFF265DD  FB1231B20000      mov.l   #byte_B231, r1  ; XREF OUT: 0x0000B231:byte_B231
  FFF265E3  754310            mov.l   #10h, r3
  FFF265E6  754220            mov.l   #20h, r2 ; ' '
  FFF265E9  6606              mov.l   #0, r6
  FFF265EB  6617              mov.l   #1, r7
  FFF265ED  7F88              sstr.b
  FFF265EF  FB1231B20000      mov.l   #byte_B231, r1  ; XREF OUT: 0x0000B231:byte_B231
  FFF265F5  39A1FB            bsr.w   sub_FFF26196  ; XREF OUT: 0xFFF26196:sub_FFF26196
loc_FFF265F8:
  ; XREF IN: 0xFFF26591(Code_Near_Jump), 0xFFF265B0(Code_Near_Jump), 0xFFF265D7(Code_Near_Jump), 0xFFF265DB(Code_Near_Jump)
  FFF265F8  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF265FE  7C06              btst    #0, r6
  FFF26600  FCF55209          bmgeu   #5, 9[r5].b
  FFF26604  7C07              btst    #0, r7
  FFF26606  FCE1523A          bmgeu   #0, 3Ah[r5].b
  FFF2660A  EFA1              mov.l   r10, r1
  FFF2660C  398AEC            bsr.w   sub_FFF25296  ; XREF OUT: 0xFFF25296:sub_FFF25296
  FFF2660F  610A              cmp     #0, r10
  FFF26611  1A                bne.s   loc_FFF2661B  ; XREF OUT: 0xFFF2661B:loc_FFF2661B
  FFF26612  398FED            bsr.w   sub_FFF253A1  ; XREF OUT: 0xFFF253A1:sub_FFF253A1
  FFF26615  39C9ED            bsr.w   sub_FFF253DE  ; XREF OUT: 0xFFF253DE:sub_FFF253DE
  FFF26618  396DEF            bsr.w   sub_FFF25585  ; XREF OUT: 0xFFF25585:sub_FFF25585
loc_FFF2661B:
  ; XREF IN: 0xFFF26611(Code_Near_Jump)
  FFF2661B  F497              btst    #7, [r9].b
  FFF2661D  2117              bne.b   loc_FFF26634  ; XREF OUT: 0xFFF26634:loc_FFF26634
  FFF2661F  399EF2            bsr.w   sub_FFF258BD  ; XREF OUT: 0xFFF258BD:sub_FFF258BD
  FFF26622  3981F5            bsr.w   sub_FFF25BA3  ; XREF OUT: 0xFFF25BA3:sub_FFF25BA3
  FFF26625  39CEF5            bsr.w   sub_FFF25BF3  ; XREF OUT: 0xFFF25BF3:sub_FFF25BF3
  FFF26628  3907F7            bsr.w   sub_FFF25D2F  ; XREF OUT: 0xFFF25D2F:sub_FFF25D2F
  FFF2662B  393FF3            bsr.w   sub_FFF2596A  ; XREF OUT: 0xFFF2596A:sub_FFF2596A
  FFF2662E  3968F3            bsr.w   sub_FFF25996  ; XREF OUT: 0xFFF25996:sub_FFF25996
  FFF26631  39D8F7            bsr.w   sub_FFF25E09  ; XREF OUT: 0xFFF25E09:sub_FFF25E09
loc_FFF26634:
  ; XREF IN: 0xFFF2661D(Code_Near_Jump)
  FFF26634  FB2257B20000      mov.l   #byte_B257, r2  ; XREF OUT: 0x0000B257:byte_B257
  FFF2663A  6601              mov.l   #0, r1
  FFF2663C  39E3E9            bsr.w   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
loc_FFF2663F:
  ; XREF IN: 0xFFF26562(Code_Near_Jump)
  FFF2663F  F497              btst    #7, [r9].b
  FFF26641  2142              bne.b   loc_FFF26683  ; XREF OUT: 0xFFF26683:loc_FFF26683
  FFF26643  EF81              mov.l   r8, r1
  FFF26645  3967EF            bsr.w   sub_FFF255AC  ; XREF OUT: 0xFFF255AC:sub_FFF255AC
  FFF26648  EF81              mov.l   r8, r1
  FFF2664A  3960F0            bsr.w   sub_FFF256AA  ; XREF OUT: 0xFFF256AA:sub_FFF256AA
  FFF2664D  EF81              mov.l   r8, r1
  FFF2664F  39C2F3            bsr.w   sub_FFF25A11  ; XREF OUT: 0xFFF25A11:sub_FFF25A11
  FFF26652  EF81              mov.l   r8, r1
  FFF26654  EFA2              mov.l   r10, r2
  FFF26656  3952F4            bsr.w   sub_FFF25AA8  ; XREF OUT: 0xFFF25AA8:sub_FFF25AA8
  FFF26659  EF81              mov.l   r8, r1
  FFF2665B  3961F3            bsr.w   sub_FFF259BC  ; XREF OUT: 0xFFF259BC:sub_FFF259BC
  FFF2665E  EF81              mov.l   r8, r1
  FFF26660  39EEF4            bsr.w   sub_FFF25B4E  ; XREF OUT: 0xFFF25B4E:sub_FFF25B4E
  FFF26663  EF81              mov.l   r8, r1
  FFF26665  3917F8            bsr.w   sub_FFF25E7C  ; XREF OUT: 0xFFF25E7C:sub_FFF25E7C
  FFF26668  EF81              mov.l   r8, r1
  FFF2666A  39ADF5            bsr.w   sub_FFF25C17  ; XREF OUT: 0xFFF25C17:sub_FFF25C17
  FFF2666D  EF81              mov.l   r8, r1
  FFF2666F  399DF6            bsr.w   sub_FFF25D0C  ; XREF OUT: 0xFFF25D0C:sub_FFF25D0C
  FFF26672  EF81              mov.l   r8, r1
  FFF26674  39F8F6            bsr.w   sub_FFF25D6C  ; XREF OUT: 0xFFF25D6C:sub_FFF25D6C
  FFF26677  EF81              mov.l   r8, r1
  FFF26679  EFA2              mov.l   r10, r2
  FFF2667B  3988F2            bsr.w   sub_FFF25903  ; XREF OUT: 0xFFF25903:sub_FFF25903
  FFF2667E  EF81              mov.l   r8, r1
  FFF26680  392EF7            bsr.w   sub_FFF25DAE  ; XREF OUT: 0xFFF25DAE:sub_FFF25DAE
loc_FFF26683:
  ; XREF IN: 0xFFF26641(Code_Near_Jump)
  FFF26683  EF81              mov.l   r8, r1
  FFF26685  3961F7            bsr.w   sub_FFF25DE6  ; XREF OUT: 0xFFF25DE6:sub_FFF25DE6
  FFF26688  EF81              mov.l   r8, r1
  FFF2668A  3987F8            bsr.w   sub_FFF25F11  ; XREF OUT: 0xFFF25F11:sub_FFF25F11
  FFF2668D  EF81              mov.l   r8, r1
  FFF2668F  39F9F8            bsr.w   sub_FFF25F88  ; XREF OUT: 0xFFF25F88:sub_FFF25F88
  FFF26692  EF81              mov.l   r8, r1
  FFF26694  393FFA            bsr.w   sub_FFF260D3  ; XREF OUT: 0xFFF260D3:sub_FFF260D3
  FFF26697  EF81              mov.l   r8, r1
  FFF26699  3977FE            bsr.w   sub_FFF26510  ; XREF OUT: 0xFFF26510:sub_FFF26510
  FFF2669C  EF81              mov.l   r8, r1
  FFF2669E  394CF3            bsr.w   sub_FFF259EA  ; XREF OUT: 0xFFF259EA:sub_FFF259EA
  FFF266A1  EF81              mov.l   r8, r1
  FFF266A3  39ACF3            bsr.w   sub_FFF25A4F  ; XREF OUT: 0xFFF25A4F:sub_FFF25A4F
  FFF266A6  EF81              mov.l   r8, r1
  FFF266A8  6F6A              popm    r6-r10
  FFF266AA  384DF9            bra.w   loc_FFF25FF7  ; XREF OUT: 0xFFF25FF7:loc_FFF25FF7
; --- Chunk 0xFFF25FF7..0xFFF260C0 ---
loc_FFF25FF7:
  ; XREF IN: 0xFFF266AA(Code_Near_Jump)
  FFF25FF7  6E6A              pushm   r6-r10
  FFF25FF9  6608              mov.l   #0, r8
  FFF25FFB  FB425EA80000      mov.l   #byte_A85E, r4  ; XREF OUT: 0x0000A85E:byte_A85E
  FFF26001  EF1A              mov.l   r1, r10
  FFF26003  EF86              mov.l   r8, r6
  FFF26005  EF89              mov.l   r8, r9
  FFF26007  F447              btst    #7, [r4].b
  FFF26009  202E              beq.b   loc_FFF26037  ; XREF OUT: 0xFFF26037:loc_FFF26037
  FFF2600B  F446              btst    #6, [r4].b
  FFF2600D  FCDB52            scgeu.l r5
  FFF26010  715300            add     #0, r5, r3
  FFF26013  1D                bne.s   loc_FFF26018  ; XREF OUT: 0xFFF26018:loc_FFF26018
  FFF26014  F445              btst    #5, [r4].b
  FFF26016  2021              beq.b   loc_FFF26037  ; XREF OUT: 0xFFF26037:loc_FFF26037
loc_FFF26018:
  ; XREF IN: 0xFFF26013(Code_Near_Jump)
  FFF26018  FB22D8C20000      mov.l   #byte_C2D8, r2  ; XREF OUT: 0x0000C2D8:byte_C2D8
  FFF2601E  592539            movu.b  39h[r2], r5
  FFF26021  6105              cmp     #0, r5
  FFF26023  2014              beq.b   loc_FFF26037  ; XREF OUT: 0xFFF26037:loc_FFF26037
  FFF26025  FB525BA80000      mov.l   #byte_A85B, r5  ; XREF OUT: 0x0000A85B:byte_A85B
  FFF2602B  6618              mov.l   #1, r8
  FFF2602D  5856              movu.b  [r5], r6
  FFF2602F  6103              cmp     #0, r3
  FFF26031  1E                bne.s   loc_FFF26037  ; XREF OUT: 0xFFF26037:loc_FFF26037
  FFF26032  F445              btst    #5, [r4].b
  FFF26034  13                beq.s   loc_FFF26037  ; XREF OUT: 0xFFF26037:loc_FFF26037
  FFF26035  6619              mov.l   #1, r9
loc_FFF26037:
  ; XREF IN: 0xFFF26009(Code_Near_Jump), 0xFFF26016(Code_Near_Jump), 0xFFF26023(Code_Near_Jump), 0xFFF26031(Code_Near_Jump), 0xFFF26034(Code_Near_Jump)
  FFF26037  05192804          bsr.a   sub_FFF68850  ; XREF OUT: 0xFFF68850:sub_FFF68850
  FFF2603B  EF17              mov.l   r1, r7
  FFF2603D  6101              cmp     #0, r1
  FFF2603F  2042              beq.b   loc_FFF26081  ; XREF OUT: 0xFFF26081:loc_FFF26081
  FFF26041  FB22D8C20000      mov.l   #byte_C2D8, r2  ; XREF OUT: 0x0000C2D8:byte_C2D8
  FFF26047  592538            movu.b  38h[r2], r5
  FFF2604A  6105              cmp     #0, r5
  FFF2604C  210F              bne.b   loc_FFF2605B  ; XREF OUT: 0xFFF2605B:loc_FFF2605B
  FFF2604E  5825              movu.b  [r2], r5
  FFF26050  755516            cmp     #16h, r5
  FFF26053  10                beq.s   loc_FFF2605B  ; XREF OUT: 0xFFF2605B:loc_FFF2605B
  FFF26054  B02D              movu.b  1[r2], r5
  FFF26056  755516            cmp     #16h, r5
  FFF26059  2128              bne.b   loc_FFF26081  ; XREF OUT: 0xFFF26081:loc_FFF26081
loc_FFF2605B:
  ; XREF IN: 0xFFF2604C(Code_Near_Jump), 0xFFF26053(Code_Near_Jump)
  FFF2605B  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF26061  B059              movu.b  1[r5], r1
  FFF26063  64F1              and     #0Fh, r1
  FFF26065  6108              cmp     #0, r8
  FFF26067  11                beq.s   loc_FFF26070  ; XREF OUT: 0xFFF26070:loc_FFF26070
  FFF26068  051184FE          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF2606C  6111              cmp     #1, r1
  FFF2606E  2013              beq.b   loc_FFF26081  ; XREF OUT: 0xFFF26081:loc_FFF26081
loc_FFF26070:
  ; XREF IN: 0xFFF26067(Code_Near_Jump)
  FFF26070  FB42461C0100      mov.l   #byte_11C46, r4  ; XREF OUT: 0x00011C46:byte_11C46
  FFF26076  5846              movu.b  [r4], r6
  FFF26078  6608              mov.l   #0, r8
  FFF2607A  6216              add     #1, r6
  FFF2607C  6127              cmp     #2, r7
  FFF2607E  17                beq.s   loc_FFF26085  ; XREF OUT: 0xFFF26085:loc_FFF26085
  FFF2607F  2E11              bra.b   loc_FFF26090  ; XREF OUT: 0xFFF26090:loc_FFF26090
loc_FFF26081:
  ; XREF IN: 0xFFF2603F(Code_Near_Jump), 0xFFF26059(Code_Near_Jump), 0xFFF2606E(Code_Near_Jump)
  FFF26081  6109              cmp     #0, r9
  FFF26083  200D              beq.b   loc_FFF26090  ; XREF OUT: 0xFFF26090:loc_FFF26090
loc_FFF26085:
  ; XREF IN: 0xFFF2607E(Code_Near_Jump)
  FFF26085  FB52F9AE0000      mov.l   #byte_AEF9, r5  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF2608B  F457              btst    #7, [r5].b
  FFF2608D  1B                bne.s   loc_FFF26090  ; XREF OUT: 0xFFF26090:loc_FFF26090
  FFF2608E  6606              mov.l   #0, r6
loc_FFF26090:
  ; XREF IN: 0xFFF2607F(Code_Near_Jump), 0xFFF26083(Code_Near_Jump), 0xFFF2608D(Code_Near_Jump)
  FFF26090  5BAA              movu.b  r10, r10
  FFF26092  610A              cmp     #0, r10
  FFF26094  17                beq.s   loc_FFF2609B  ; XREF OUT: 0xFFF2609B:loc_FFF2609B
  FFF26095  6108              cmp     #0, r8
  FFF26097  200E              beq.b   loc_FFF260A5  ; XREF OUT: 0xFFF260A5:loc_FFF260A5
  FFF26099  2E24              bra.b   loc_FFF260BD  ; XREF OUT: 0xFFF260BD:loc_FFF260BD
loc_FFF2609B:
  ; XREF IN: 0xFFF26094(Code_Near_Jump)
  FFF2609B  5B66              movu.b  r6, r6
  FFF2609D  6106              cmp     #0, r6
  FFF2609F  16                beq.s   loc_FFF260A5  ; XREF OUT: 0xFFF260A5:loc_FFF260A5
  FFF260A0  6108              cmp     #0, r8
  FFF260A2  1B                bne.s   loc_FFF260A5  ; XREF OUT: 0xFFF260A5:loc_FFF260A5
  FFF260A3  6246              add     #4, r6
loc_FFF260A5:
  ; XREF IN: 0xFFF26097(Code_Near_Jump), 0xFFF2609F(Code_Near_Jump), 0xFFF260A2(Code_Near_Jump)
  FFF260A5  FB32F0B10000      mov.l   #byte_B1F0, r3  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF260AB  593528            movu.b  28h[r3], r5
  FFF260AE  75261F            and     #1Fh, r6
  FFF260B1  7625E000          and     #0E0h, r5
  FFF260B5  5765              or      r6, r5
  FFF260B7  C73528            mov.b   r5, 28h[r3]
  FFF260BA  3F6A05            rtsd    #14h, r6-r10
loc_FFF260BD:
  ; XREF IN: 0xFFF26099(Code_Near_Jump)
  FFF260BD  3F6A05            rtsd    #14h, r6-r10
