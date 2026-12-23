; ============================================================================
; Function: sub_802F002
; Address:  0x0802F002 - 0x0802F0FA (size=248 bytes, chunks=1)
; Callers (34):
;   <- 0x0802E6A6 (sub_802E524) [Code_Near_Jump]
;   <- 0x0802E6FA (sub_802E524) [Code_Near_Jump]
;   <- 0x0802EC86 (sub_802EC0C) [Code_Near_Jump]
;   <- 0x080301FE (sub_8030124) [Code_Near_Jump]
;   <- 0x0803024A (sub_8030124) [Code_Near_Jump]
;   <- 0x08033F9E (sub_8033990) [Code_Near_Call]
;   <- 0x0803484C (sub_80343B4) [Code_Near_Call]
;   <- 0x08034E7E (sub_80348F4) [Code_Near_Call]
;   <- 0x0803506C (sub_8034ED4) [Code_Near_Call]
;   <- 0x08035206 (sub_8035074) [Code_Near_Call]
;   <- 0x080356C8 (sub_803520E) [Code_Near_Call]
;   <- 0x08035C22 (sub_803520E) [Code_Near_Call]
;   <- 0x08035E48 (sub_803520E) [Code_Near_Call]
;   <- 0x0803613A (sub_8035E50) [Code_Near_Call]
;   <- 0x08036544 (sub_8036142) [Code_Near_Call]
;   <- 0x080369B0 (sub_8036142) [Code_Near_Call]
;   <- 0x08037764 (sub_8036142) [Code_Near_Call]
;   <- 0x080378B2 (sub_8036142) [Code_Near_Call]
;   <- 0x080379C2 (sub_8036142) [Code_Near_Call]
;   <- 0x08037CAE (sub_8036142) [Code_Near_Call]
;   <- 0x08037E08 (sub_8036142) [Code_Near_Call]
;   <- 0x08038324 (sub_8036142) [Code_Near_Call]
;   <- 0x080387EC (sub_8036142) [Code_Near_Call]
;   <- 0x08038932 (sub_8036142) [Code_Near_Call]
;   <- 0x080390CE (sub_8036142) [Code_Near_Call]
;   <- 0x080397CE (sub_8036142) [Code_Near_Call]
;   <- 0x08039CAA (sub_8036142) [Code_Near_Call]
;   <- 0x0803A102 (sub_8039EB0) [Code_Near_Call]
;   <- 0x0803A2C4 (sub_803A12C) [Code_Near_Call]
;   <- 0x0805C61A (sub_805C4E0) [Code_Near_Call]
;   <- 0x0805CB6E (sub_805C622) [Code_Near_Call]
;   <- 0x0805CF32 (sub_805CB94) [Code_Near_Call]
;   <- 0x0805D64C (sub_805CF54) [Code_Near_Call]
;   <- 0x0805E170 (sub_805D6B8) [Code_Near_Call]
; Callees (4):
;   -> 0x0802EEAC (sub_802EEAC) [Code_Near_Call]
;   -> 0x0802F0FA (sub_802F0FA) [Code_Near_Call]
;   -> 0x08004596 (sub_8004596) [Code_Near_Call]
;   -> 0x08004596 (sub_8004596) [Code_Near_Jump]
; ============================================================================

sub_802F002:
  ; XREF IN: 0x0802EC86(Code_Near_Jump), 0x08033F9E(Code_Near_Call), 0x0803484C(Code_Near_Call), 0x08034E7E(Code_Near_Call), 0x0803506C(Code_Near_Call), 0x08035206(Code_Near_Call), 0x080356C8(Code_Near_Call), 0x08035C22(Code_Near_Call), ... (+22)
  0802F002  2DE9F84F          PUSH.W  {R3-R11,LR}
  0802F006  8146              MOV     R9, R0
  0802F008  0D46              MOV     R5, R1
  0802F00A  1646              MOV     R6, R2
  0802F00C  9B46              MOV     R11, R3
  0802F00E  09F10407          ADD.W   R7, R9, #4
  0802F012  A6F10808          SUB.W   R8, R6, #8
  0802F016  5FFA88F2          UXTB.W  R2, R8
  0802F01A  F8B2              UXTB    R0, R7
  0802F01C  FFF746FF          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0802F020  5FFA88F2          UXTB.W  R2, R8
  0802F024  691C              ADDS    R1, R5, #1
  0802F026  C9B2              UXTB    R1, R1
  0802F028  F8B2              UXTB    R0, R7
  0802F02A  FFF73FFF          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0802F02E  2C1D              ADDS    R4, R5, #4
  0802F030  ABF1080A          SUB.W   R10, R11, #8
  0802F034  5FFA8AF2          UXTB.W  R2, R10
  0802F038  E1B2              UXTB    R1, R4
  0802F03A  4846              MOV     R0, R9
  0802F03C  00F05DF8          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  0802F040  5FFA8AF2          UXTB.W  R2, R10
  0802F044  E1B2              UXTB    R1, R4
  0802F046  09F10100          ADD.W   R0, R9, #1
  0802F04A  C0B2              UXTB    R0, R0
  0802F04C  00F055F8          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  0802F050  AB44              ADD     R11, R5
  0802F052  5FFA88F2          UXTB.W  R2, R8
  0802F056  ABF10201          SUB.W   R1, R11, #2
  0802F05A  C9B2              UXTB    R1, R1
  0802F05C  F8B2              UXTB    R0, R7
  0802F05E  FFF725FF          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0802F062  5FFA88F2          UXTB.W  R2, R8
  0802F066  ABF10101          SUB.W   R1, R11, #1
  0802F06A  C9B2              UXTB    R1, R1
  0802F06C  F8B2              UXTB    R0, R7
  0802F06E  FFF71DFF          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0802F072  4E44              ADD     R6, R9
  0802F074  5FFA8AF2          UXTB.W  R2, R10
  0802F078  E1B2              UXTB    R1, R4
  0802F07A  B01E              SUBS    R0, R6, #2
  0802F07C  C0B2              UXTB    R0, R0
  0802F07E  00F03CF8          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  0802F082  5FFA8AF2          UXTB.W  R2, R10
  0802F086  E1B2              UXTB    R1, R4
  0802F088  701E              SUBS    R0, R6, #1
  0802F08A  C0B2              UXTB    R0, R0
  0802F08C  00F035F8          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  0802F090  0FF23C07          ADR.W   R7, unk_802F0D0  ; XREF OUT: 0x0802F0D0:unk_802F0D0
  0802F094  0023              MOVS    R3, #0
  0802F096  2A46              MOV     R2, R5
  0802F098  4946              MOV     R1, R9
  0802F09A  3846              MOV     R0, R7
  0802F09C  D5F77BFA          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0802F0A0  361F              SUBS    R6, R6, #4
  0802F0A2  0023              MOVS    R3, #0
  0802F0A4  2A46              MOV     R2, R5
  0802F0A6  F1B2              UXTB    R1, R6
  0802F0A8  07F10800          ADD.W   R0, R7, #(unk_802F0D8 - 0x802F0D0)  ; XREF OUT: 0x0802F0D8:unk_802F0D8
  0802F0AC  D5F773FA          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0802F0B0  ABF10405          SUB.W   R5, R11, #4
  0802F0B4  0023              MOVS    R3, #0
  0802F0B6  EAB2              UXTB    R2, R5
  0802F0B8  F1B2              UXTB    R1, R6
  0802F0BA  07F11000          ADD.W   R0, R7, #(unk_802F0E0 - 0x802F0D0)  ; XREF OUT: 0x0802F0E0:unk_802F0E0
  0802F0BE  D5F76AFA          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0802F0C2  0023              MOVS    R3, #0
  0802F0C4  EAB2              UXTB    R2, R5
  0802F0C6  4946              MOV     R1, R9
  0802F0C8  07F11800          ADD.W   R0, R7, #(unk_802F0E8 - 0x802F0D0)  ; XREF OUT: 0x0802F0E8:unk_802F0E8
  0802F0CC  01B0              ADD     SP, SP, #4
  0802F0CE  10E0              B       loc_802F0F2  ; XREF OUT: 0x0802F0F2:loc_802F0F2
loc_802F0F0:
  ; XREF IN: 0x0802E6A6(Code_Near_Jump), 0x0802E6FA(Code_Near_Jump)
  0802F0F0  03B0              ADD     SP, SP, #0xC
loc_802F0F2:
  ; XREF IN: 0x0802F0CE(Code_Near_Jump), 0x080301FE(Code_Near_Jump), 0x0803024A(Code_Near_Jump)
  0802F0F2  BDE8F04F          POP.W   {R4-R11,LR}
  0802F0F6  D5F74EBA          B.W     sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
