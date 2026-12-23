; ============================================================================
; Function: sub_FFF17E1C
; Address:  0xFFF17E1C - 0xFFF17EDE (size=194 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF17DA5 (sub_FFF17D8D) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF18013 (sub_FFF18013) [Code_Near_Call]
;   -> 0xFFF17EDE (sub_FFF17EDE) [Code_Near_Call]
;   -> 0xFFF17D3C (sub_FFF17D3C) [Code_Near_Call]
;   -> 0xFFF17B50 (sub_FFF17B50) [Code_Near_Call]
;   -> 0xFFF17F05 (sub_FFF17F05) [Code_Near_Call]
; ============================================================================

sub_FFF17E1C:
  ; XREF IN: 0xFFF17DA5(Code_Near_Call)
  FFF17E1C  6E69              pushm   r6-r9
  FFF17E1E  FB625EA80000      mov.l   #byte_A85E, r6  ; XREF OUT: 0x0000A85E:byte_A85E
  FFF17E24  F462              btst    #2, [r6].b
  FFF17E26  3BB500            bne.w   loc_FFF17EDB  ; XREF OUT: 0xFFF17EDB:loc_FFF17EDB
  FFF17E29  F461              btst    #1, [r6].b
  FFF17E2B  3BAA00            bne.w   loc_FFF17ED5  ; XREF OUT: 0xFFF17ED5:loc_FFF17ED5
  FFF17E2E  F464              btst    #4, [r6].b
  FFF17E30  FCDB52            scgeu.l r5
  FFF17E33  EF5F              mov.l   r5, r15
  FFF17E35  EF54              mov.l   r5, r4
  FFF17E37  F463              btst    #3, [r6].b
  FFF17E39  FCDB52            scgeu.l r5
  FFF17E3C  7E05              not     r5
  FFF17E3E  6607              mov.l   #0, r7
  FFF17E40  FC3354            tst     r5, r4
  FFF17E43  13                beq.s   loc_FFF17E46  ; XREF OUT: 0xFFF17E46:loc_FFF17E46
  FFF17E44  6627              mov.l   #2, r7
loc_FFF17E46:
  ; XREF IN: 0xFFF17E43(Code_Near_Jump)
  FFF17E46  FB525DA80000      mov.l   #byte_A85D, r5  ; XREF OUT: 0x0000A85D:byte_A85D
  FFF17E4C  FB925CA80000      mov.l   #byte_A85C, r9  ; XREF OUT: 0x0000A85C:byte_A85C
  FFF17E52  FB8254060000      mov.l   #byte_654, r8  ; XREF OUT: 0x00000654:byte_654
  FFF17E58  5852              movu.b  [r5], r2
  FFF17E5A  5894              movu.b  [r9], r4
  FFF17E5C  EC83              mov.l   [r8], r3
loc_FFF17E5E:
  ; XREF IN: 0xFFF17E81(Code_Near_Jump)
  FFF17E5E  5B44              movu.b  r4, r4
  FFF17E60  4724              cmp     r2, r4
  FFF17E62  1D                bne.s   loc_FFF17E67  ; XREF OUT: 0xFFF17E67:loc_FFF17E67
  FFF17E63  F06E              bclr    #6, [r6].b
  FFF17E65  2E3C              bra.b   loc_FFF17EA1  ; XREF OUT: 0xFFF17EA1:loc_FFF17EA1
loc_FFF17E67:
  ; XREF IN: 0xFFF17E62(Code_Near_Jump)
  FFF17E67  6214              add     #1, r4
  FFF17E69  EF35              mov.l   r3, r5
  FFF17E6B  6213              add     #1, r3
  FFF17E6D  C394              mov.b   r4, [r9]
  FFF17E6F  E383              mov.l   r3, [r8]
  FFF17E71  5851              movu.b  [r5], r1
  FFF17E73  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF17E79  F054              bset    #4, [r5].b
  FFF17E7B  75515E            cmp     #5Eh, r1 ; '^'
  FFF17E7E  1D                bne.s   loc_FFF17E83  ; XREF OUT: 0xFFF17E83:loc_FFF17E83
  FFF17E7F  F063              bset    #3, [r6].b
  FFF17E81  2EDD              bra.b   loc_FFF17E5E  ; XREF OUT: 0xFFF17E5E:loc_FFF17E5E
loc_FFF17E83:
  ; XREF IN: 0xFFF17E7E(Code_Near_Jump)
  FFF17E83  755120            cmp     #20h, r1 ; ' '
  FFF17E86  201B              beq.b   loc_FFF17EA1  ; XREF OUT: 0xFFF17EA1:loc_FFF17EA1
  FFF17E88  398B01            bsr.w   sub_FFF18013  ; XREF OUT: 0xFFF18013:sub_FFF18013
  FFF17E8B  6101              cmp     #0, r1
  FFF17E8D  200C              beq.b   loc_FFF17E99  ; XREF OUT: 0xFFF17E99:loc_FFF17E99
  FFF17E8F  FB5258060000      mov.l   #byte_658, r5  ; XREF OUT: 0x00000658:byte_658
  FFF17E95  E351              mov.l   r1, [r5]
  FFF17E97  F061              bset    #1, [r6].b
loc_FFF17E99:
  ; XREF IN: 0xFFF17E8D(Code_Near_Jump)
  FFF17E99  F06C              bclr    #4, [r6].b
  FFF17E9B  6107              cmp     #0, r7
  FFF17E9D  210F              bne.b   loc_FFF17EAC  ; XREF OUT: 0xFFF17EAC:loc_FFF17EAC
  FFF17E9F  2E12              bra.b   loc_FFF17EB1  ; XREF OUT: 0xFFF17EB1:loc_FFF17EB1
loc_FFF17EA1:
  ; XREF IN: 0xFFF17E65(Code_Near_Jump), 0xFFF17E86(Code_Near_Jump)
  FFF17EA1  F06B              bclr    #3, [r6].b
  FFF17EA3  6677              mov.l   #7, r7
  FFF17EA5  610F              cmp     #0, r15
  FFF17EA7  13                beq.s   loc_FFF17EAA  ; XREF OUT: 0xFFF17EAA:loc_FFF17EAA
  FFF17EA8  6667              mov.l   #6, r7
loc_FFF17EAA:
  ; XREF IN: 0xFFF17EA7(Code_Near_Jump)
  FFF17EAA  F06C              bclr    #4, [r6].b
loc_FFF17EAC:
  ; XREF IN: 0xFFF17E9D(Code_Near_Jump)
  FFF17EAC  EF71              mov.l   r7, r1
  FFF17EAE  393000            bsr.w   sub_FFF17EDE  ; XREF OUT: 0xFFF17EDE:sub_FFF17EDE
loc_FFF17EB1:
  ; XREF IN: 0xFFF17E9F(Code_Near_Jump)
  FFF17EB1  F466              btst    #6, [r6].b
  FFF17EB3  2128              bne.b   loc_FFF17EDB  ; XREF OUT: 0xFFF17EDB:loc_FFF17EDB
  FFF17EB5  F465              btst    #5, [r6].b
  FFF17EB7  1F                bne.s   loc_FFF17EBE  ; XREF OUT: 0xFFF17EBE:loc_FFF17EBE
  FFF17EB8  3984FE            bsr.w   sub_FFF17D3C  ; XREF OUT: 0xFFF17D3C:sub_FFF17D3C
  FFF17EBB  3F6904            rtsd    #10h, r6-r9
loc_FFF17EBE:
  ; XREF IN: 0xFFF17EB7(Code_Near_Jump)
  FFF17EBE  3992FC            bsr.w   sub_FFF17B50  ; XREF OUT: 0xFFF17B50:sub_FFF17B50
  FFF17EC1  FB5208370000      mov.l   #byte_3708, r5  ; XREF OUT: 0x00003708:byte_3708
  FFF17EC7  F85500            mov.w   #0, [r5]
  FFF17ECA  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF17ED0  F054              bset    #4, [r5].b
  FFF17ED2  3F6904            rtsd    #10h, r6-r9
loc_FFF17ED5:
  ; XREF IN: 0xFFF17E2B(Code_Near_Jump)
  FFF17ED5  393000            bsr.w   sub_FFF17F05  ; XREF OUT: 0xFFF17F05:sub_FFF17F05
  FFF17ED8  3F6904            rtsd    #10h, r6-r9
loc_FFF17EDB:
  ; XREF IN: 0xFFF17E26(Code_Near_Jump), 0xFFF17EB3(Code_Near_Jump)
  FFF17EDB  3F6904            rtsd    #10h, r6-r9
