; ============================================================================
; Function: sub_FFF69080
; Address:  0xFFF69080 - 0xFFF691DF (size=351 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6A2CC (sub_FFF6A2BA) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF5CFC9 (sub_FFF5CFC9) [Code_Near_Call]
;   -> 0xFFF5E085 (sub_FFF5E085) [Code_Near_Call]
;   -> 0xFFF5E27D (sub_FFF5E27D) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
;   -> 0xFFF5E0A5 (sub_FFF5E0A5) [Code_Near_Call]
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Call]
;   -> 0xFFF5CFDB (sub_FFF5CFDB) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9F280: 'C:\\IC-7100\\Setting'
; ============================================================================

sub_FFF69080:
  ; XREF IN: 0xFFF6A2CC(Code_Near_Call)
  FFF69080  6E68              pushm   r6-r8
  FFF69082  6040              sub     #4, sp
  FFF69084  FB82581C0100      mov.l   #byte_11C58, r8  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6908A  C381              mov.b   r1, [r8]
  FFF6908C  5B11              movu.b  r1, r1
  FFF6908E  61A1              cmp     #0Ah, r1
  FFF69090  2014              beq.b   loc_FFF690A4  ; XREF OUT: 0xFFF690A4:loc_FFF690A4
  FFF69092  61B1              cmp     #0Bh, r1
  FFF69094  2023              beq.b   loc_FFF690B7  ; XREF OUT: 0xFFF690B7:loc_FFF690B7
  FFF69096  755126            cmp     #26h, r1 ; '&'
  FFF69099  3A9900            beq.w   loc_FFF69132  ; XREF OUT: 0xFFF69132:loc_FFF69132
  FFF6909C  61C1              cmp     #0Ch, r1
  FFF6909E  3AD800            beq.w   loc_FFF69176  ; XREF OUT: 0xFFF69176:loc_FFF69176
  FFF690A1  383901            bra.w   loc_FFF691DA  ; XREF OUT: 0xFFF691DA:loc_FFF691DA
loc_FFF690A4:
  ; XREF IN: 0xFFF69090(Code_Near_Jump)
  FFF690A4  05253FFF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF690A8  6101              cmp     #0, r1
  FFF690AA  3A3001            beq.w   loc_FFF691DA  ; XREF OUT: 0xFFF691DA:loc_FFF691DA
  FFF690AD  05D84FFF          bsr.a   sub_FFF5E085  ; XREF OUT: 0xFFF5E085:sub_FFF5E085
  FFF690B1  F8840B            mov.b   #0Bh, [r8]
  FFF690B4  382601            bra.w   loc_FFF691DA  ; XREF OUT: 0xFFF691DA:loc_FFF691DA
loc_FFF690B7:
  ; XREF IN: 0xFFF69094(Code_Near_Jump)
  FFF690B7  EF01              mov.l   sp, r1
  FFF690B9  05C451FF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF690BD  6101              cmp     #0, r1
  FFF690BF  2151              bne.b   loc_FFF69110  ; XREF OUT: 0xFFF69110:loc_FFF69110
  FFF690C1  660F              mov.l   #0, r15
  FFF690C3  73F320DF01        add     #1DF20h, r15, r3
  FFF690C8  43F3              sub     r15, r3
  FFF690CA  FF05FF            sub     r15, r15, r5
  FFF690CD  4353              sub     r5, r3
  FFF690CF  71353F            add     #3Fh, r3, r5 ; '?'
  FFF690D2  6855              shlr    #5, r5
  FFF690D4  75154C            mul     #4Ch, r5 ; 'L'
  FFF690D7  715558            add     #58h, r5, r5 ; 'X'
  FFF690DA  6895              shlr    #9, r5
  FFF690DC  6215              add     #1, r5
  FFF690DE  FB3220140000      mov.l   #byte_1420, r3  ; XREF OUT: 0x00001420:byte_1420
  FFF690E4  068435            cmp     [r3].l, r5
  FFF690E7  2523              bleu.b  loc_FFF6910A  ; XREF OUT: 0xFFF6910A:loc_FFF6910A
  FFF690E9  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF690EF  B93D              movu.w  0Ah[r3], r5
  FFF690F1  F88400            mov.b   #0, [r8]
  FFF690F4  7555D0            cmp     #-30h, r5
  FFF690F7  1D                bne.s   loc_FFF690FC  ; XREF OUT: 0xFFF690FC:loc_FFF690FC
  FFF690F8  05772EFD          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF690FC:
  ; XREF IN: 0xFFF690F7(Code_Near_Jump)
  FFF690FC  6612              mov.l   #1, r2
  FFF690FE  754129            mov.l   #29h, r1 ; ')'
  FFF69101  6603              mov.l   #0, r3
  FFF69103  05AB7EFA          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
  FFF69107  38CF00            bra.w   loc_FFF691D6  ; XREF OUT: 0xFFF691D6:loc_FFF691D6
loc_FFF6910A:
  ; XREF IN: 0xFFF690E7(Code_Near_Jump)
  FFF6910A  F88426            mov.b   #26h, [r8] ; '&'
  FFF6910D  38C900            bra.w   loc_FFF691D6  ; XREF OUT: 0xFFF691D6:loc_FFF691D6
loc_FFF69110:
  ; XREF IN: 0xFFF690BF(Code_Near_Jump)
  FFF69110  7501FF            cmp     #-1, r1
  FFF69113  3BC700            bne.w   loc_FFF691DA  ; XREF OUT: 0xFFF691DA:loc_FFF691DA
  FFF69116  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF6911C  B93D              movu.w  0Ah[r3], r5
  FFF6911E  F88400            mov.b   #0, [r8]
  FFF69121  7555D0            cmp     #-30h, r5
  FFF69124  1D                bne.s   loc_FFF69129  ; XREF OUT: 0xFFF69129:loc_FFF69129
  FFF69125  054A2EFD          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF69129:
  ; XREF IN: 0xFFF69124(Code_Near_Jump)
  FFF69129  6621              mov.l   #2, r1
  FFF6912B  05A5CAF9          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF6912F  38A700            bra.w   loc_FFF691D6  ; XREF OUT: 0xFFF691D6:loc_FFF691D6
loc_FFF69132:
  ; XREF IN: 0xFFF69099(Code_Near_Jump)
  FFF69132  05973EFF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF69136  6101              cmp     #0, r1
  FFF69138  3AA200            beq.w   loc_FFF691DA  ; XREF OUT: 0xFFF691DA:loc_FFF691DA
  FFF6913B  FB62591C0100      mov.l   #byte_11C59, r6  ; XREF OUT: 0x00011C59:byte_11C59
  FFF69141  0B                bra.s   loc_FFF69144  ; XREF OUT: 0xFFF69144:loc_FFF69144
loc_FFF69142:
  ; XREF IN: 0xFFF69149(Code_Near_Jump)
  FFF69142  6216              add     #1, r6
loc_FFF69144:
  ; XREF IN: 0xFFF69141(Code_Near_Jump)
  FFF69144  5865              movu.b  [r6], r5
  FFF69146  755520            cmp     #20h, r5 ; ' '
  FFF69149  20F9              beq.b   loc_FFF69142  ; XREF OUT: 0xFFF69142:loc_FFF69142
  FFF6914B  FB72831C0100      mov.l   #byte_11C83, r7  ; XREF OUT: 0x00011C83:byte_11C83
  FFF69151  EF71              mov.l   r7, r1
  FFF69153  FB2280F2F9FF      mov.l   #aCIc7100Setting, r2; "C:\\IC-7100\\Setting"  ; XREF OUT: 0xFFF9F280:aCIc7100Setting
  FFF69159  754312            mov.l   #12h, r3
  FFF6915C  7F8F              smovf
  FFF6915E  3CF25C            mov.b   #5Ch, 12h[r7] ; '\'
  FFF69161  717113            add     #13h, r7, r1
  FFF69164  754314            mov.l   #14h, r3
  FFF69167  EF62              mov.l   r6, r2
  FFF69169  7F8F              smovf
  FFF6916B  EF71              mov.l   r7, r1
  FFF6916D  05384FFF          bsr.a   sub_FFF5E0A5  ; XREF OUT: 0xFFF5E0A5:sub_FFF5E0A5
  FFF69171  F8840C            mov.b   #0Ch, [r8]
  FFF69174  2E66              bra.b   loc_FFF691DA  ; XREF OUT: 0xFFF691DA:loc_FFF691DA
loc_FFF69176:
  ; XREF IN: 0xFFF6909E(Code_Near_Jump)
  FFF69176  EF01              mov.l   sp, r1
  FFF69178  050551FF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF6917C  6101              cmp     #0, r1
  FFF6917E  211C              bne.b   loc_FFF6919A  ; XREF OUT: 0xFFF6919A:loc_FFF6919A
  FFF69180  FB32718FF6FF      mov.l   #sub_FFF68F71, r3  ; XREF OUT: 0xFFF68F71:sub_FFF68F71
  FFF69186  FB223A8FF6FF      mov.l   #sub_FFF68F3A, r2  ; XREF OUT: 0xFFF68F3A:sub_FFF68F3A
  FFF6918C  6604              mov.l   #0, r4
  FFF6918E  754121            mov.l   #21h, r1 ; '!'
  FFF69191  05DC7DFA          bsr.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
  FFF69195  F88400            mov.b   #0, [r8]
  FFF69198  2E3E              bra.b   loc_FFF691D6  ; XREF OUT: 0xFFF691D6:loc_FFF691D6
loc_FFF6919A:
  ; XREF IN: 0xFFF6917E(Code_Near_Jump)
  FFF6919A  7501FF            cmp     #-1, r1
  FFF6919D  213D              bne.b   loc_FFF691DA  ; XREF OUT: 0xFFF691DA:loc_FFF691DA
  FFF6919F  CC05              mov.b   4+var_4[sp], r5
  FFF691A1  F88400            mov.b   #0, [r8]
  FFF691A4  7505FB            cmp     #-5, r5
  FFF691A7  2115              bne.b   loc_FFF691BC  ; XREF OUT: 0xFFF691BC:loc_FFF691BC
  FFF691A9  FB32718FF6FF      mov.l   #sub_FFF68F71, r3  ; XREF OUT: 0xFFF68F71:sub_FFF68F71
  FFF691AF  FB227F8FF6FF      mov.l   #sub_FFF68F7F, r2  ; XREF OUT: 0xFFF68F7F:sub_FFF68F7F
  FFF691B5  6604              mov.l   #0, r4
  FFF691B7  75411F            mov.l   #1Fh, r1
  FFF691BA  2E18              bra.b   loc_FFF691D2  ; XREF OUT: 0xFFF691D2:loc_FFF691D2
loc_FFF691BC:
  ; XREF IN: 0xFFF691A7(Code_Near_Jump)
  FFF691BC  7505F8            cmp     #-8, r5
  FFF691BF  2117              bne.b   loc_FFF691D6  ; XREF OUT: 0xFFF691D6:loc_FFF691D6
  FFF691C1  FB32718FF6FF      mov.l   #sub_FFF68F71, r3  ; XREF OUT: 0xFFF68F71:sub_FFF68F71
  FFF691C7  FB22B68FF6FF      mov.l   #sub_FFF68FB6, r2  ; XREF OUT: 0xFFF68FB6:sub_FFF68FB6
  FFF691CD  6604              mov.l   #0, r4
  FFF691CF  754122            mov.l   #22h, r1 ; '"'
loc_FFF691D2:
  ; XREF IN: 0xFFF691BA(Code_Near_Jump)
  FFF691D2  059B7DFA          bsr.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
loc_FFF691D6:
  ; XREF IN: 0xFFF69107(Code_Near_Jump), 0xFFF6910D(Code_Near_Jump), 0xFFF6912F(Code_Near_Jump), 0xFFF69198(Code_Near_Jump), 0xFFF691BF(Code_Near_Jump)
  FFF691D6  05053EFF          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
loc_FFF691DA:
  ; XREF IN: 0xFFF690A1(Code_Near_Jump), 0xFFF690AA(Code_Near_Jump), 0xFFF690B4(Code_Near_Jump), 0xFFF69113(Code_Near_Jump), 0xFFF69138(Code_Near_Jump), 0xFFF69174(Code_Near_Jump), 0xFFF6919D(Code_Near_Jump)
  FFF691DA  5881              movu.b  [r8], r1
  FFF691DC  3F6804            rtsd    #10h, r6-r8
