; ============================================================================
; Function: sub_FFF35D6D
; Address:  0xFFF35D6D - 0xFFF35D9B (size=362 bytes, chunks=2)
; Callers (5):
;   <- 0xFFF1BE0A (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1CE2E (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF28DA1 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F1E (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF29083 (sub_FFF28FBC) [Code_Near_Call]
; Callees (14):
;   -> 0xFFF364CE (sub_FFF364CE) [Code_Near_Call]
;   -> 0xFFF35F84 (sub_FFF35F84) [Code_Near_Call]
;   -> 0xFFF35D9B (sub_FFF35D9B) [Code_Near_Call]
;   -> 0xFFF35F20 (sub_FFF35F20) [Code_Near_Call]
;   -> 0xFFF36059 (sub_FFF36059) [Code_Near_Call]
;   -> 0xFFF36083 (sub_FFF36083) [Code_Near_Call]
;   -> 0xFFF3609B (sub_FFF3609B) [Code_Near_Call]
;   -> 0xFFF360BE (sub_FFF360BE) [Code_Near_Call]
;   -> 0xFFF36100 (sub_FFF36100) [Code_Near_Call]
;   -> 0xFFF36295 (sub_FFF36295) [Code_Near_Call]
;   -> 0xFFF43A28 (sub_FFF43A28) [Code_Near_Call]
;   -> 0xFFF3AF6F (sub_FFF3AF6F) [Code_Near_Call]
;   -> 0xFFF1AB13 (sub_FFF1AB13) [Code_Near_Call]
;   -> 0xFFF365A3 (sub_FFF365A3) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF35D6D..0xFFF35D9B ---
sub_FFF35D6D:
  ; XREF IN: 0xFFF1BE0A(Code_Near_Call), 0xFFF1CE2E(Code_Near_Call), 0xFFF28DA1(Code_Near_Call), 0xFFF28F1E(Code_Near_Call), 0xFFF29083(Code_Near_Call)
  FFF35D6D  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF35D73  F457              btst    #7, [r5].b
  FFF35D75  2025              beq.b   loc_FFF35D9A  ; XREF OUT: 0xFFF35D9A:loc_FFF35D9A
  FFF35D77  F05F              bclr    #7, [r5].b
  FFF35D79  395507            bsr.w   sub_FFF364CE  ; XREF OUT: 0xFFF364CE:sub_FFF364CE
  FFF35D7C  390802            bsr.w   sub_FFF35F84  ; XREF OUT: 0xFFF35F84:sub_FFF35F84
  FFF35D7F  391C00            bsr.w   sub_FFF35D9B  ; XREF OUT: 0xFFF35D9B:sub_FFF35D9B
  FFF35D82  399E01            bsr.w   sub_FFF35F20  ; XREF OUT: 0xFFF35F20:sub_FFF35F20
  FFF35D85  39D402            bsr.w   sub_FFF36059  ; XREF OUT: 0xFFF36059:sub_FFF36059
  FFF35D88  39FB02            bsr.w   sub_FFF36083  ; XREF OUT: 0xFFF36083:sub_FFF36083
  FFF35D8B  391003            bsr.w   sub_FFF3609B  ; XREF OUT: 0xFFF3609B:sub_FFF3609B
  FFF35D8E  393003            bsr.w   sub_FFF360BE  ; XREF OUT: 0xFFF360BE:sub_FFF360BE
  FFF35D91  396F03            bsr.w   sub_FFF36100  ; XREF OUT: 0xFFF36100:sub_FFF36100
  FFF35D94  390105            bsr.w   sub_FFF36295  ; XREF OUT: 0xFFF36295:sub_FFF36295
  FFF35D97  38C203            bra.w   loc_FFF36159  ; XREF OUT: 0xFFF36159:loc_FFF36159
loc_FFF35D9A:
  ; XREF IN: 0xFFF35D75(Code_Near_Jump)
  FFF35D9A  02                rts
; --- Chunk 0xFFF36159..0xFFF36295 ---
loc_FFF36159:
  ; XREF IN: 0xFFF35D97(Code_Near_Jump)
  FFF36159  6E6C              pushm   r6-r12
  FFF3615B  6080              sub     #8, sp
  FFF3615D  05CBD800          bsr.a   sub_FFF43A28  ; XREF OUT: 0xFFF43A28:sub_FFF43A28
  FFF36161  FB424C080000      mov.l   #byte_84C, r4  ; XREF OUT: 0x0000084C:byte_84C
  FFF36167  EF16              mov.l   r1, r6
  FFF36169  EC41              mov.l   [r4], r1
  FFF3616B  FB42AC080000      mov.l   #byte_8AC, r4  ; XREF OUT: 0x000008AC:byte_8AC
  FFF36171  59454D            movu.b  4Dh[r4], r5
  FFF36174  6607              mov.l   #0, r7
  FFF36176  6105              cmp     #0, r5
  FFF36178  15                beq.s   loc_FFF3617D  ; XREF OUT: 0xFFF3617D:loc_FFF3617D
  FFF36179  05F64D00          bsr.a   sub_FFF3AF6F  ; XREF OUT: 0xFFF3AF6F:sub_FFF3AF6F
loc_FFF3617D:
  ; XREF IN: 0xFFF36178(Code_Near_Jump)
  FFF3617D  6609              mov.l   #0, r9
  FFF3617F  755617            cmp     #17h, r6
  FFF36182  2918              blt.b   loc_FFF3619A  ; XREF OUT: 0xFFF3619A:loc_FFF3619A
  FFF36184  FD9019            shlr    #10h, r1, r9
  FFF36187  6637              mov.l   #3, r7
  FFF36189  75561C            cmp     #1Ch, r6
  FFF3618C  280E              bge.b   loc_FFF3619A  ; XREF OUT: 0xFFF3619A:loc_FFF3619A
  FFF3618E  6627              mov.l   #2, r7
  FFF36190  74013F62B007      cmp     #7B0623Fh, r1
  FFF36196  2404              bgtu.b  loc_FFF3619A  ; XREF OUT: 0xFFF3619A:loc_FFF3619A
  FFF36198  6617              mov.l   #1, r7
loc_FFF3619A:
  ; XREF IN: 0xFFF36182(Code_Near_Jump), 0xFFF3618C(Code_Near_Jump), 0xFFF36196(Code_Near_Jump)
  FFF3619A  FBA250340000      mov.l   #byte_3450, r10  ; XREF OUT: 0x00003450:byte_3450
  FFF361A0  FB52B7D50000      mov.l   #byte_D5B7, r5  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF361A6  59A304            movu.b  4[r10], r3
  FFF361A9  585F              movu.b  [r5], r15
  FFF361AB  EF38              mov.l   r3, r8
  FFF361AD  59A605            movu.b  5[r10], r6
  FFF361B0  611F              cmp     #1, r15
  FFF361B2  210F              bne.b   loc_FFF361C1  ; XREF OUT: 0xFFF361C1:loc_FFF361C1
  FFF361B4  FB42F5880000      mov.l   #byte_88F5, r4  ; XREF OUT: 0x000088F5:byte_88F5
  FFF361BA  5845              movu.b  [r4], r5
  FFF361BC  6105              cmp     #0, r5
  FFF361BE  3BB700            bne.w   loc_FFF36275  ; XREF OUT: 0xFFF36275:loc_FFF36275
loc_FFF361C1:
  ; XREF IN: 0xFFF361B2(Code_Near_Jump)
  FFF361C1  5F99              movu.w  r9, r9
  FFF361C3  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF361C9  FBC25E340000      mov.l   #byte_345E, r12  ; XREF OUT: 0x0000345E:byte_345E
  FFF361CF  F457              btst    #7, [r5].b
  FFF361D1  FCDB52            scgeu.l r5
  FFF361D4  06C4C9            cmp     [r12].uw, r9
  FFF361D7  211B              bne.b   loc_FFF361F2  ; XREF OUT: 0xFFF361F2:loc_FFF361F2
  FFF361D9  FB4260340000      mov.l   #byte_3460, r4  ; XREF OUT: 0x00003460:byte_3460
  FFF361DF  06C445            cmp     [r4].uw, r5
  FFF361E2  2110              bne.b   loc_FFF361F2  ; XREF OUT: 0xFFF361F2:loc_FFF361F2
  FFF361E4  FBB2CDB10000      mov.l   #byte_B1CD, r11  ; XREF OUT: 0x0000B1CD:byte_B1CD
  FFF361EA  44B7              cmp     [r11], r7
  FFF361EC  1E                bne.s   loc_FFF361F2  ; XREF OUT: 0xFFF361F2:loc_FFF361F2
  FFF361ED  611F              cmp     #1, r15
  FFF361EF  3B8A00            bne.w   loc_FFF36279  ; XREF OUT: 0xFFF36279:loc_FFF36279
loc_FFF361F2:
  ; XREF IN: 0xFFF361D7(Code_Near_Jump), 0xFFF361E2(Code_Near_Jump), 0xFFF361EC(Code_Near_Jump)
  FFF361F2  FB4260340000      mov.l   #byte_3460, r4  ; XREF OUT: 0x00003460:byte_3460
  FFF361F8  FBB2CDB10000      mov.l   #byte_B1CD, r11  ; XREF OUT: 0x0000B1CD:byte_B1CD
  FFF361FE  D345              mov.w   r5, [r4]
  FFF36200  C3B7              mov.b   r7, [r11]
  FFF36202  D3C9              mov.w   r9, [r12]
  FFF36204  6109              cmp     #0, r9
  FFF36206  206F              beq.b   loc_FFF36275  ; XREF OUT: 0xFFF36275:loc_FFF36275
  FFF36208  6105              cmp     #0, r5
  FFF3620A  216B              bne.b   loc_FFF36275  ; XREF OUT: 0xFFF36275:loc_FFF36275
  FFF3620C  7174FF            add     #-1, r7, r4
  FFF3620F  6364              mul     #6, r4
  FFF36211  FB620ED50000      mov.l   #byte_D50E, r6  ; XREF OUT: 0x0000D50E:byte_D50E
  FFF36217  4B46              add     r4, r6
  FFF36219  5865              movu.b  [r6], r5
  FFF3621B  FB7260CCF8FF      mov.l   #unk_FFF8CC60, r7  ; XREF OUT: 0xFFF8CC60:unk_FFF8CC60
  FFF36221  D305              mov.w   r5, 24h+var_24[sp]
  FFF36223  B06D              movu.b  1[r6], r5
  FFF36225  660F              mov.l   #0, r15
  FFF36227  900D              mov.w   r5, 24h+var_22[sp]
  FFF36229  B0E5              movu.b  2[r6], r5
  FFF3622B  4B47              add     r4, r7
  FFF3622D  9085              mov.w   r5, 24h+var_20[sp]
  FFF3622F  7EAF              push.l  r15
  FFF36231  7EAF              push.l  r15
  FFF36233  710308            add     #2Ch+var_24, sp, r3
  FFF36236  EF72              mov.l   r7, r2
  FFF36238  6634              mov.l   #3, r4
  FFF3623A  EF91              mov.l   r9, r1
  FFF3623C  05D748FE          bsr.a   sub_FFF1AB13  ; XREF OUT: 0xFFF1AB13:sub_FFF1AB13
  FFF36240  6280              add     #8, sp
  FFF36242  B0ED              movu.b  3[r6], r5
  FFF36244  FD7851FF00        min     #0FFh, r1
  FFF36249  D305              mov.w   r5, 24h+var_24[sp]
  FFF3624B  B165              movu.b  4[r6], r5
  FFF3624D  660F              mov.l   #0, r15
  FFF3624F  900D              mov.w   r5, 24h+var_22[sp]
  FFF36251  B16D              movu.b  5[r6], r5
  FFF36253  EF18              mov.l   r1, r8
  FFF36255  9085              mov.w   r5, 24h+var_20[sp]
  FFF36257  7EAF              push.l  r15
  FFF36259  7EAF              push.l  r15
  FFF3625B  710308            add     #2Ch+var_24, sp, r3
  FFF3625E  EF72              mov.l   r7, r2
  FFF36260  6634              mov.l   #3, r4
  FFF36262  EF91              mov.l   r9, r1
  FFF36264  05AF48FE          bsr.a   sub_FFF1AB13  ; XREF OUT: 0xFFF1AB13:sub_FFF1AB13
  FFF36268  6280              add     #8, sp
  FFF3626A  FD7851FF00        min     #0FFh, r1
  FFF3626F  EF16              mov.l   r1, r6
  FFF36271  59A304            movu.b  4[r10], r3
  FFF36274  0D                bra.s   loc_FFF36279  ; XREF OUT: 0xFFF36279:loc_FFF36279
loc_FFF36275:
  ; XREF IN: 0xFFF361BE(Code_Near_Jump), 0xFFF36206(Code_Near_Jump), 0xFFF3620A(Code_Near_Jump)
  FFF36275  6608              mov.l   #0, r8
  FFF36277  EF86              mov.l   r8, r6
loc_FFF36279:
  ; XREF IN: 0xFFF361EF(Code_Near_Jump), 0xFFF36274(Code_Near_Jump)
  FFF36279  5F88              movu.w  r8, r8
  FFF3627B  4738              cmp     r3, r8
  FFF3627D  10                beq.s   loc_FFF36285  ; XREF OUT: 0xFFF36285:loc_FFF36285
  FFF3627E  6641              mov.l   #4, r1
  FFF36280  5B82              movu.b  r8, r2
  FFF36282  392103            bsr.w   sub_FFF365A3  ; XREF OUT: 0xFFF365A3:sub_FFF365A3
loc_FFF36285:
  ; XREF IN: 0xFFF3627D(Code_Near_Jump)
  FFF36285  5F66              movu.w  r6, r6
  FFF36287  45A605            cmp     5[r10], r6
  FFF3628A  10                beq.s   loc_FFF36292  ; XREF OUT: 0xFFF36292:loc_FFF36292
  FFF3628B  6651              mov.l   #5, r1
  FFF3628D  5B62              movu.b  r6, r2
  FFF3628F  391403            bsr.w   sub_FFF365A3  ; XREF OUT: 0xFFF365A3:sub_FFF365A3
loc_FFF36292:
  ; XREF IN: 0xFFF3628A(Code_Near_Jump)
  FFF36292  3F6C09            rtsd    #24h, r6-r12 ; '$'
