; ============================================================================
; Function: sub_FFF1793F
; Address:  0xFFF1793F - 0xFFF179CE (size=143 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF176A2 (sub_FFF1769D) [Code_Near_Call]
; ============================================================================

sub_FFF1793F:
  ; XREF IN: 0xFFF176A2(Code_Near_Call)
  FFF1793F  60C0              sub     #0Ch, sp
  FFF17941  FB1201C40000      mov.l   #byte_C401, r1  ; XREF OUT: 0x0000C401:byte_C401
  FFF17947  5815              movu.b  [r1], r5
  FFF17949  FB42B4A80000      mov.l   #byte_A8B4, r4  ; XREF OUT: 0x0000A8B4:byte_A8B4
  FFF1794F  C040              mov.b   [r4], 0Ch+var_C[sp]
  FFF17951  6105              cmp     #0, r5
  FFF17953  2011              beq.b   loc_FFF17964  ; XREF OUT: 0xFFF17964:loc_FFF17964
  FFF17955  E40001            mov.l   0Ch+var_C[sp], 0Ch+var_8[sp]
  FFF17958  F50704            btst    #7, 0Ch+var_8[sp].b
  FFF1795B  FCF802            bmgeu   #6, [sp].b
  FFF1795E  F50604            btst    #6, 0Ch+var_8[sp].b
  FFF17961  FCFC02            bmgeu   #7, [sp].b
loc_FFF17964:
  ; XREF IN: 0xFFF17953(Code_Near_Jump)
  FFF17964  B01D              movu.b  1[r1], r5
  FFF17966  FB32B5A80000      mov.l   #byte_A8B5, r3  ; XREF OUT: 0x0000A8B5:byte_A8B5
  FFF1796C  C43008            mov.b   [r3], 0Ch+var_4[sp]
  FFF1796F  6105              cmp     #0, r5
  FFF17971  17                beq.s   loc_FFF17978  ; XREF OUT: 0xFFF17978:loc_FFF17978
  FFF17972  6115              cmp     #1, r5
  FFF17974  200C              beq.b   loc_FFF17980  ; XREF OUT: 0xFFF17980:loc_FFF17980
  FFF17976  2E2A              bra.b   loc_FFF179A0  ; XREF OUT: 0xFFF179A0:loc_FFF179A0
loc_FFF17978:
  ; XREF IN: 0xFFF17971(Code_Near_Jump)
  FFF17978  F447              btst    #7, [r4].b
  FFF1797A  FCE50208          bmgeu   #1, 0Ch+var_4[sp].b
  FFF1797E  2E4B              bra.b   loc_FFF179C9  ; XREF OUT: 0xFFF179C9:loc_FFF179C9
loc_FFF17980:
  ; XREF IN: 0xFFF17974(Code_Near_Jump)
  FFF17980  F406              btst    #6, [sp].b
  FFF17982  FCE50208          bmgeu   #1, 0Ch+var_4[sp].b
  FFF17986  F50708            btst    #7, 0Ch+var_4[sp].b
  FFF17989  FCDB52            scgeu.l r5
  FFF1798C  EF54              mov.l   r5, r4
  FFF1798E  F50508            btst    #5, 0Ch+var_4[sp].b
  FFF17991  FCDB52            scgeu.l r5
  FFF17994  5754              or      r5, r4
  FFF17996  2133              bne.b   loc_FFF179C9  ; XREF OUT: 0xFFF179C9:loc_FFF179C9
  FFF17998  F407              btst    #7, [sp].b
  FFF1799A  FCFD0208          bmgeu   #7, 0Ch+var_4[sp].b
  FFF1799E  2E2B              bra.b   loc_FFF179C9  ; XREF OUT: 0xFFF179C9:loc_FFF179C9
loc_FFF179A0:
  ; XREF IN: 0xFFF17976(Code_Near_Jump)
  FFF179A0  F50708            btst    #7, 0Ch+var_4[sp].b
  FFF179A3  FCDB52            scgeu.l r5
  FFF179A6  EF54              mov.l   r5, r4
  FFF179A8  F50608            btst    #6, 0Ch+var_4[sp].b
  FFF179AB  FCDB52            scgeu.l r5
  FFF179AE  5754              or      r5, r4
  FFF179B0  2116              bne.b   loc_FFF179C6  ; XREF OUT: 0xFFF179C6:loc_FFF179C6
  FFF179B2  F50508            btst    #5, 0Ch+var_4[sp].b
  FFF179B5  1F                bne.s   loc_FFF179BC  ; XREF OUT: 0xFFF179BC:loc_FFF179BC
  FFF179B6  F407              btst    #7, [sp].b
  FFF179B8  FCFD0208          bmgeu   #7, 0Ch+var_4[sp].b
loc_FFF179BC:
  ; XREF IN: 0xFFF179B5(Code_Near_Jump)
  FFF179BC  F50408            btst    #4, 0Ch+var_4[sp].b
  FFF179BF  1F                bne.s   loc_FFF179C6  ; XREF OUT: 0xFFF179C6:loc_FFF179C6
  FFF179C0  F406              btst    #6, [sp].b
  FFF179C2  FCF90208          bmgeu   #6, 0Ch+var_4[sp].b
loc_FFF179C6:
  ; XREF IN: 0xFFF179B0(Code_Near_Jump), 0xFFF179BF(Code_Near_Jump)
  FFF179C6  F10908            bclr    #1, 0Ch+var_4[sp].b
loc_FFF179C9:
  ; XREF IN: 0xFFF1797E(Code_Near_Jump), 0xFFF17996(Code_Near_Jump), 0xFFF1799E(Code_Near_Jump)
  FFF179C9  C10308            mov.b   0Ch+var_4[sp], [r3]
  FFF179CC  6703              rtsd    #3
