; ============================================================================
; Function: sub_FFF28066
; Address:  0xFFF28066 - 0xFFF2811C (size=182 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF36DC8 (sub_FFF36DC8) [Code_Near_Call]
;   -> 0xFFF4382A (sub_FFF4382A) [Code_Near_Call]
;   -> 0xFFF3AEC4 (sub_FFF3AEC4) [Code_Near_Call]
; ============================================================================

sub_FFF28066:
  ; XREF IN: 0xFFF849AC(Data_Offset)
  FFF28066  6E68              pushm   r6-r8
  FFF28068  FB72AC080000      mov.l   #byte_8AC, r7  ; XREF OUT: 0x000008AC:byte_8AC
  FFF2806E  FB82A2B20000      mov.l   #byte_B2A2, r8  ; XREF OUT: 0x0000B2A2:byte_B2A2
  FFF28074  C078              mov.b   [r7], [r8]
  FFF28076  FB62A4B20000      mov.l   #byte_B2A4, r6  ; XREF OUT: 0x0000B2A4:byte_B2A4
  FFF2807C  F86500            mov.w   #0, [r6]
  FFF2807F  0557ED00          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF28083  6101              cmp     #0, r1
  FFF28085  200F              beq.b   loc_FFF28094  ; XREF OUT: 0xFFF28094:loc_FFF28094
  FFF28087  0541ED00          bsr.a   sub_FFF36DC8  ; XREF OUT: 0xFFF36DC8:sub_FFF36DC8
  FFF2808B  6121              cmp     #2, r1
  FFF2808D  1F                bne.s   loc_FFF28094  ; XREF OUT: 0xFFF28094:loc_FFF28094
  FFF2808E  F9840100          mov.b   #0, 1[r8]
  FFF28092  2E5B              bra.b   loc_FFF280ED  ; XREF OUT: 0xFFF280ED:loc_FFF280ED
loc_FFF28094:
  ; XREF IN: 0xFFF28085(Code_Near_Jump), 0xFFF2808D(Code_Near_Jump)
  FFF28094  6611              mov.l   #1, r1
  FFF28096  0594B701          bsr.a   sub_FFF4382A  ; XREF OUT: 0xFFF4382A:sub_FFF4382A
  FFF2809A  6101              cmp     #0, r1
  FFF2809C  200D              beq.b   loc_FFF280A9  ; XREF OUT: 0xFFF280A9:loc_FFF280A9
  FFF2809E  5875              movu.b  [r7], r5
  FFF280A0  6105              cmp     #0, r5
  FFF280A2  17                beq.s   loc_FFF280A9  ; XREF OUT: 0xFFF280A9:loc_FFF280A9
  FFF280A3  B0FC              movu.b  3[r7], r4
  FFF280A5  6214              add     #1, r4
  FFF280A7  2E43              bra.b   loc_FFF280EA  ; XREF OUT: 0xFFF280EA:loc_FFF280EA
loc_FFF280A9:
  ; XREF IN: 0xFFF2809C(Code_Near_Jump), 0xFFF280A2(Code_Near_Jump)
  FFF280A9  59754D            movu.b  4Dh[r7], r5
  FFF280AC  6105              cmp     #0, r5
  FFF280AE  17                beq.s   loc_FFF280B5  ; XREF OUT: 0xFFF280B5:loc_FFF280B5
  FFF280AF  B0FC              movu.b  3[r7], r4
  FFF280B1  6214              add     #1, r4
  FFF280B3  2E37              bra.b   loc_FFF280EA  ; XREF OUT: 0xFFF280EA:loc_FFF280EA
loc_FFF280B5:
  ; XREF IN: 0xFFF280AE(Code_Near_Jump)
  FFF280B5  050F2E01          bsr.a   sub_FFF3AEC4  ; XREF OUT: 0xFFF3AEC4:sub_FFF3AEC4
  FFF280B9  EF14              mov.l   r1, r4
  FFF280BB  7551FF            cmp     #-1, r1
  FFF280BE  1E                bne.s   loc_FFF280C4  ; XREF OUT: 0xFFF280C4:loc_FFF280C4
  FFF280BF  75441F            mov.l   #1Fh, r4
  FFF280C2  2E28              bra.b   loc_FFF280EA  ; XREF OUT: 0xFFF280EA:loc_FFF280EA
loc_FFF280C4:
  ; XREF IN: 0xFFF280BE(Code_Near_Jump)
  FFF280C4  6101              cmp     #0, r1
  FFF280C6  2111              bne.b   loc_FFF280D7  ; XREF OUT: 0xFFF280D7:loc_FFF280D7
  FFF280C8  FB52F9AE0000      mov.l   #byte_AEF9, r5  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF280CE  F457              btst    #7, [r5].b
  FFF280D0  201A              beq.b   loc_FFF280EA  ; XREF OUT: 0xFFF280EA:loc_FFF280EA
  FFF280D2  F86401            mov.b   #1, [r6]
  FFF280D5  2E15              bra.b   loc_FFF280EA  ; XREF OUT: 0xFFF280EA:loc_FFF280EA
loc_FFF280D7:
  ; XREF IN: 0xFFF280C6(Code_Near_Jump)
  FFF280D7  75513E            cmp     #3Eh, r1 ; '>'
  FFF280DA  2110              bne.b   loc_FFF280EA  ; XREF OUT: 0xFFF280EA:loc_FFF280EA
  FFF280DC  FB52F9AE0000      mov.l   #byte_AEF9, r5  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF280E2  6604              mov.l   #0, r4
  FFF280E4  F457              btst    #7, [r5].b
  FFF280E6  14                beq.s   loc_FFF280EA  ; XREF OUT: 0xFFF280EA:loc_FFF280EA
  FFF280E7  3C6101            mov.b   #1, 1[r6]
loc_FFF280EA:
  ; XREF IN: 0xFFF280A7(Code_Near_Jump), 0xFFF280B3(Code_Near_Jump), 0xFFF280C2(Code_Near_Jump), 0xFFF280D0(Code_Near_Jump), 0xFFF280D5(Code_Near_Jump), 0xFFF280DA(Code_Near_Jump), 0xFFF280E6(Code_Near_Jump)
  FFF280EA  C78401            mov.b   r4, 1[r8]
loc_FFF280ED:
  ; XREF IN: 0xFFF28092(Code_Near_Jump)
  FFF280ED  FB12AAB20000      mov.l   #byte_B2AA, r1  ; XREF OUT: 0x0000B2AA:byte_B2AA
  FFF280F3  FB22BC080000      mov.l   #byte_8BC, r2  ; XREF OUT: 0x000008BC:byte_8BC
  FFF280F9  75433D            mov.l   #3Dh, r3 ; '='
  FFF280FC  7F8F              smovf
  FFF280FE  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF28104  595230            movu.b  30h[r5], r2
  FFF28107  FB422EBBF9FF      mov.l   #unk_FFF9BB2E, r4  ; XREF OUT: 0xFFF9BB2E:unk_FFF9BB2E
  FFF2810D  6C22              shll    #2, r2
  FFF2810F  FB32A6B20000      mov.l   #byte_B2A6, r3  ; XREF OUT: 0x0000B2A6:byte_B2A6
  FFF28115  4B24              add     r2, r4
  FFF28117  E043              mov.l   [r4], [r3]
  FFF28119  3F6803            rtsd    #0Ch, r6-r8
