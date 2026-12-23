; ============================================================================
; Function: sub_803FD7C
; Address:  0x0803FD7C - 0x080400EC (size=880 bytes, chunks=1)
; Callers (1):
;   <- 0x0804010C (sub_80400F0) [Code_Near_Jump]
; Callees (3):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0802E7BC (sub_802E7BC) [Code_Near_Call]
; Strings referenced (3):
;   0x0804050C: 'ALT:'
;   0x0804052C: 'SPEED:'
;   0x0804053C: 'TIME:'
; ============================================================================

sub_803FD7C:
  ; XREF IN: 0x0804010C(Code_Near_Jump)
  0803FD7C  30B5              PUSH    {R4,R5,LR}
  0803FD7E  87B0              SUB     SP, SP, #0x1C
  0803FD80  0546              MOV     R5, R0
  0803FD82  0C00              MOVS    R4, R1
  0803FD84  00F0B081          BEQ.W   loc_80400E8  ; XREF OUT: 0x080400E8:loc_80400E8
  0803FD88  5A20              MOVS    R0, #0x5A ; 'Z'
  0803FD8A  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803FD8E  1420              MOVS    R0, #0x14
  0803FD90  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803FD94  3C20              MOVS    R0, #0x3C ; '<'
  0803FD96  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803FD9A  0C20              MOVS    R0, #0xC
  0803FD9C  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0803FDA0  0220              MOVS    R0, #2
  0803FDA2  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803FDA6  0020              MOVS    R0, #0
  0803FDA8  8DF81600          STRB.W  R0, [SP,#0x28+var_12]
  0803FDAC  0720              MOVS    R0, #7
  0803FDAE  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803FDB2  0A21              MOVS    R1, #0xA
  0803FDB4  A01D              ADDS    R0, R4, #6
  0803FDB6  EFF7B7FF          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803FDBA  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803FDBE  04F20600          ADDW    R0, R4, #6
  0803FDC2  0490              STR     R0, [SP,#0x28+var_18]
  0803FDC4  0022              MOVS    R2, #0
  0803FDC6  03A9              ADD     R1, SP, #0x28+var_1C
  0803FDC8  02A8              ADD     R0, SP, #0x28+var_20
  0803FDCA  FAF703FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803FDCE  5420              MOVS    R0, #0x54 ; 'T'
  0803FDD0  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803FDD4  2220              MOVS    R0, #0x22 ; '"'
  0803FDD6  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803FDDA  4220              MOVS    R0, #0x42 ; 'B'
  0803FDDC  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803FDE0  0220              MOVS    R0, #2
  0803FDE2  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803FDE6  0720              MOVS    R0, #7
  0803FDE8  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803FDEC  0B21              MOVS    R1, #0xB
  0803FDEE  04F11000          ADD.W   R0, R4, #0x10
  0803FDF2  EFF799FF          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803FDF6  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803FDFA  04F11000          ADD.W   R0, R4, #0x10
  0803FDFE  0490              STR     R0, [SP,#0x28+var_18]
  0803FE00  0022              MOVS    R2, #0
  0803FE02  03A9              ADD     R1, SP, #0x28+var_1C
loc_803FE04:
  ; XREF IN: 0x0803FCE4(Data_Read)
  0803FE04  02A8              ADD     R0, SP, #0x28+var_20
  0803FE06  FAF7E5FB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803FE0A  5A20              MOVS    R0, #0x5A ; 'Z'
  0803FE0C  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803FE10  3020              MOVS    R0, #0x30 ; '0'
  0803FE12  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803FE16  1220              MOVS    R0, #0x12
  0803FE18  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803FE1C  0220              MOVS    R0, #2
  0803FE1E  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803FE22  0720              MOVS    R0, #7
  0803FE24  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803FE28  0320              MOVS    R0, #3
  0803FE2A  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803FE2E  E2A0              ADR     R0, sub_80401B8  ; XREF OUT: 0x080401B8:sub_80401B8
  0803FE30  0490              STR     R0, [SP,#0x28+var_18]
  0803FE32  0022              MOVS    R2, #0
  0803FE34  03A9              ADD     R1, SP, #0x28+var_1C
  0803FE36  02A8              ADD     R0, SP, #0x28+var_20
  0803FE38  FAF7CCFB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803FE3C  7020              MOVS    R0, #0x70 ; 'p'
  0803FE3E  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803FE42  3020              MOVS    R0, #0x30 ; '0'
  0803FE44  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803FE48  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803FE4C  0020              MOVS    R0, #0
  0803FE4E  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803FE52  0720              MOVS    R0, #7
  0803FE54  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803FE58  0621              MOVS    R1, #6
  0803FE5A  04F11B00          ADD.W   R0, R4, #0x1B
  0803FE5E  EFF763FF          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803FE62  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803FE66  04F21B00          ADDW    R0, R4, #0x1B
  0803FE6A  0490              STR     R0, [SP,#0x28+var_18]
  0803FE6C  0022              MOVS    R2, #0
  0803FE6E  03A9              ADD     R1, SP, #0x28+var_1C
  0803FE70  02A8              ADD     R0, SP, #0x28+var_20
  0803FE72  FAF7AFFB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803FE76  4E20              MOVS    R0, #0x4E ; 'N'
  0803FE78  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803FE7C  3D20              MOVS    R0, #0x3D ; '='
  0803FE7E  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803FE82  1E20              MOVS    R0, #0x1E
  0803FE84  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803FE88  0220              MOVS    R0, #2
  0803FE8A  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803FE8E  0720              MOVS    R0, #7
  0803FE90  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803FE94  032D              CMP     R5, #3
  0803FE96  02BF              ITTT EQ
  0803FE98  0420              MOVEQ   R0, #4
  0803FE9A  8DF81400          STRBEQ.W R0, [SP,#0x28+var_14]
  0803FE9E  0FF26C60          ADREQ.W R0, aAlt_0; "ALT:"  ; XREF OUT: 0x0804050C:aAlt_0
  0803FEA2  04D0              BEQ     loc_803FEAE  ; XREF OUT: 0x0803FEAE:loc_803FEAE
  0803FEA4  0520              MOVS    R0, #5
  0803FEA6  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803FEAA  0FF26860          ADR.W   R0, unk_8040514  ; XREF OUT: 0x08040514:unk_8040514
loc_803FEAE:
  ; XREF IN: 0x0803FEA2(Code_Near_Jump)
  0803FEAE  0490              STR     R0, [SP,#0x28+var_18]
  0803FEB0  0022              MOVS    R2, #0
  0803FEB2  03A9              ADD     R1, SP, #0x28+var_1C
  0803FEB4  02A8              ADD     R0, SP, #0x28+var_20
  0803FEB6  FAF78DFB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803FEBA  7020              MOVS    R0, #0x70 ; 'p'
  0803FEBC  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803FEC0  3D20              MOVS    R0, #0x3D ; '='
  0803FEC2  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803FEC6  3020              MOVS    R0, #0x30 ; '0'
  0803FEC8  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803FECC  0020              MOVS    R0, #0
  0803FECE  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803FED2  0720              MOVS    R0, #7
  0803FED4  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803FED8  0821              MOVS    R1, #8
  0803FEDA  04F12600          ADD.W   R0, R4, #0x26 ; '&'
  0803FEDE  EFF723FF          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803FEE2  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803FEE6  04F22600          ADDW    R0, R4, #0x26 ; '&'
  0803FEEA  0490              STR     R0, [SP,#0x28+var_18]
  0803FEEC  0022              MOVS    R2, #0
  0803FEEE  03A9              ADD     R1, SP, #0x28+var_1C
  0803FEF0  02A8              ADD     R0, SP, #0x28+var_20
  0803FEF2  FAF76FFB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803FEF6  4820              MOVS    R0, #0x48 ; 'H'
  0803FEF8  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803FEFC  4A20              MOVS    R0, #0x4A ; 'J'
  0803FEFE  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803FF02  2420              MOVS    R0, #0x24 ; '$'
  0803FF04  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803FF08  0220              MOVS    R0, #2
  0803FF0A  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803FF0E  0720              MOVS    R0, #7
  0803FF10  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803FF14  032D              CMP     R5, #3
  0803FF16  02BF              ITTT EQ
  0803FF18  0620              MOVEQ   R0, #6
  0803FF1A  8DF81400          STRBEQ.W R0, [SP,#0x28+var_14]
  0803FF1E  0FF20C60          ADREQ.W R0, aSpeed; "SPEED:"  ; XREF OUT: 0x0804052C:aSpeed
  0803FF22  04D0              BEQ     loc_803FF2E  ; XREF OUT: 0x0803FF2E:loc_803FF2E
  0803FF24  0520              MOVS    R0, #5
  0803FF26  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803FF2A  0FF20860          ADR.W   R0, unk_8040534  ; XREF OUT: 0x08040534:unk_8040534
loc_803FF2E:
  ; XREF IN: 0x0803FF22(Code_Near_Jump)
  0803FF2E  0490              STR     R0, [SP,#0x28+var_18]
  0803FF30  0022              MOVS    R2, #0
  0803FF32  03A9              ADD     R1, SP, #0x28+var_1C
  0803FF34  02A8              ADD     R0, SP, #0x28+var_20
  0803FF36  FAF74DFB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803FF3A  7020              MOVS    R0, #0x70 ; 'p'
  0803FF3C  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803FF40  4A20              MOVS    R0, #0x4A ; 'J'
  0803FF42  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803FF46  3020              MOVS    R0, #0x30 ; '0'
  0803FF48  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803FF4C  0020              MOVS    R0, #0
  0803FF4E  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803FF52  0720              MOVS    R0, #7
  0803FF54  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803FF58  0821              MOVS    R1, #8
  0803FF5A  04F13200          ADD.W   R0, R4, #0x32 ; '2'
  0803FF5E  EFF7E3FE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803FF62  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803FF66  04F23200          ADDW    R0, R4, #0x32 ; '2'
  0803FF6A  0490              STR     R0, [SP,#0x28+var_18]
  0803FF6C  0022              MOVS    R2, #0
  0803FF6E  03A9              ADD     R1, SP, #0x28+var_1C
  0803FF70  02A8              ADD     R0, SP, #0x28+var_20
  0803FF72  FAF72FFB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803FF76  4E20              MOVS    R0, #0x4E ; 'N'
  0803FF78  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803FF7C  5720              MOVS    R0, #0x57 ; 'W'
  0803FF7E  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803FF82  1E20              MOVS    R0, #0x1E
  0803FF84  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803FF88  0720              MOVS    R0, #7
  0803FF8A  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803FF8E  0220              MOVS    R0, #2
  0803FF90  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803FF94  032D              CMP     R5, #3
  0803FF96  02BF              ITTT EQ
  0803FF98  0520              MOVEQ   R0, #5
  0803FF9A  8DF81400          STRBEQ.W R0, [SP,#0x28+var_14]
  0803FF9E  0FF29C50          ADREQ.W R0, aTime; "TIME:"  ; XREF OUT: 0x0804053C:aTime
  0803FFA2  04D0              BEQ     loc_803FFAE  ; XREF OUT: 0x0803FFAE:loc_803FFAE
  0803FFA4  0520              MOVS    R0, #5
  0803FFA6  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803FFAA  0FF29850          ADR.W   R0, unk_8040544  ; XREF OUT: 0x08040544:unk_8040544
loc_803FFAE:
  ; XREF IN: 0x0803FFA2(Code_Near_Jump)
  0803FFAE  0490              STR     R0, [SP,#0x28+var_18]
  0803FFB0  0022              MOVS    R2, #0
  0803FFB2  03A9              ADD     R1, SP, #0x28+var_1C
  0803FFB4  02A8              ADD     R0, SP, #0x28+var_20
  0803FFB6  FAF70DFB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803FFBA  7020              MOVS    R0, #0x70 ; 'p'
  0803FFBC  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803FFC0  5720              MOVS    R0, #0x57 ; 'W'
  0803FFC2  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803FFC6  3020              MOVS    R0, #0x30 ; '0'
  0803FFC8  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803FFCC  0020              MOVS    R0, #0
  0803FFCE  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803FFD2  0720              MOVS    R0, #7
  0803FFD4  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803FFD8  0821              MOVS    R1, #8
  0803FFDA  04F13A00          ADD.W   R0, R4, #0x3A ; ':'
  0803FFDE  EFF7A3FE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803FFE2  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803FFE6  04F23A00          ADDW    R0, R4, #0x3A ; ':'
  0803FFEA  0490              STR     R0, [SP,#0x28+var_18]
  0803FFEC  0022              MOVS    R2, #0
  0803FFEE  03A9              ADD     R1, SP, #0x28+var_1C
  0803FFF0  02A8              ADD     R0, SP, #0x28+var_20
  0803FFF2  FAF7EFFA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803FFF6  1C20              MOVS    R0, #0x1C
  0803FFF8  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803FFFC  5120              MOVS    R0, #0x51 ; 'Q'
  0803FFFE  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  08040002  1820              MOVS    R0, #0x18
  08040004  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  08040008  0120              MOVS    R0, #1
  0804000A  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0804000E  0720              MOVS    R0, #7
  08040010  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  08040014  0421              MOVS    R1, #4
  08040016  04F12E00          ADD.W   R0, R4, #0x2E ; '.'
  0804001A  EFF785FE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0804001E  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  08040022  04F22E00          ADDW    R0, R4, #0x2E ; '.'
  08040026  0490              STR     R0, [SP,#0x28+var_18]
  08040028  0022              MOVS    R2, #0
  0804002A  03A9              ADD     R1, SP, #0x28+var_1C
  0804002C  02A8              ADD     R0, SP, #0x28+var_20
  0804002E  FAF7D1FA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08040032  94F82400          LDRB.W  R0, [R4,#0x24]
  08040036  E8B1              CBZ     R0, loc_8040074  ; XREF OUT: 0x08040074:loc_8040074
  08040038  0420              MOVS    R0, #4
  0804003A  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0804003E  7120              MOVS    R0, #0x71 ; 'q'
  08040040  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  08040044  1320              MOVS    R0, #0x13
  08040046  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0804004A  0020              MOVS    R0, #0
  0804004C  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  08040050  0320              MOVS    R0, #3
  08040052  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  08040056  0321              MOVS    R1, #3
  08040058  04F12100          ADD.W   R0, R4, #0x21 ; '!'
  0804005C  EFF764FE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08040060  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  08040064  04F22100          ADDW    R0, R4, #0x21 ; '!'
  08040068  0490              STR     R0, [SP,#0x28+var_18]
  0804006A  0022              MOVS    R2, #0
  0804006C  03A9              ADD     R1, SP, #0x28+var_1C
  0804006E  02A8              ADD     R0, SP, #0x28+var_20
  08040070  FAF7B0FA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_8040074:
  ; XREF IN: 0x08040036(Code_Near_Jump)
  08040074  2079              LDRB    R0, [R4,#4]
  08040076  0106              LSLS    R1, R0, #0x18
  08040078  36D5              BPL     loc_80400E8  ; XREF OUT: 0x080400E8:loc_80400E8
  0804007A  4106              LSLS    R1, R0, #0x19
  0804007C  24D5              BPL     loc_80400C8  ; XREF OUT: 0x080400C8:loc_80400C8
  0804007E  C0F30111          UBFX.W  R1, R0, #4, #2
  08040082  09B3              CBZ     R1, loc_80400C8  ; XREF OUT: 0x080400C8:loc_80400C8
  08040084  0129              CMP     R1, #1
  08040086  0ED1              BNE     loc_80400A6  ; XREF OUT: 0x080400A6:loc_80400A6
  08040088  211D              ADDS    R1, R4, #4
  0804008A  4978              LDRB    R1, [R1,#1]
  0804008C  0022              MOVS    R2, #0
  0804008E  0192              STR     R2, [SP,#0x28+var_24]
  08040090  C0F38010          UBFX.W  R0, R0, #6, #1
  08040094  0090              STR     R0, [SP,#0x28+var_28]
  08040096  01F00F00          AND.W   R0, R1, #0xF
  0804009A  431C              ADDS    R3, R0, #1
  0804009C  DBB2              UXTB    R3, R3
  0804009E  0809              LSRS    R0, R1, #4
  080400A0  421C              ADDS    R2, R0, #1
  080400A2  D2B2              UXTB    R2, R2
  080400A4  1CE0              B       loc_80400E0  ; XREF OUT: 0x080400E0:loc_80400E0
loc_80400A6:
  ; XREF IN: 0x08040086(Code_Near_Jump)
  080400A6  0229              CMP     R1, #2
  080400A8  1ED1              BNE     loc_80400E8  ; XREF OUT: 0x080400E8:loc_80400E8
  080400AA  211D              ADDS    R1, R4, #4
  080400AC  4978              LDRB    R1, [R1,#1]
  080400AE  0122              MOVS    R2, #1
  080400B0  0192              STR     R2, [SP,#0x28+var_24]
  080400B2  C0F38010          UBFX.W  R0, R0, #6, #1
  080400B6  0090              STR     R0, [SP,#0x28+var_28]
  080400B8  01F00F00          AND.W   R0, R1, #0xF
  080400BC  431C              ADDS    R3, R0, #1
  080400BE  DBB2              UXTB    R3, R3
  080400C0  0809              LSRS    R0, R1, #4
  080400C2  421C              ADDS    R2, R0, #1
  080400C4  D2B2              UXTB    R2, R2
  080400C6  0BE0              B       loc_80400E0  ; XREF OUT: 0x080400E0:loc_80400E0
loc_80400C8:
  ; XREF IN: 0x0804007C(Code_Near_Jump), 0x08040082(Code_Near_Jump)
  080400C8  0021              MOVS    R1, #0
  080400CA  0191              STR     R1, [SP,#0x28+var_24]
  080400CC  C0F38010          UBFX.W  R0, R0, #6, #1
  080400D0  0090              STR     R0, [SP,#0x28+var_28]
  080400D2  201D              ADDS    R0, R4, #4
  080400D4  4078              LDRB    R0, [R0,#1]
  080400D6  00F00F00          AND.W   R0, R0, #0xF
  080400DA  431C              ADDS    R3, R0, #1
  080400DC  DBB2              UXTB    R3, R3
  080400DE  0022              MOVS    R2, #0
loc_80400E0:
  ; XREF IN: 0x080400A4(Code_Near_Jump), 0x080400C6(Code_Near_Jump)
  080400E0  1221              MOVS    R1, #0x12
  080400E2  0A20              MOVS    R0, #0xA
  080400E4  EEF76AFB          BL      sub_802E7BC  ; XREF OUT: 0x0802E7BC:sub_802E7BC
loc_80400E8:
  ; XREF IN: 0x0803FD84(Code_Near_Jump), 0x08040078(Code_Near_Jump), 0x080400A8(Code_Near_Jump)
  080400E8  07B0              ADD     SP, SP, #0x1C
  080400EA  30BD              POP     {R4,R5,PC}
