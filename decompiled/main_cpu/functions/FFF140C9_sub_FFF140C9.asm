; ============================================================================
; Function: sub_FFF140C9
; Address:  0xFFF140C9 - 0xFFF14194 (size=203 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28D0F (sub_FFF28C7C) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF0E697 (sub_FFF0E697) [Code_Near_Call]
;   -> 0xFFF140A9 (sub_FFF140A9) [Code_Near_Jump]
; ============================================================================

sub_FFF140C9:
  ; XREF IN: 0xFFF28D0F(Code_Near_Call)
  FFF140C9  FB52988D0000      mov.l   #byte_8D98, r5  ; XREF OUT: 0x00008D98:byte_8D98
  FFF140CF  F457              btst    #7, [r5].b
  FFF140D1  16                beq.s   loc_FFF140D7  ; XREF OUT: 0xFFF140D7:loc_FFF140D7
  FFF140D2  F456              btst    #6, [r5].b
  FFF140D4  13                beq.s   loc_FFF140D7  ; XREF OUT: 0xFFF140D7:loc_FFF140D7
  FFF140D5  2E03              bra.b   loc_FFF140D8  ; XREF OUT: 0xFFF140D8:loc_FFF140D8
loc_FFF140D7:
  ; XREF IN: 0xFFF140D1(Code_Near_Jump), 0xFFF140D4(Code_Near_Jump)
  FFF140D7  02                rts
loc_FFF140D8:
  ; XREF IN: 0xFFF140D5(Code_Near_Jump)
  FFF140D8  05BFA5FF          bsr.a   sub_FFF0E697  ; XREF OUT: 0xFFF0E697:sub_FFF0E697
  FFF140DC  6111              cmp     #1, r1
  FFF140DE  3AB200            beq.w   loc_FFF14190  ; XREF OUT: 0xFFF14190:loc_FFF14190
  FFF140E1  FB52B18D0000      mov.l   #byte_8DB1, r5  ; XREF OUT: 0x00008DB1:byte_8DB1
  FFF140E7  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF140ED  B05A              movu.b  1[r5], r2
  FFF140EF  B3CB              movu.b  0Fh[r4], r3
  FFF140F1  64F2              and     #0Fh, r2
  FFF140F3  64F3              and     #0Fh, r3
  FFF140F5  4732              cmp     r3, r2
  FFF140F7  3B9900            bne.w   loc_FFF14190  ; XREF OUT: 0xFFF14190:loc_FFF14190
  FFF140FA  F55702            btst    #7, 2[r5].b
  FFF140FD  FCDB52            scgeu.l r5
  FFF14100  EF53              mov.l   r5, r3
  FFF14102  F54710            btst    #7, 10h[r4].b
  FFF14105  FCDB52            scgeu.l r5
  FFF14108  4753              cmp     r5, r3
  FFF1410A  3B8600            bne.w   loc_FFF14190  ; XREF OUT: 0xFFF14190:loc_FFF14190
  FFF1410D  FB322BDA0000      mov.l   #byte_DA2B, r3  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF14113  B4B4              movu.b  12h[r3], r4
  FFF14115  FB12C82C0000      mov.l   #byte_2CC8, r1  ; XREF OUT: 0x00002CC8:byte_2CC8
  FFF1411B  06C414            cmp     [r1].uw, r4
  FFF1411E  2975              blt.b   loc_FFF14193  ; XREF OUT: 0xFFF14193:loc_FFF14193
  FFF14120  FB52988D0000      mov.l   #byte_8D98, r5  ; XREF OUT: 0x00008D98:byte_8D98
  FFF14126  FCF45F            bnot    #5, [r5].b
  FFF14129  3CB200            mov.b   #0, 12h[r3]
  FFF1412C  FB32968D0000      mov.l   #byte_8D96, r3  ; XREF OUT: 0x00008D96:byte_8D96
  FFF14132  5834              movu.b  [r3], r4
  FFF14134  FB22958D0000      mov.l   #byte_8D95, r2  ; XREF OUT: 0x00008D95:byte_8D95
  FFF1413A  F455              btst    #5, [r5].b
  FFF1413C  212A              bne.b   loc_FFF14166  ; XREF OUT: 0xFFF14166:loc_FFF14166
  FFF1413E  5825              movu.b  [r2], r5
  FFF14140  6215              add     #1, r5
  FFF14142  C325              mov.b   r5, [r2]
  FFF14144  FB222C050000      mov.l   #byte_52C, r2  ; XREF OUT: 0x0000052C:byte_52C
  FFF1414A  EC23              mov.l   [r2], r3
  FFF1414C  5B55              movu.b  r5, r5
  FFF1414E  6213              add     #1, r3
  FFF14150  E323              mov.l   r3, [r2]
  FFF14152  4745              cmp     r4, r5
  FFF14154  11                beq.s   loc_FFF1415D  ; XREF OUT: 0xFFF1415D:loc_FFF1415D
  FFF14155  FB42978D0000      mov.l   #byte_8D97, r4  ; XREF OUT: 0x00008D97:byte_8D97
  FFF1415B  C034              mov.b   [r3], [r4]
loc_FFF1415D:
  ; XREF IN: 0xFFF14154(Code_Near_Jump)
  FFF1415D  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF14163  F054              bset    #4, [r5].b
  FFF14165  0D                bra.s   loc_FFF1416A  ; XREF OUT: 0xFFF1416A:loc_FFF1416A
loc_FFF14166:
  ; XREF IN: 0xFFF1413C(Code_Near_Jump)
  FFF14166  4424              cmp     [r2], r4
  FFF14168  2020              beq.b   loc_FFF14188  ; XREF OUT: 0xFFF14188:loc_FFF14188
loc_FFF1416A:
  ; XREF IN: 0xFFF14165(Code_Near_Jump)
  FFF1416A  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF14170  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF14176  5A435C01          movu.b  15Ch[r4], r3
  FFF1417A  F056              bset    #6, [r5].b
  FFF1417C  FB524C87F8FF      mov.l   #unk_FFF8874C, r5  ; XREF OUT: 0xFFF8874C:unk_FFF8874C
  FFF14182  FED354            movu.w  [r3, r5], r4
  FFF14185  D314              mov.w   r4, [r1]
  FFF14187  02                rts
loc_FFF14188:
  ; XREF IN: 0xFFF14168(Code_Near_Jump)
  FFF14188  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1418E  F056              bset    #6, [r5].b
loc_FFF14190:
  ; XREF IN: 0xFFF140DE(Code_Near_Jump), 0xFFF140F7(Code_Near_Jump), 0xFFF1410A(Code_Near_Jump)
  FFF14190  3819FF            bra.w   sub_FFF140A9  ; XREF OUT: 0xFFF140A9:sub_FFF140A9
loc_FFF14193:
  ; XREF IN: 0xFFF1411E(Code_Near_Jump)
  FFF14193  02                rts
