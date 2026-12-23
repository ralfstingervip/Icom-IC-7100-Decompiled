; ============================================================================
; Function: sub_805CF54
; Address:  0x0805CF54 - 0x0805D656 (size=1794 bytes, chunks=1)
; Callees (12):
;   -> 0x080306A8 (sub_8030688) [Code_Near_Call]
;   -> 0x0803AC5C (sub_803AC5C) [Code_Near_Call]
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x0802FD88 (sub_802FD88) [Code_Near_Call]
;   -> 0x08004F70 (sub_8004F70) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0802EEAC (sub_802EEAC) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x08040F64 (sub_8040F64) [Code_Near_Call]
;   -> 0x0803C0DE (sub_803C0DE) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
;   -> 0x0802F002 (sub_802F002) [Code_Near_Call]
; Strings referenced (2):
;   0x0805D690: '\x086d\x086d\x086d'
;   0x0805D69C: '   999QQQ'
; ============================================================================

sub_805CF54:
  ; XREF IN: 0x0804090C(Data_Offset)
  0805CF54  2DE9F041          PUSH.W  {R4-R8,LR}
  0805CF58  98B0              SUB     SP, SP, #0x60
  0805CF5A  0020              MOVS    R0, #0
  0805CF5C  8DF81C00          STRB.W  R0, [SP,#0x78+var_5C]
  0805CF60  0FA8              ADD     R0, SP, #0x78+var_3C
  0805CF62  0FF20871          ADR.W   R1, unk_805D66C  ; XREF OUT: 0x0805D66C:unk_805D66C
  0805CF66  2422              MOVS    R2, #0x24 ; '$'
  0805CF68  D3F79EFB          BL      loc_80306A8  ; XREF OUT: 0x080306A8:loc_80306A8
  0805CF6C  09A8              ADD     R0, SP, #0x78+var_54
  0805CF6E  0FF22071          ADR.W   R1, a6d6d6d; "\b6d\b6d\b6d"  ; XREF OUT: 0x0805D690:a6d6d6d
  0805CF72  1CC9              LDM     R1!, {R2-R4}; "\b6d\b6d\b6d"  ; XREF OUT: 0x0805D690:a6d6d6d
  0805CF74  1CC0              STM     R0!, {R2-R4}
  0805CF76  0FF22471          ADR.W   R1, a999qqq; "   999QQQ"  ; XREF OUT: 0x0805D69C:a999qqq
  0805CF7A  1CC9              LDM     R1!, {R2-R4}; "   999QQQ"  ; XREF OUT: 0x0805D69C:a999qqq
  0805CF7C  1CC0              STM     R0!, {R2-R4}
  0805CF7E  08A8              ADD     R0, SP, #0x78+var_58
  0805CF80  0FF22471          ADR.W   R1, dword_805D6A8  ; XREF OUT: 0x0805D6A8:dword_805D6A8
  0805CF84  0A68              LDR     R2, [R1]  ; XREF OUT: 0x0805D6A8:dword_805D6A8
  0805CF86  0260              STR     R2, [R0]
  0805CF88  0620              MOVS    R0, #6
  0805CF8A  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  0805CF8E  0320              MOVS    R0, #3
  0805CF90  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  0805CF94  BE20              MOVS    R0, #0xBE
  0805CF96  8DF80E00          STRB.W  R0, [SP,#0x78+var_6A]
  0805CF9A  7A20              MOVS    R0, #0x7A ; 'z'
  0805CF9C  8DF80F00          STRB.W  R0, [SP,#0x78+var_69]
  0805CFA0  0122              MOVS    R2, #1
  0805CFA2  0221              MOVS    R1, #2
  0805CFA4  03A8              ADD     R0, SP, #0x78+var_6C
  0805CFA6  DDF759FE          BL      sub_803AC5C  ; XREF OUT: 0x0803AC5C:sub_803AC5C
  0805CFAA  0720              MOVS    R0, #7
  0805CFAC  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  0805CFB0  0420              MOVS    R0, #4
  0805CFB2  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  0805CFB6  BB20              MOVS    R0, #0xBB
  0805CFB8  8DF80E00          STRB.W  R0, [SP,#0x78+var_6A]
  0805CFBC  1620              MOVS    R0, #0x16
  0805CFBE  8DF80F00          STRB.W  R0, [SP,#0x78+var_69]
  0805CFC2  2621              MOVS    R1, #0x26 ; '&'
  0805CFC4  03A8              ADD     R0, SP, #0x78+var_6C
  0805CFC6  DDF761FA          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0805CFCA  2F20              MOVS    R0, #0x2F ; '/'
  0805CFCC  8DF80E00          STRB.W  R0, [SP,#0x78+var_6A]
  0805CFD0  1A20              MOVS    R0, #0x1A
  0805CFD2  8DF80F00          STRB.W  R0, [SP,#0x78+var_69]
  0805CFD6  0720              MOVS    R0, #7
  0805CFD8  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  0805CFDC  1920              MOVS    R0, #0x19
  0805CFDE  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  0805CFE2  2621              MOVS    R1, #0x26 ; '&'
  0805CFE4  03A8              ADD     R0, SP, #0x78+var_6C
  0805CFE6  DDF751FA          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0805CFEA  3520              MOVS    R0, #0x35 ; '5'
  0805CFEC  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  0805CFF0  1920              MOVS    R0, #0x19
  0805CFF2  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  0805CFF6  2621              MOVS    R1, #0x26 ; '&'
  0805CFF8  03A8              ADD     R0, SP, #0x78+var_6C
  0805CFFA  DDF747FA          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0805CFFE  6320              MOVS    R0, #0x63 ; 'c'
  0805D000  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  0805D004  1920              MOVS    R0, #0x19
  0805D006  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  0805D00A  2621              MOVS    R1, #0x26 ; '&'
  0805D00C  03A8              ADD     R0, SP, #0x78+var_6C
  0805D00E  DDF73DFA          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0805D012  3124              MOVS    R4, #0x31 ; '1'
  0805D014  0325              MOVS    R5, #3
loc_805D016:
  ; XREF IN: 0x0805D050(Code_Near_Jump)
  0805D016  0720              MOVS    R0, #7
  0805D018  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  0805D01C  8DF80D40          STRB.W  R4, [SP,#0x78+var_6B]
  0805D020  2621              MOVS    R1, #0x26 ; '&'
  0805D022  03A8              ADD     R0, SP, #0x78+var_6C
  0805D024  DDF732FA          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0805D028  3520              MOVS    R0, #0x35 ; '5'
  0805D02A  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  0805D02E  8DF80D40          STRB.W  R4, [SP,#0x78+var_6B]
  0805D032  2621              MOVS    R1, #0x26 ; '&'
  0805D034  03A8              ADD     R0, SP, #0x78+var_6C
  0805D036  DDF729FA          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0805D03A  6320              MOVS    R0, #0x63 ; 'c'
  0805D03C  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  0805D040  8DF80D40          STRB.W  R4, [SP,#0x78+var_6B]
  0805D044  2621              MOVS    R1, #0x26 ; '&'
  0805D046  03A8              ADD     R0, SP, #0x78+var_6C
  0805D048  DDF720FA          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0805D04C  1834              ADDS    R4, #0x18
  0805D04E  6D1E              SUBS    R5, R5, #1
  0805D050  E1D1              BNE     loc_805D016  ; XREF OUT: 0x0805D016:loc_805D016
  0805D052  9120              MOVS    R0, #0x91
  0805D054  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  0805D058  1920              MOVS    R0, #0x19
  0805D05A  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  0805D05E  3120              MOVS    R0, #0x31 ; '1'
  0805D060  8DF80E00          STRB.W  R0, [SP,#0x78+var_6A]
  0805D064  6220              MOVS    R0, #0x62 ; 'b'
  0805D066  8DF80F00          STRB.W  R0, [SP,#0x78+var_69]
  0805D06A  2621              MOVS    R1, #0x26 ; '&'
  0805D06C  03A8              ADD     R0, SP, #0x78+var_6C
  0805D06E  DDF70DFA          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0805D072  0920              MOVS    R0, #9
  0805D074  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  0805D078  0620              MOVS    R0, #6
  0805D07A  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  0805D07E  1B20              MOVS    R0, #0x1B
  0805D080  8DF80E00          STRB.W  R0, [SP,#0x78+var_6A]
  0805D084  1220              MOVS    R0, #0x12
  0805D086  8DF80F00          STRB.W  R0, [SP,#0x78+var_69]
  0805D08A  2A21              MOVS    R1, #0x2A ; '*'
  0805D08C  03A8              ADD     R0, SP, #0x78+var_6C
  0805D08E  DDF7FDF9          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0805D092  0020              MOVS    R0, #0
  0805D094  8DF81A00          STRB.W  R0, [SP,#0x78+var_5E]
  0805D098  0120              MOVS    R0, #1
  0805D09A  8DF81900          STRB.W  R0, [SP,#0x78+var_5F]
  0805D09E  0720              MOVS    R0, #7
  0805D0A0  8DF81000          STRB.W  R0, [SP,#0x78+var_68]
  0805D0A4  0B20              MOVS    R0, #0xB
  0805D0A6  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  0805D0AA  0920              MOVS    R0, #9
  0805D0AC  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  0805D0B0  1720              MOVS    R0, #0x17
  0805D0B2  8DF80E00          STRB.W  R0, [SP,#0x78+var_6A]
  0805D0B6  0C20              MOVS    R0, #0xC
  0805D0B8  8DF80F00          STRB.W  R0, [SP,#0x78+var_69]
  0805D0BC  0220              MOVS    R0, #2
  0805D0BE  8DF81800          STRB.W  R0, [SP,#0x78+var_60]
  0805D0C2  78A0              ADR     R0, unk_805D2A4  ; XREF OUT: 0x0805D2A4:unk_805D2A4
  0805D0C4  0590              STR     R0, [SP,#0x78+var_64]
  0805D0C6  0020              MOVS    R0, #0
  0805D0C8  0090              STR     R0, [SP,#0x78+var_78]
  0805D0CA  0023              MOVS    R3, #0
  0805D0CC  0222              MOVS    R2, #2
  0805D0CE  0599              LDR     R1, [SP,#0x78+var_64]
  0805D0D0  9DF81000          LDRB.W  R0, [SP,#0x78+var_68]
  0805D0D4  D2F758FE          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0805D0D8  9DF80C10          LDRB.W  R1, [SP,#0x78+var_6C]
  0805D0DC  9DF80E20          LDRB.W  R2, [SP,#0x78+var_6A]
  0805D0E0  01EB5201          ADD.W   R1, R1, R2,LSR#1
  0805D0E4  C0B2              UXTB    R0, R0
  0805D0E6  A1EB5000          SUB.W   R0, R1, R0,LSR#1
  0805D0EA  8DF81C00          STRB.W  R0, [SP,#0x78+var_5C]
  0805D0EE  0020              MOVS    R0, #0
  0805D0F0  0090              STR     R0, [SP,#0x78+var_78]
  0805D0F2  9DF81030          LDRB.W  R3, [SP,#0x78+var_68]
  0805D0F6  9DF90D20          LDRSB.W R2, [SP,#0x78+var_6B]
  0805D0FA  07A9              ADD     R1, SP, #0x78+var_5C
  0805D0FC  0598              LDR     R0, [SP,#0x78+var_64]
  0805D0FE  A7F737FF          BL      sub_8004F70  ; XREF OUT: 0x08004F70:sub_8004F70
  0805D102  A520              MOVS    R0, #0xA5
  0805D104  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  0805D108  0620              MOVS    R0, #6
  0805D10A  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  0805D10E  1B20              MOVS    R0, #0x1B
  0805D110  8DF80E00          STRB.W  R0, [SP,#0x78+var_6A]
  0805D114  1220              MOVS    R0, #0x12
  0805D116  8DF80F00          STRB.W  R0, [SP,#0x78+var_69]
  0805D11A  2A21              MOVS    R1, #0x2A ; '*'
  0805D11C  03A8              ADD     R0, SP, #0x78+var_6C
  0805D11E  DDF7B5F9          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0805D122  0020              MOVS    R0, #0
  0805D124  8DF81A00          STRB.W  R0, [SP,#0x78+var_5E]
  0805D128  0120              MOVS    R0, #1
  0805D12A  8DF81900          STRB.W  R0, [SP,#0x78+var_5F]
  0805D12E  0720              MOVS    R0, #7
  0805D130  8DF81000          STRB.W  R0, [SP,#0x78+var_68]
  0805D134  A720              MOVS    R0, #0xA7
  0805D136  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  0805D13A  0920              MOVS    R0, #9
  0805D13C  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  0805D140  1720              MOVS    R0, #0x17
  0805D142  8DF80E00          STRB.W  R0, [SP,#0x78+var_6A]
  0805D146  0C20              MOVS    R0, #0xC
  0805D148  8DF80F00          STRB.W  R0, [SP,#0x78+var_69]
  0805D14C  0220              MOVS    R0, #2
  0805D14E  8DF81800          STRB.W  R0, [SP,#0x78+var_60]
  0805D152  55A0              ADR     R0, unk_805D2A8  ; XREF OUT: 0x0805D2A8:unk_805D2A8
  0805D154  0590              STR     R0, [SP,#0x78+var_64]
  0805D156  0020              MOVS    R0, #0
  0805D158  0090              STR     R0, [SP,#0x78+var_78]
  0805D15A  0346              MOV     R3, R0
  0805D15C  0222              MOVS    R2, #2
  0805D15E  0599              LDR     R1, [SP,#0x78+var_64]
  0805D160  9DF81000          LDRB.W  R0, [SP,#0x78+var_68]
  0805D164  D2F710FE          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0805D168  9DF80C10          LDRB.W  R1, [SP,#0x78+var_6C]
  0805D16C  9DF80E20          LDRB.W  R2, [SP,#0x78+var_6A]
  0805D170  01EB5201          ADD.W   R1, R1, R2,LSR#1
  0805D174  C0B2              UXTB    R0, R0
  0805D176  A1EB5000          SUB.W   R0, R1, R0,LSR#1
  0805D17A  8DF81C00          STRB.W  R0, [SP,#0x78+var_5C]
  0805D17E  0020              MOVS    R0, #0
  0805D180  0090              STR     R0, [SP,#0x78+var_78]
  0805D182  9DF81030          LDRB.W  R3, [SP,#0x78+var_68]
  0805D186  9DF90D20          LDRSB.W R2, [SP,#0x78+var_6B]
  0805D18A  07A9              ADD     R1, SP, #0x78+var_5C
  0805D18C  0598              LDR     R0, [SP,#0x78+var_64]
  0805D18E  A7F7EFFE          BL      sub_8004F70  ; XREF OUT: 0x08004F70:sub_8004F70
  0805D192  0020              MOVS    R0, #0
  0805D194  8DF81A00          STRB.W  R0, [SP,#0x78+var_5E]
  0805D198  8DF81900          STRB.W  R0, [SP,#0x78+var_5F]
  0805D19C  0720              MOVS    R0, #7
  0805D19E  8DF81000          STRB.W  R0, [SP,#0x78+var_68]
  0805D1A2  2520              MOVS    R0, #0x25 ; '%'
  0805D1A4  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  0805D1A8  0920              MOVS    R0, #9
  0805D1AA  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  0805D1AE  3C20              MOVS    R0, #0x3C ; '<'
  0805D1B0  8DF80E00          STRB.W  R0, [SP,#0x78+var_6A]
  0805D1B4  0C20              MOVS    R0, #0xC
  0805D1B6  8DF80F00          STRB.W  R0, [SP,#0x78+var_69]
  0805D1BA  0B20              MOVS    R0, #0xB
  0805D1BC  8DF81800          STRB.W  R0, [SP,#0x78+var_60]
  0805D1C0  0FF2E840          ADR.W   R0, unk_805D6AC  ; XREF OUT: 0x0805D6AC:unk_805D6AC
  0805D1C4  0590              STR     R0, [SP,#0x78+var_64]
  0805D1C6  0022              MOVS    R2, #0
  0805D1C8  04A9              ADD     R1, SP, #0x78+var_68
  0805D1CA  03A8              ADD     R0, SP, #0x78+var_6C
  0805D1CC  DDF702FA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805D1D0  0020              MOVS    R0, #0
  0805D1D2  8DF81A00          STRB.W  R0, [SP,#0x78+var_5E]
  0805D1D6  8DF81900          STRB.W  R0, [SP,#0x78+var_5F]
  0805D1DA  0320              MOVS    R0, #3
  0805D1DC  8DF81000          STRB.W  R0, [SP,#0x78+var_68]
  0805D1E0  6220              MOVS    R0, #0x62 ; 'b'
  0805D1E2  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  0805D1E6  0920              MOVS    R0, #9
  0805D1E8  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  0805D1EC  0420              MOVS    R0, #4
  0805D1EE  8DF80E00          STRB.W  R0, [SP,#0x78+var_6A]
  0805D1F2  0C20              MOVS    R0, #0xC
  0805D1F4  8DF80F00          STRB.W  R0, [SP,#0x78+var_69]
  0805D1F8  0220              MOVS    R0, #2
  0805D1FA  8DF81800          STRB.W  R0, [SP,#0x78+var_60]
  0805D1FE  2BA0              ADR     R0, unk_805D2AC  ; XREF OUT: 0x0805D2AC:unk_805D2AC
  0805D200  0590              STR     R0, [SP,#0x78+var_64]
  0805D202  0022              MOVS    R2, #0
  0805D204  04A9              ADD     R1, SP, #0x78+var_68
  0805D206  03A8              ADD     R0, SP, #0x78+var_6C
  0805D208  DDF7E4F9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805D20C  08AC              ADD     R4, SP, #0x78+var_58
  0805D20E  0622              MOVS    R2, #6
  0805D210  1521              MOVS    R1, #0x15
  0805D212  9DF82000          LDRB.W  R0, [SP,#0x78+var_58]
  0805D216  D1F749FE          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0805D21A  0622              MOVS    R2, #6
  0805D21C  1521              MOVS    R1, #0x15
  0805D21E  6078              LDRB    R0, [R4,#1]
  0805D220  D1F744FE          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0805D224  0622              MOVS    R2, #6
  0805D226  1521              MOVS    R1, #0x15
  0805D228  A078              LDRB    R0, [R4,#2]
  0805D22A  D1F73FFE          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0805D22E  0622              MOVS    R2, #6
  0805D230  1521              MOVS    R1, #0x15
  0805D232  E078              LDRB    R0, [R4,#3]
  0805D234  D1F73AFE          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0805D238  0020              MOVS    R0, #0
  0805D23A  8DF81A00          STRB.W  R0, [SP,#0x78+var_5E]
  0805D23E  8DF81900          STRB.W  R0, [SP,#0x78+var_5F]
  0805D242  0320              MOVS    R0, #3
  0805D244  8DF81000          STRB.W  R0, [SP,#0x78+var_68]
  0805D248  0920              MOVS    R0, #9
  0805D24A  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  0805D24E  0820              MOVS    R0, #8
  0805D250  8DF80E00          STRB.W  R0, [SP,#0x78+var_6A]
  0805D254  0C20              MOVS    R0, #0xC
  0805D256  8DF80F00          STRB.W  R0, [SP,#0x78+var_69]
  0805D25A  0120              MOVS    R0, #1
  0805D25C  8DF81800          STRB.W  R0, [SP,#0x78+var_60]
  0805D260  0025              MOVS    R5, #0
  0805D262  DFF80444          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x0805D668:off_805D668, 0x20001044:unk_20001044
  0805D266  2646              MOV     R6, R4
  0805D268  08AF              ADD     R7, SP, #0x78+var_58
loc_805D26A:
  ; XREF IN: 0x0805D2D6(Code_Near_Jump)
  0805D26A  94F84F02          LDRB.W  R0, [R4,#(byte_20001293 - 0x20001044)]  ; XREF OUT: 0x20001293:byte_20001293
  0805D26E  411E              SUBS    R1, R0, #1
  0805D270  0429              CMP     R1, #4
  0805D272  1DD2              BCS     loc_805D2B0  ; XREF OUT: 0x0805D2B0:loc_805D2B0
  0805D274  A942              CMP     R1, R5
  0805D276  1BD1              BNE     loc_805D2B0  ; XREF OUT: 0x0805D2B0:loc_805D2B0
  0805D278  08A9              ADD     R1, SP, #0x78+var_58
  0805D27A  4018              ADDS    R0, R0, R1
  0805D27C  10F8010C          LDRB.W  R0, [R0,#-1]
  0805D280  401E              SUBS    R0, R0, #1
  0805D282  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  0805D286  0920              MOVS    R0, #9
  0805D288  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  0805D28C  0820              MOVS    R0, #8
  0805D28E  8DF80E00          STRB.W  R0, [SP,#0x78+var_6A]
  0805D292  0B20              MOVS    R0, #0xB
  0805D294  8DF80F00          STRB.W  R0, [SP,#0x78+var_69]
  0805D298  2521              MOVS    R1, #0x25 ; '%'
  0805D29A  03A8              ADD     R0, SP, #0x78+var_6C
  0805D29C  DDF7F6F8          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0805D2A0  15E0              B       loc_805D2CE  ; XREF OUT: 0x0805D2CE:loc_805D2CE
loc_805D2B0:
  ; XREF IN: 0x0805D272(Code_Near_Jump), 0x0805D276(Code_Near_Jump)
  0805D2B0  96F85002          LDRB.W  R0, [R6,#0x250]
  0805D2B4  58B1              CBZ     R0, loc_805D2CE  ; XREF OUT: 0x0805D2CE:loc_805D2CE
  0805D2B6  3878              LDRB    R0, [R7]
  0805D2B8  401E              SUBS    R0, R0, #1
  0805D2BA  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  0805D2BE  06F25020          ADDW    R0, R6, #0x250
  0805D2C2  0590              STR     R0, [SP,#0x78+var_64]
  0805D2C4  0022              MOVS    R2, #0
  0805D2C6  04A9              ADD     R1, SP, #0x78+var_68
  0805D2C8  03A8              ADD     R0, SP, #0x78+var_6C
  0805D2CA  DDF783F9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_805D2CE:
  ; XREF IN: 0x0805D2A0(Code_Near_Jump), 0x0805D2B4(Code_Near_Jump)
  0805D2CE  6D1C              ADDS    R5, R5, #1
  0805D2D0  7F1C              ADDS    R7, R7, #1
  0805D2D2  761C              ADDS    R6, R6, #1
  0805D2D4  042D              CMP     R5, #4
  0805D2D6  C8DB              BLT     loc_805D26A  ; XREF OUT: 0x0805D26A:loc_805D26A
  0805D2D8  0020              MOVS    R0, #0
  0805D2DA  8DF81A00          STRB.W  R0, [SP,#0x78+var_5E]
  0805D2DE  0120              MOVS    R0, #1
  0805D2E0  8DF81900          STRB.W  R0, [SP,#0x78+var_5F]
  0805D2E4  0320              MOVS    R0, #3
  0805D2E6  8DF81000          STRB.W  R0, [SP,#0x78+var_68]
  0805D2EA  09AD              ADD     R5, SP, #0x78+var_54
  0805D2EC  0CAE              ADD     R6, SP, #0x78+var_48
  0805D2EE  0FAF              ADD     R7, SP, #0x78+var_3C
  0805D2F0  8046              MOV     R8, R0
loc_805D2F2:
  ; XREF IN: 0x0805D38C(Code_Near_Jump)
  0805D2F2  15F8010B          LDRB.W  R0, [R5],#1
  0805D2F6  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  0805D2FA  16F8010B          LDRB.W  R0, [R6],#1
  0805D2FE  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  0805D302  2D20              MOVS    R0, #0x2D ; '-'
  0805D304  8DF80E00          STRB.W  R0, [SP,#0x78+var_6A]
  0805D308  0C20              MOVS    R0, #0xC
  0805D30A  8DF80F00          STRB.W  R0, [SP,#0x78+var_69]
  0805D30E  0120              MOVS    R0, #1
  0805D310  8DF81800          STRB.W  R0, [SP,#0x78+var_60]
  0805D314  57F8040B          LDR.W   R0, [R7],#4
  0805D318  0590              STR     R0, [SP,#0x78+var_64]
  0805D31A  0022              MOVS    R2, #0
  0805D31C  04A9              ADD     R1, SP, #0x78+var_68
  0805D31E  03A8              ADD     R0, SP, #0x78+var_6C
  0805D320  DDF758F9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805D324  15F8010B          LDRB.W  R0, [R5],#1
  0805D328  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  0805D32C  16F8010B          LDRB.W  R0, [R6],#1
  0805D330  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  0805D334  2D20              MOVS    R0, #0x2D ; '-'
  0805D336  8DF80E00          STRB.W  R0, [SP,#0x78+var_6A]
  0805D33A  0C20              MOVS    R0, #0xC
  0805D33C  8DF80F00          STRB.W  R0, [SP,#0x78+var_69]
  0805D340  0120              MOVS    R0, #1
  0805D342  8DF81800          STRB.W  R0, [SP,#0x78+var_60]
  0805D346  57F8040B          LDR.W   R0, [R7],#4
  0805D34A  0590              STR     R0, [SP,#0x78+var_64]
  0805D34C  0022              MOVS    R2, #0
  0805D34E  04A9              ADD     R1, SP, #0x78+var_68
  0805D350  03A8              ADD     R0, SP, #0x78+var_6C
  0805D352  DDF73FF9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805D356  15F8010B          LDRB.W  R0, [R5],#1
  0805D35A  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  0805D35E  16F8010B          LDRB.W  R0, [R6],#1
  0805D362  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  0805D366  2D20              MOVS    R0, #0x2D ; '-'
  0805D368  8DF80E00          STRB.W  R0, [SP,#0x78+var_6A]
  0805D36C  0C20              MOVS    R0, #0xC
  0805D36E  8DF80F00          STRB.W  R0, [SP,#0x78+var_69]
  0805D372  0120              MOVS    R0, #1
  0805D374  8DF81800          STRB.W  R0, [SP,#0x78+var_60]
  0805D378  57F8040B          LDR.W   R0, [R7],#4
  0805D37C  0590              STR     R0, [SP,#0x78+var_64]
  0805D37E  0022              MOVS    R2, #0
  0805D380  04A9              ADD     R1, SP, #0x78+var_68
  0805D382  03A8              ADD     R0, SP, #0x78+var_6C
  0805D384  DDF726F9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805D388  B8F10108          SUBS.W  R8, R8, #1
  0805D38C  B1D1              BNE     loc_805D2F2  ; XREF OUT: 0x0805D2F2:loc_805D2F2
  0805D38E  9DF82500          LDRB.W  R0, [SP,#0x78+var_53]
  0805D392  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  0805D396  9DF82000          LDRB.W  R0, [SP,#0x78+var_58]
  0805D39A  401E              SUBS    R0, R0, #1
  0805D39C  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  0805D3A0  2D20              MOVS    R0, #0x2D ; '-'
  0805D3A2  8DF80E00          STRB.W  R0, [SP,#0x78+var_6A]
  0805D3A6  0C20              MOVS    R0, #0xC
  0805D3A8  8DF80F00          STRB.W  R0, [SP,#0x78+var_69]
  0805D3AC  0120              MOVS    R0, #1
  0805D3AE  8DF81800          STRB.W  R0, [SP,#0x78+var_60]
  0805D3B2  AAA0              ADR     R0, unk_805D65C  ; XREF OUT: 0x0805D65C:unk_805D65C
  0805D3B4  0590              STR     R0, [SP,#0x78+var_64]
  0805D3B6  0022              MOVS    R2, #0
  0805D3B8  04A9              ADD     R1, SP, #0x78+var_68
  0805D3BA  03A8              ADD     R0, SP, #0x78+var_6C
  0805D3BC  DDF70AF9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805D3C0  04F24F25          ADDW    R5, R4, #0x24F
  0805D3C4  6879              LDRB    R0, [R5,#(byte_20001298 - 0x20001293)]  ; XREF OUT: 0x20001298:byte_20001298
  0805D3C6  0128              CMP     R0, #1
  0805D3C8  22D1              BNE     loc_805D410  ; XREF OUT: 0x0805D410:loc_805D410
  0805D3CA  0020              MOVS    R0, #0
  0805D3CC  8DF81A00          STRB.W  R0, [SP,#0x78+var_5E]
  0805D3D0  0220              MOVS    R0, #2
  0805D3D2  8DF81900          STRB.W  R0, [SP,#0x78+var_5F]
  0805D3D6  0720              MOVS    R0, #7
  0805D3D8  8DF81000          STRB.W  R0, [SP,#0x78+var_68]
  0805D3DC  8C20              MOVS    R0, #0x8C
  0805D3DE  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  0805D3E2  0920              MOVS    R0, #9
  0805D3E4  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  0805D3E8  1820              MOVS    R0, #0x18
  0805D3EA  8DF80E00          STRB.W  R0, [SP,#0x78+var_6A]
  0805D3EE  0C20              MOVS    R0, #0xC
  0805D3F0  8DF80F00          STRB.W  R0, [SP,#0x78+var_69]
  0805D3F4  04F25524          ADDW    R4, R4, #0x255
  0805D3F8  0421              MOVS    R1, #4
  0805D3FA  2046              MOV     R0, R4
  0805D3FC  D2F794FC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805D400  8DF81800          STRB.W  R0, [SP,#0x78+var_60]
  0805D404  0594              STR     R4, [SP,#0x78+var_64]
  0805D406  0022              MOVS    R2, #0
  0805D408  04A9              ADD     R1, SP, #0x78+var_68
  0805D40A  03A8              ADD     R0, SP, #0x78+var_6C
  0805D40C  DDF7E2F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_805D410:
  ; XREF IN: 0x0805D3C8(Code_Near_Jump)
  0805D410  9420              MOVS    R0, #0x94
  0805D412  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  0805D416  1B20              MOVS    R0, #0x1B
  0805D418  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  0805D41C  2B20              MOVS    R0, #0x2B ; '+'
  0805D41E  8DF80E00          STRB.W  R0, [SP,#0x78+var_6A]
  0805D422  1620              MOVS    R0, #0x16
  0805D424  8DF80F00          STRB.W  R0, [SP,#0x78+var_69]
  0805D428  2A21              MOVS    R1, #0x2A ; '*'
  0805D42A  03A8              ADD     R0, SP, #0x78+var_6C
  0805D42C  DDF72EF8          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0805D430  0020              MOVS    R0, #0
  0805D432  8DF81A00          STRB.W  R0, [SP,#0x78+var_5E]
  0805D436  0120              MOVS    R0, #1
  0805D438  8DF81900          STRB.W  R0, [SP,#0x78+var_5F]
  0805D43C  0320              MOVS    R0, #3
  0805D43E  8DF81000          STRB.W  R0, [SP,#0x78+var_68]
  0805D442  9620              MOVS    R0, #0x96
  0805D444  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  0805D448  2020              MOVS    R0, #0x20 ; ' '
  0805D44A  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  0805D44E  2720              MOVS    R0, #0x27 ; '''
  0805D450  8DF80E00          STRB.W  R0, [SP,#0x78+var_6A]
  0805D454  0C20              MOVS    R0, #0xC
  0805D456  8DF80F00          STRB.W  R0, [SP,#0x78+var_69]
  0805D45A  81A4              ADR     R4, unk_805D660  ; XREF OUT: 0x0805D660:unk_805D660
  0805D45C  0421              MOVS    R1, #4
  0805D45E  2046              MOV     R0, R4
  0805D460  E3F780FD          BL      sub_8040F64  ; XREF OUT: 0x08040F64:sub_8040F64
  0805D464  8DF81800          STRB.W  R0, [SP,#0x78+var_60]
  0805D468  0594              STR     R4, [SP,#0x78+var_64]
  0805D46A  0022              MOVS    R2, #0
  0805D46C  04A9              ADD     R1, SP, #0x78+var_68
  0805D46E  03A8              ADD     R0, SP, #0x78+var_6C
  0805D470  DDF7B0F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805D474  9420              MOVS    R0, #0x94
  0805D476  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  0805D47A  4B20              MOVS    R0, #0x4B ; 'K'
  0805D47C  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  0805D480  2B20              MOVS    R0, #0x2B ; '+'
  0805D482  8DF80E00          STRB.W  R0, [SP,#0x78+var_6A]
  0805D486  1620              MOVS    R0, #0x16
  0805D488  8DF80F00          STRB.W  R0, [SP,#0x78+var_69]
  0805D48C  2A21              MOVS    R1, #0x2A ; '*'
  0805D48E  03A8              ADD     R0, SP, #0x78+var_6C
  0805D490  DCF7FCFF          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0805D494  0020              MOVS    R0, #0
  0805D496  8DF81A00          STRB.W  R0, [SP,#0x78+var_5E]
  0805D49A  0120              MOVS    R0, #1
  0805D49C  8DF81900          STRB.W  R0, [SP,#0x78+var_5F]
  0805D4A0  0320              MOVS    R0, #3
  0805D4A2  8DF81000          STRB.W  R0, [SP,#0x78+var_68]
  0805D4A6  9620              MOVS    R0, #0x96
  0805D4A8  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  0805D4AC  5020              MOVS    R0, #0x50 ; 'P'
  0805D4AE  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  0805D4B2  2720              MOVS    R0, #0x27 ; '''
  0805D4B4  8DF80E00          STRB.W  R0, [SP,#0x78+var_6A]
  0805D4B8  0C20              MOVS    R0, #0xC
  0805D4BA  8DF80F00          STRB.W  R0, [SP,#0x78+var_69]
  0805D4BE  69A4              ADR     R4, unk_805D664  ; XREF OUT: 0x0805D664:unk_805D664
  0805D4C0  0421              MOVS    R1, #4
  0805D4C2  2046              MOV     R0, R4
  0805D4C4  E3F74EFD          BL      sub_8040F64  ; XREF OUT: 0x08040F64:sub_8040F64
  0805D4C8  8DF81800          STRB.W  R0, [SP,#0x78+var_60]
  0805D4CC  0594              STR     R4, [SP,#0x78+var_64]
  0805D4CE  0022              MOVS    R2, #0
  0805D4D0  04A9              ADD     R1, SP, #0x78+var_68
  0805D4D2  03A8              ADD     R0, SP, #0x78+var_6C
  0805D4D4  DDF77EF8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805D4D8  0420              MOVS    R0, #4
  0805D4DA  0290              STR     R0, [SP,#0x78+var_70]
  0805D4DC  0C20              MOVS    R0, #0xC
  0805D4DE  0190              STR     R0, [SP,#0x78+var_74]
  0805D4E0  5D48              LDR     R0, =unk_804BDCC  ; XREF OUT: 0x0804BDCC:unk_804BDCC, 0x0805D658:off_805D658
  0805D4E2  0090              STR     R0, [SP,#0x78+var_78]
  0805D4E4  1623              MOVS    R3, #0x16
  0805D4E6  2B22              MOVS    R2, #0x2B ; '+'
  0805D4E8  6321              MOVS    R1, #0x63 ; 'c'
  0805D4EA  9420              MOVS    R0, #0x94
  0805D4EC  DEF7F7FD          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  0805D4F0  A87A              LDRB    R0, [R5,#(byte_2000129D - 0x20001293)]  ; XREF OUT: 0x2000129D:byte_2000129D
  0805D4F2  7028              CMP     R0, #0x70 ; 'p'
  0805D4F4  0CD1              BNE     loc_805D510  ; XREF OUT: 0x0805D510:loc_805D510
  0805D4F6  0120              MOVS    R0, #1
  0805D4F8  0090              STR     R0, [SP,#0x78+var_78]
  0805D4FA  0E23              MOVS    R3, #0xE
  0805D4FC  1722              MOVS    R2, #0x17
  0805D4FE  0821              MOVS    R1, #8
  0805D500  0B20              MOVS    R0, #0xB
  0805D502  D2F771FB          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0805D506  1223              MOVS    R3, #0x12
  0805D508  1B22              MOVS    R2, #0x1B
  0805D50A  0621              MOVS    R1, #6
  0805D50C  0920              MOVS    R0, #9
  0805D50E  9DE0              B       loc_805D64C  ; XREF OUT: 0x0805D64C:loc_805D64C
loc_805D510:
  ; XREF IN: 0x0805D4F4(Code_Near_Jump)
  0805D510  7128              CMP     R0, #0x71 ; 'q'
  0805D512  0CD1              BNE     loc_805D52E  ; XREF OUT: 0x0805D52E:loc_805D52E
  0805D514  0120              MOVS    R0, #1
  0805D516  0090              STR     R0, [SP,#0x78+var_78]
  0805D518  0E23              MOVS    R3, #0xE
  0805D51A  1722              MOVS    R2, #0x17
  0805D51C  0821              MOVS    R1, #8
  0805D51E  A720              MOVS    R0, #0xA7
  0805D520  D2F762FB          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0805D524  1223              MOVS    R3, #0x12
  0805D526  1B22              MOVS    R2, #0x1B
  0805D528  0621              MOVS    R1, #6
  0805D52A  A520              MOVS    R0, #0xA5
  0805D52C  8EE0              B       loc_805D64C  ; XREF OUT: 0x0805D64C:loc_805D64C
loc_805D52E:
  ; XREF IN: 0x0805D512(Code_Near_Jump)
  0805D52E  6528              CMP     R0, #0x65 ; 'e'
  0805D530  08D1              BNE     loc_805D544  ; XREF OUT: 0x0805D544:loc_805D544
  0805D532  0120              MOVS    R0, #1
  0805D534  0090              STR     R0, [SP,#0x78+var_78]
  0805D536  1823              MOVS    R3, #0x18
  0805D538  2D22              MOVS    R2, #0x2D ; '-'
  0805D53A  1A21              MOVS    R1, #0x1A
  0805D53C  0820              MOVS    R0, #8
  0805D53E  D2F753FB          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0805D542  85E0              B       loc_805D650  ; XREF OUT: 0x0805D650:loc_805D650
loc_805D544:
  ; XREF IN: 0x0805D530(Code_Near_Jump)
  0805D544  6628              CMP     R0, #0x66 ; 'f'
  0805D546  05D1              BNE     loc_805D554  ; XREF OUT: 0x0805D554:loc_805D554
  0805D548  0120              MOVS    R0, #1
  0805D54A  0090              STR     R0, [SP,#0x78+var_78]
  0805D54C  1823              MOVS    R3, #0x18
  0805D54E  2D22              MOVS    R2, #0x2D ; '-'
  0805D550  1A21              MOVS    R1, #0x1A
  0805D552  4DE0              B       loc_805D5F0  ; XREF OUT: 0x0805D5F0:loc_805D5F0
loc_805D554:
  ; XREF IN: 0x0805D546(Code_Near_Jump)
  0805D554  6728              CMP     R0, #0x67 ; 'g'
  0805D556  08D1              BNE     loc_805D56A  ; XREF OUT: 0x0805D56A:loc_805D56A
  0805D558  0120              MOVS    R0, #1
  0805D55A  0090              STR     R0, [SP,#0x78+var_78]
  0805D55C  1823              MOVS    R3, #0x18
  0805D55E  2D22              MOVS    R2, #0x2D ; '-'
  0805D560  1A21              MOVS    R1, #0x1A
  0805D562  6420              MOVS    R0, #0x64 ; 'd'
  0805D564  D2F740FB          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0805D568  72E0              B       loc_805D650  ; XREF OUT: 0x0805D650:loc_805D650
loc_805D56A:
  ; XREF IN: 0x0805D556(Code_Near_Jump)
  0805D56A  6828              CMP     R0, #0x68 ; 'h'
  0805D56C  08D1              BNE     loc_805D580  ; XREF OUT: 0x0805D580:loc_805D580
  0805D56E  0120              MOVS    R0, #1
  0805D570  0090              STR     R0, [SP,#0x78+var_78]
  0805D572  1723              MOVS    R3, #0x17
  0805D574  2D22              MOVS    R2, #0x2D ; '-'
  0805D576  3221              MOVS    R1, #0x32 ; '2'
  0805D578  0820              MOVS    R0, #8
  0805D57A  D2F735FB          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0805D57E  67E0              B       loc_805D650  ; XREF OUT: 0x0805D650:loc_805D650
loc_805D580:
  ; XREF IN: 0x0805D56C(Code_Near_Jump)
  0805D580  6928              CMP     R0, #0x69 ; 'i'
  0805D582  05D1              BNE     loc_805D590  ; XREF OUT: 0x0805D590:loc_805D590
  0805D584  0120              MOVS    R0, #1
  0805D586  0090              STR     R0, [SP,#0x78+var_78]
  0805D588  1723              MOVS    R3, #0x17
  0805D58A  2D22              MOVS    R2, #0x2D ; '-'
  0805D58C  3221              MOVS    R1, #0x32 ; '2'
  0805D58E  2FE0              B       loc_805D5F0  ; XREF OUT: 0x0805D5F0:loc_805D5F0
loc_805D590:
  ; XREF IN: 0x0805D582(Code_Near_Jump)
  0805D590  6A28              CMP     R0, #0x6A ; 'j'
  0805D592  08D1              BNE     loc_805D5A6  ; XREF OUT: 0x0805D5A6:loc_805D5A6
  0805D594  0120              MOVS    R0, #1
  0805D596  0090              STR     R0, [SP,#0x78+var_78]
  0805D598  1723              MOVS    R3, #0x17
  0805D59A  2D22              MOVS    R2, #0x2D ; '-'
  0805D59C  3221              MOVS    R1, #0x32 ; '2'
  0805D59E  6420              MOVS    R0, #0x64 ; 'd'
  0805D5A0  D2F722FB          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0805D5A4  54E0              B       loc_805D650  ; XREF OUT: 0x0805D650:loc_805D650
loc_805D5A6:
  ; XREF IN: 0x0805D592(Code_Near_Jump)
  0805D5A6  6B28              CMP     R0, #0x6B ; 'k'
  0805D5A8  08D1              BNE     loc_805D5BC  ; XREF OUT: 0x0805D5BC:loc_805D5BC
  0805D5AA  0120              MOVS    R0, #1
  0805D5AC  0090              STR     R0, [SP,#0x78+var_78]
  0805D5AE  1723              MOVS    R3, #0x17
  0805D5B0  2D22              MOVS    R2, #0x2D ; '-'
  0805D5B2  4A21              MOVS    R1, #0x4A ; 'J'
  0805D5B4  0820              MOVS    R0, #8
  0805D5B6  D2F717FB          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0805D5BA  49E0              B       loc_805D650  ; XREF OUT: 0x0805D650:loc_805D650
loc_805D5BC:
  ; XREF IN: 0x0805D5A8(Code_Near_Jump)
  0805D5BC  6C28              CMP     R0, #0x6C ; 'l'
  0805D5BE  05D1              BNE     loc_805D5CC  ; XREF OUT: 0x0805D5CC:loc_805D5CC
  0805D5C0  0120              MOVS    R0, #1
  0805D5C2  0090              STR     R0, [SP,#0x78+var_78]
  0805D5C4  1723              MOVS    R3, #0x17
  0805D5C6  2D22              MOVS    R2, #0x2D ; '-'
  0805D5C8  4A21              MOVS    R1, #0x4A ; 'J'
  0805D5CA  11E0              B       loc_805D5F0  ; XREF OUT: 0x0805D5F0:loc_805D5F0
loc_805D5CC:
  ; XREF IN: 0x0805D5BE(Code_Near_Jump)
  0805D5CC  6D28              CMP     R0, #0x6D ; 'm'
  0805D5CE  08D1              BNE     loc_805D5E2  ; XREF OUT: 0x0805D5E2:loc_805D5E2
  0805D5D0  0120              MOVS    R0, #1
  0805D5D2  0090              STR     R0, [SP,#0x78+var_78]
  0805D5D4  1723              MOVS    R3, #0x17
  0805D5D6  2D22              MOVS    R2, #0x2D ; '-'
  0805D5D8  4A21              MOVS    R1, #0x4A ; 'J'
  0805D5DA  6420              MOVS    R0, #0x64 ; 'd'
  0805D5DC  D2F704FB          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0805D5E0  36E0              B       loc_805D650  ; XREF OUT: 0x0805D650:loc_805D650
loc_805D5E2:
  ; XREF IN: 0x0805D5CE(Code_Near_Jump)
  0805D5E2  6E28              CMP     R0, #0x6E ; 'n'
  0805D5E4  08D1              BNE     loc_805D5F8  ; XREF OUT: 0x0805D5F8:loc_805D5F8
  0805D5E6  0120              MOVS    R0, #1
  0805D5E8  0090              STR     R0, [SP,#0x78+var_78]
  0805D5EA  1823              MOVS    R3, #0x18
  0805D5EC  2D22              MOVS    R2, #0x2D ; '-'
  0805D5EE  6221              MOVS    R1, #0x62 ; 'b'
loc_805D5F0:
  ; XREF IN: 0x0805D552(Code_Near_Jump), 0x0805D58E(Code_Near_Jump), 0x0805D5CA(Code_Near_Jump)
  0805D5F0  3620              MOVS    R0, #0x36 ; '6'
  0805D5F2  D2F7F9FA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0805D5F6  2BE0              B       loc_805D650  ; XREF OUT: 0x0805D650:loc_805D650
loc_805D5F8:
  ; XREF IN: 0x0805D5E4(Code_Near_Jump)
  0805D5F8  7228              CMP     R0, #0x72 ; 'r'
  0805D5FA  0BD1              BNE     loc_805D614  ; XREF OUT: 0x0805D614:loc_805D614
  0805D5FC  0120              MOVS    R0, #1
  0805D5FE  0090              STR     R0, [SP,#0x78+var_78]
  0805D600  1223              MOVS    R3, #0x12
  0805D602  2722              MOVS    R2, #0x27 ; '''
  0805D604  1D21              MOVS    R1, #0x1D
  0805D606  9620              MOVS    R0, #0x96
  0805D608  D2F7EEFA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0805D60C  1623              MOVS    R3, #0x16
  0805D60E  2B22              MOVS    R2, #0x2B ; '+'
  0805D610  1B21              MOVS    R1, #0x1B
  0805D612  1AE0              B       loc_805D64A  ; XREF OUT: 0x0805D64A:loc_805D64A
loc_805D614:
  ; XREF IN: 0x0805D5FA(Code_Near_Jump)
  0805D614  7328              CMP     R0, #0x73 ; 's'
  0805D616  0BD1              BNE     loc_805D630  ; XREF OUT: 0x0805D630:loc_805D630
  0805D618  0120              MOVS    R0, #1
  0805D61A  0090              STR     R0, [SP,#0x78+var_78]
  0805D61C  1223              MOVS    R3, #0x12
  0805D61E  2722              MOVS    R2, #0x27 ; '''
  0805D620  4D21              MOVS    R1, #0x4D ; 'M'
  0805D622  9620              MOVS    R0, #0x96
  0805D624  D2F7E0FA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0805D628  1623              MOVS    R3, #0x16
  0805D62A  2B22              MOVS    R2, #0x2B ; '+'
  0805D62C  4B21              MOVS    R1, #0x4B ; 'K'
  0805D62E  0CE0              B       loc_805D64A  ; XREF OUT: 0x0805D64A:loc_805D64A
loc_805D630:
  ; XREF IN: 0x0805D616(Code_Near_Jump)
  0805D630  7428              CMP     R0, #0x74 ; 't'
  0805D632  0DD1              BNE     loc_805D650  ; XREF OUT: 0x0805D650:loc_805D650
  0805D634  0120              MOVS    R0, #1
  0805D636  0090              STR     R0, [SP,#0x78+var_78]
  0805D638  1223              MOVS    R3, #0x12
  0805D63A  2722              MOVS    R2, #0x27 ; '''
  0805D63C  6521              MOVS    R1, #0x65 ; 'e'
  0805D63E  9620              MOVS    R0, #0x96
  0805D640  D2F7D2FA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0805D644  1623              MOVS    R3, #0x16
  0805D646  2B22              MOVS    R2, #0x2B ; '+'
  0805D648  6321              MOVS    R1, #0x63 ; 'c'
loc_805D64A:
  ; XREF IN: 0x0805D612(Code_Near_Jump), 0x0805D62E(Code_Near_Jump)
  0805D64A  9420              MOVS    R0, #0x94
loc_805D64C:
  ; XREF IN: 0x0805D50E(Code_Near_Jump), 0x0805D52C(Code_Near_Jump)
  0805D64C  D1F7D9FC          BL      sub_802F002  ; XREF OUT: 0x0802F002:sub_802F002
loc_805D650:
  ; XREF IN: 0x0805D542(Code_Near_Jump), 0x0805D568(Code_Near_Jump), 0x0805D57E(Code_Near_Jump), 0x0805D5A4(Code_Near_Jump), 0x0805D5BA(Code_Near_Jump), 0x0805D5E0(Code_Near_Jump), 0x0805D5F6(Code_Near_Jump), 0x0805D632(Code_Near_Jump)
  0805D650  18B0              ADD     SP, SP, #0x60 ; '`'
  0805D652  BDE8F081          POP.W   {R4-R8,PC}
