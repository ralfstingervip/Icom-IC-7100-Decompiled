; ============================================================================
; Function: sub_FFF1E050
; Address:  0xFFF1E050 - 0xFFF1E125 (size=213 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1DEFF (sub_FFF1DECF) [Code_Near_Call]
; ============================================================================

sub_FFF1E050:
  ; XREF IN: 0xFFF1DEFF(Code_Near_Call)
  FFF1E050  6040              sub     #4, sp
  FFF1E052  FB52DEB10000      mov.l   #byte_B1DE, r5  ; XREF OUT: 0x0000B1DE:byte_B1DE
  FFF1E058  C15004            mov.b   4[r5], 4+var_4[sp]
  FFF1E05B  FB3205AB0000      mov.l   #byte_AB05, r3  ; XREF OUT: 0x0000AB05:byte_AB05
  FFF1E061  F407              btst    #7, [sp].b
  FFF1E063  FCDB42            scgeu.l r4
  FFF1E066  F437              btst    #7, [r3].b
  FFF1E068  FCDB52            scgeu.l r5
  FFF1E06B  5754              or      r5, r4
  FFF1E06D  7C04              btst    #0, r4
  FFF1E06F  FCFC02            bmgeu   #7, [sp].b
  FFF1E072  F406              btst    #6, [sp].b
  FFF1E074  FCDB42            scgeu.l r4
  FFF1E077  F436              btst    #6, [r3].b
  FFF1E079  FCDB52            scgeu.l r5
  FFF1E07C  5754              or      r5, r4
  FFF1E07E  7C04              btst    #0, r4
  FFF1E080  FCF802            bmgeu   #6, [sp].b
  FFF1E083  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1E089  6601              mov.l   #0, r1
  FFF1E08B  F406              btst    #6, [sp].b
  FFF1E08D  FCDB42            scgeu.l r4
  FFF1E090  F452              btst    #2, [r5].b
  FFF1E092  2126              bne.b   loc_FFF1E0B8  ; XREF OUT: 0xFFF1E0B8:loc_FFF1E0B8
  FFF1E094  FB3211AB0000      mov.l   #byte_AB11, r3  ; XREF OUT: 0x0000AB11:byte_AB11
  FFF1E09A  F407              btst    #7, [sp].b
  FFF1E09C  FCDB52            scgeu.l r5
  FFF1E09F  F432              btst    #2, [r3].b
  FFF1E0A1  FCDB22            scgeu.l r2
  FFF1E0A4  5725              or      r2, r5
  FFF1E0A6  7C05              btst    #0, r5
  FFF1E0A8  FCFC02            bmgeu   #7, [sp].b
  FFF1E0AB  F53501            btst    #5, 1[r3].b
  FFF1E0AE  FCDB52            scgeu.l r5
  FFF1E0B1  5754              or      r5, r4
  FFF1E0B3  7C04              btst    #0, r4
  FFF1E0B5  FCF802            bmgeu   #6, [sp].b
loc_FFF1E0B8:
  ; XREF IN: 0xFFF1E092(Code_Near_Jump)
  FFF1E0B8  FB32FCAA0000      mov.l   #byte_AAFC, r3  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1E0BE  F406              btst    #6, [sp].b
  FFF1E0C0  FCDB42            scgeu.l r4
  FFF1E0C3  F431              btst    #1, [r3].b
  FFF1E0C5  FCDB52            scgeu.l r5
  FFF1E0C8  EF52              mov.l   r5, r2
  FFF1E0CA  F407              btst    #7, [sp].b
  FFF1E0CC  FCDB52            scgeu.l r5
  FFF1E0CF  4B45              add     r4, r5
  FFF1E0D1  EF4F              mov.l   r4, r15
  FFF1E0D3  5B55              movu.b  r5, r5
  FFF1E0D5  6102              cmp     #0, r2
  FFF1E0D7  15                beq.s   loc_FFF1E0DC  ; XREF OUT: 0xFFF1E0DC:loc_FFF1E0DC
  FFF1E0D8  6105              cmp     #0, r5
  FFF1E0DA  203C              beq.b   loc_FFF1E116  ; XREF OUT: 0xFFF1E116:loc_FFF1E116
loc_FFF1E0DC:
  ; XREF IN: 0xFFF1E0D7(Code_Near_Jump)
  FFF1E0DC  6115              cmp     #1, r5
  FFF1E0DE  213A              bne.b   loc_FFF1E118  ; XREF OUT: 0xFFF1E118:loc_FFF1E118
  FFF1E0E0  6102              cmp     #0, r2
  FFF1E0E2  2136              bne.b   loc_FFF1E118  ; XREF OUT: 0xFFF1E118:loc_FFF1E118
  FFF1E0E4  75447D            mov.l   #7Dh, r4 ; '}'
  FFF1E0E7  F435              btst    #5, [r3].b
  FFF1E0E9  11                beq.s   loc_FFF1E0F2  ; XREF OUT: 0xFFF1E0F2:loc_FFF1E0F2
  FFF1E0EA  FB4209AB0000      mov.l   #byte_AB09, r4  ; XREF OUT: 0x0000AB09:byte_AB09
  FFF1E0F0  5844              movu.b  [r4], r4
loc_FFF1E0F2:
  ; XREF IN: 0xFFF1E0E9(Code_Near_Jump)
  FFF1E0F2  FB222BDA0000      mov.l   #byte_DA2B, r2  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF1E0F8  B0AD              movu.b  3[r2], r5
  FFF1E0FA  4745              cmp     r4, r5
  FFF1E0FC  2927              blt.b   loc_FFF1E123  ; XREF OUT: 0xFFF1E123:loc_FFF1E123
  FFF1E0FE  F03D              bclr    #5, [r3].b
  FFF1E100  3C2300            mov.b   #0, 3[r2]
  FFF1E103  75413D            mov.l   #3Dh, r1 ; '='
  FFF1E106  610F              cmp     #0, r15
  FFF1E108  1C                bne.s   loc_FFF1E10C  ; XREF OUT: 0xFFF1E10C:loc_FFF1E10C
  FFF1E109  75413C            mov.l   #3Ch, r1 ; '<'
loc_FFF1E10C:
  ; XREF IN: 0xFFF1E108(Code_Near_Jump)
  FFF1E10C  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF1E112  C341              mov.b   r1, [r4]
  FFF1E114  6701              rtsd    #1
loc_FFF1E116:
  ; XREF IN: 0xFFF1E0DA(Code_Near_Jump)
  FFF1E116  F039              bclr    #1, [r3].b
loc_FFF1E118:
  ; XREF IN: 0xFFF1E0DE(Code_Near_Jump), 0xFFF1E0E2(Code_Near_Jump)
  FFF1E118  FB522BDA0000      mov.l   #byte_DA2B, r5  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF1E11E  3C5300            mov.b   #0, 3[r5]
  FFF1E121  F03D              bclr    #5, [r3].b
loc_FFF1E123:
  ; XREF IN: 0xFFF1E0FC(Code_Near_Jump)
  FFF1E123  6701              rtsd    #1
