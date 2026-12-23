; ============================================================================
; Function: sub_8040120
; Address:  0x08040120 - 0x080401B8 (size=152 bytes, chunks=1)
; Callers (14):
;   <- 0x080362BC (sub_8036142) [Code_Near_Call]
;   <- 0x080362DE (sub_8036142) [Code_Near_Call]
;   <- 0x08036300 (sub_8036142) [Code_Near_Call]
;   <- 0x08036322 (sub_8036142) [Code_Near_Call]
;   <- 0x08036344 (sub_8036142) [Code_Near_Call]
;   <- 0x08036366 (sub_8036142) [Code_Near_Call]
;   <- 0x08039BA2 (sub_8036142) [Code_Near_Call]
;   <- 0x08039BC4 (sub_8036142) [Code_Near_Call]
;   <- 0x08039BE6 (sub_8036142) [Code_Near_Call]
;   <- 0x08039C08 (sub_8036142) [Code_Near_Call]
;   <- 0x08039C2A (sub_8036142) [Code_Near_Call]
;   <- 0x08039C4C (sub_8036142) [Code_Near_Call]
;   <- 0x08039C6E (sub_8036142) [Code_Near_Call]
;   <- 0x08040484 (sub_8040476) [Code_Near_Jump]
; Callees (4):
;   -> 0x0802F0FA (sub_802F0FA) [Code_Near_Call]
;   -> 0x0802EEAC (sub_802EEAC) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
;   -> 0x0803C078 (sub_803C078) [Code_Near_Jump]
; ============================================================================

sub_8040120:
  ; XREF IN: 0x080362BC(Code_Near_Call), 0x080362DE(Code_Near_Call), 0x08036300(Code_Near_Call), 0x08036322(Code_Near_Call), 0x08036344(Code_Near_Call), 0x08036366(Code_Near_Call), 0x08039BA2(Code_Near_Call), 0x08039BC4(Code_Near_Call), ... (+6)
  08040120  70B5              PUSH    {R4-R6,LR}
  08040122  82B0              SUB     SP, SP, #8
  08040124  0446              MOV     R4, R0
  08040126  0D46              MOV     R5, R1
  08040128  1646              MOV     R6, R2
  0804012A  A278              LDRB    R2, [R4,#2]
  0804012C  6178              LDRB    R1, [R4,#1]
  0804012E  2078              LDRB    R0, [R4]
  08040130  EEF7E3FF          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08040134  A278              LDRB    R2, [R4,#2]
  08040136  6178              LDRB    R1, [R4,#1]
  08040138  2078              LDRB    R0, [R4]
  0804013A  1018              ADDS    R0, R2, R0
  0804013C  401E              SUBS    R0, R0, #1
  0804013E  C0B2              UXTB    R0, R0
  08040140  EEF7DBFF          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08040144  A278              LDRB    R2, [R4,#2]
  08040146  6178              LDRB    R1, [R4,#1]
  08040148  2078              LDRB    R0, [R4]
  0804014A  EEF7AFFE          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0804014E  A278              LDRB    R2, [R4,#2]
  08040150  6078              LDRB    R0, [R4,#1]
  08040152  1018              ADDS    R0, R2, R0
  08040154  411E              SUBS    R1, R0, #1
  08040156  C9B2              UXTB    R1, R1
  08040158  2078              LDRB    R0, [R4]
  0804015A  EEF7A7FE          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0804015E  012E              CMP     R6, #1
  08040160  1AD1              BNE     loc_8040198  ; XREF OUT: 0x08040198:loc_8040198
  08040162  6078              LDRB    R0, [R4,#1]
  08040164  411C              ADDS    R1, R0, #1
  08040166  A078              LDRB    R0, [R4,#2]
  08040168  831E              SUBS    R3, R0, #2
  0804016A  2078              LDRB    R0, [R4]
  0804016C  401C              ADDS    R0, R0, #1
  0804016E  012D              CMP     R5, #1
  08040170  09D1              BNE     loc_8040186  ; XREF OUT: 0x08040186:loc_8040186
  08040172  0122              MOVS    R2, #1
  08040174  0092              STR     R2, [SP,#0x18+var_18]
  08040176  DBB2              UXTB    R3, R3
  08040178  1A46              MOV     R2, R3
  0804017A  C9B2              UXTB    R1, R1
  0804017C  C0B2              UXTB    R0, R0
  0804017E  EFF733FD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08040182  0123              MOVS    R3, #1
  08040184  0BE0              B       loc_804019E  ; XREF OUT: 0x0804019E:loc_804019E
loc_8040186:
  ; XREF IN: 0x08040170(Code_Near_Jump)
  08040186  0122              MOVS    R2, #1
  08040188  0092              STR     R2, [SP,#0x18+var_18]
  0804018A  DBB2              UXTB    R3, R3
  0804018C  1A46              MOV     R2, R3
  0804018E  C9B2              UXTB    R1, R1
  08040190  C0B2              UXTB    R0, R0
  08040192  EFF729FD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08040196  73BD              POP     {R0,R1,R4-R6,PC}
loc_8040198:
  ; XREF IN: 0x08040160(Code_Near_Jump)
  08040198  012D              CMP     R5, #1
  0804019A  0CD1              BNE     locret_80401B6  ; XREF OUT: 0x080401B6:locret_80401B6
  0804019C  3346              MOV     R3, R6
loc_804019E:
  ; XREF IN: 0x08040184(Code_Near_Jump)
  0804019E  D74A              LDR     R2, =unk_804CF38  ; XREF OUT: 0x080404FC:off_80404FC, 0x0804CF38:unk_804CF38
  080401A0  6078              LDRB    R0, [R4,#1]
  080401A2  411C              ADDS    R1, R0, #1
  080401A4  C9B2              UXTB    R1, R1
  080401A6  2078              LDRB    R0, [R4]
  080401A8  401C              ADDS    R0, R0, #1
  080401AA  C0B2              UXTB    R0, R0
  080401AC  02B0              ADD     SP, SP, #8
  080401AE  BDE87040          POP.W   {R4-R6,LR}
  080401B2  FBF761BF          B.W     sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
locret_80401B6:
  ; XREF IN: 0x0804019A(Code_Near_Jump)
  080401B6  73BD              POP     {R0,R1,R4-R6,PC}
