; ============================================================================
; Function: sub_803EEA4
; Address:  0x0803EEA4 - 0x0803F334 (size=1168 bytes, chunks=1)
; Callers (1):
;   <- 0x0803F44E (sub_803F40C) [Code_Near_Jump]
; Callees (4):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0802E7BC (sub_802E7BC) [Code_Near_Call]
;   -> 0x0802F358 (sub_802F358) [Code_Near_Call]
; Strings referenced (5):
;   0x0804050C: 'ALT:'
;   0x0804051C: 'DST:'
;   0x0803FD64: 'SSID:'
;   0x0803FD6C: 'COURSE:'
;   0x0804052C: 'SPEED:'
; ============================================================================

sub_803EEA4:
  ; XREF IN: 0x0803F44E(Code_Near_Jump)
  0803EEA4  30B5              PUSH    {R4,R5,LR}
  0803EEA6  87B0              SUB     SP, SP, #0x1C
  0803EEA8  0446              MOV     R4, R0
  0803EEAA  1500              MOVS    R5, R2
  0803EEAC  00F04082          BEQ.W   loc_803F330  ; XREF OUT: 0x0803F330:loc_803F330
  0803EEB0  5A20              MOVS    R0, #0x5A ; 'Z'
  0803EEB2  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803EEB6  1420              MOVS    R0, #0x14
  0803EEB8  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803EEBC  3C20              MOVS    R0, #0x3C ; '<'
  0803EEBE  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803EEC2  0C20              MOVS    R0, #0xC
  0803EEC4  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0803EEC8  0220              MOVS    R0, #2
  0803EECA  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803EECE  0020              MOVS    R0, #0
  0803EED0  8DF81600          STRB.W  R0, [SP,#0x28+var_12]
  0803EED4  0720              MOVS    R0, #7
  0803EED6  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803EEDA  0A21              MOVS    R1, #0xA
  0803EEDC  05F10D00          ADD.W   R0, R5, #0xD
  0803EEE0  F0F722FF          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803EEE4  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803EEE8  05F20D00          ADDW    R0, R5, #0xD
  0803EEEC  0490              STR     R0, [SP,#0x28+var_18]
  0803EEEE  0022              MOVS    R2, #0
  0803EEF0  03A9              ADD     R1, SP, #0x28+var_1C
  0803EEF2  02A8              ADD     R0, SP, #0x28+var_20
  0803EEF4  FBF76EFB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803EEF8  5420              MOVS    R0, #0x54 ; 'T'
  0803EEFA  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803EEFE  2220              MOVS    R0, #0x22 ; '"'
  0803EF00  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803EF04  4220              MOVS    R0, #0x42 ; 'B'
  0803EF06  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803EF0A  0C20              MOVS    R0, #0xC
  0803EF0C  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0803EF10  0220              MOVS    R0, #2
  0803EF12  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803EF16  0720              MOVS    R0, #7
  0803EF18  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803EF1C  0B21              MOVS    R1, #0xB
  0803EF1E  05F11700          ADD.W   R0, R5, #0x17
  0803EF22  F0F701FF          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803EF26  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803EF2A  05F21700          ADDW    R0, R5, #0x17
  0803EF2E  0490              STR     R0, [SP,#0x28+var_18]
  0803EF30  0022              MOVS    R2, #0
  0803EF32  03A9              ADD     R1, SP, #0x28+var_1C
  0803EF34  02A8              ADD     R0, SP, #0x28+var_20
  0803EF36  FBF74DFB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803EF3A  4220              MOVS    R0, #0x42 ; 'B'
  0803EF3C  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803EF40  3020              MOVS    R0, #0x30 ; '0'
  0803EF42  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803EF46  2A20              MOVS    R0, #0x2A ; '*'
  0803EF48  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803EF4C  0C20              MOVS    R0, #0xC
  0803EF4E  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0803EF52  0220              MOVS    R0, #2
  0803EF54  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803EF58  0720              MOVS    R0, #7
  0803EF5A  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803EF5E  0320              MOVS    R0, #3
  0803EF60  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803EF64  A7A0              ADR     R0, loc_803F204  ; XREF OUT: 0x0803F204:loc_803F204
  0803EF66  0490              STR     R0, [SP,#0x28+var_18]
  0803EF68  0022              MOVS    R2, #0
  0803EF6A  03A9              ADD     R1, SP, #0x28+var_1C
  0803EF6C  02A8              ADD     R0, SP, #0x28+var_20
  0803EF6E  FBF731FB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803EF72  7020              MOVS    R0, #0x70 ; 'p'
  0803EF74  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803EF78  3020              MOVS    R0, #0x30 ; '0'
  0803EF7A  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803EF7E  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803EF82  0C20              MOVS    R0, #0xC
  0803EF84  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0803EF88  0020              MOVS    R0, #0
  0803EF8A  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803EF8E  0720              MOVS    R0, #7
  0803EF90  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803EF94  0621              MOVS    R1, #6
  0803EF96  05F12200          ADD.W   R0, R5, #0x22 ; '"'
  0803EF9A  F0F7C5FE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803EF9E  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803EFA2  05F22200          ADDW    R0, R5, #0x22 ; '"'
  0803EFA6  0490              STR     R0, [SP,#0x28+var_18]
  0803EFA8  0022              MOVS    R2, #0
  0803EFAA  03A9              ADD     R1, SP, #0x28+var_1C
  0803EFAC  02A8              ADD     R0, SP, #0x28+var_20
  0803EFAE  FBF711FB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803EFB2  4220              MOVS    R0, #0x42 ; 'B'
  0803EFB4  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803EFB8  3D20              MOVS    R0, #0x3D ; '='
  0803EFBA  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803EFBE  2A20              MOVS    R0, #0x2A ; '*'
  0803EFC0  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803EFC4  0C20              MOVS    R0, #0xC
  0803EFC6  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0803EFCA  0220              MOVS    R0, #2
  0803EFCC  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803EFD0  0720              MOVS    R0, #7
  0803EFD2  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803EFD6  032C              CMP     R4, #3
  0803EFD8  02BF              ITTT EQ
  0803EFDA  0420              MOVEQ   R0, #4
  0803EFDC  8DF81400          STRBEQ.W R0, [SP,#0x28+var_14]
  0803EFE0  DFF86C0D          LDREQ.W R0, =aAlt_0; "ALT:"  ; XREF OUT: 0x0803FD50:off_803FD50, 0x0804050C:aAlt_0
  0803EFE4  04D0              BEQ     loc_803EFF0  ; XREF OUT: 0x0803EFF0:loc_803EFF0
  0803EFE6  0520              MOVS    R0, #5
  0803EFE8  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803EFEC  DFF8640D          LDR.W   R0, =unk_8040514  ; XREF OUT: 0x0803FD54:off_803FD54, 0x08040514:unk_8040514
loc_803EFF0:
  ; XREF IN: 0x0803EFE4(Code_Near_Jump)
  0803EFF0  0490              STR     R0, [SP,#0x28+var_18]
  0803EFF2  0022              MOVS    R2, #0
  0803EFF4  03A9              ADD     R1, SP, #0x28+var_1C
  0803EFF6  02A8              ADD     R0, SP, #0x28+var_20
  0803EFF8  FBF7ECFA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803EFFC  7020              MOVS    R0, #0x70 ; 'p'
  0803EFFE  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803F002  3D20              MOVS    R0, #0x3D ; '='
  0803F004  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803F008  3020              MOVS    R0, #0x30 ; '0'
  0803F00A  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803F00E  0C20              MOVS    R0, #0xC
  0803F010  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0803F014  0020              MOVS    R0, #0
  0803F016  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803F01A  0720              MOVS    R0, #7
  0803F01C  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803F020  0821              MOVS    R1, #8
  0803F022  05F13D00          ADD.W   R0, R5, #0x3D ; '='
  0803F026  F0F77FFE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803F02A  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803F02E  05F23D00          ADDW    R0, R5, #0x3D ; '='
  0803F032  0490              STR     R0, [SP,#0x28+var_18]
  0803F034  0022              MOVS    R2, #0
  0803F036  03A9              ADD     R1, SP, #0x28+var_1C
  0803F038  02A8              ADD     R0, SP, #0x28+var_20
  0803F03A  FBF7CBFA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803F03E  4220              MOVS    R0, #0x42 ; 'B'
  0803F040  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803F044  4A20              MOVS    R0, #0x4A ; 'J'
  0803F046  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803F04A  2A20              MOVS    R0, #0x2A ; '*'
  0803F04C  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803F050  0C20              MOVS    R0, #0xC
  0803F052  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0803F056  0220              MOVS    R0, #2
  0803F058  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803F05C  0720              MOVS    R0, #7
  0803F05E  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803F062  032C              CMP     R4, #3
  0803F064  02BF              ITTT EQ
  0803F066  0420              MOVEQ   R0, #4
  0803F068  8DF81400          STRBEQ.W R0, [SP,#0x28+var_14]
  0803F06C  DFF8E80C          LDREQ.W R0, =aDst_0; "DST:"  ; XREF OUT: 0x0803FD58:off_803FD58, 0x0804051C:aDst_0
  0803F070  04D0              BEQ     loc_803F07C  ; XREF OUT: 0x0803F07C:loc_803F07C
  0803F072  0520              MOVS    R0, #5
  0803F074  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803F078  DFF8E00C          LDR.W   R0, =unk_8040524  ; XREF OUT: 0x0803FD5C:off_803FD5C, 0x08040524:unk_8040524
loc_803F07C:
  ; XREF IN: 0x0803F070(Code_Near_Jump)
  0803F07C  0490              STR     R0, [SP,#0x28+var_18]
  0803F07E  0022              MOVS    R2, #0
  0803F080  03A9              ADD     R1, SP, #0x28+var_1C
  0803F082  02A8              ADD     R0, SP, #0x28+var_20
  0803F084  FBF7A6FA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803F088  7020              MOVS    R0, #0x70 ; 'p'
  0803F08A  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803F08E  4A20              MOVS    R0, #0x4A ; 'J'
  0803F090  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803F094  3020              MOVS    R0, #0x30 ; '0'
  0803F096  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803F09A  0C20              MOVS    R0, #0xC
  0803F09C  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0803F0A0  0020              MOVS    R0, #0
  0803F0A2  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803F0A6  0720              MOVS    R0, #7
  0803F0A8  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803F0AC  0721              MOVS    R1, #7
  0803F0AE  05F12800          ADD.W   R0, R5, #0x28 ; '('
  0803F0B2  F0F739FE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803F0B6  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803F0BA  05F22800          ADDW    R0, R5, #0x28 ; '('
  0803F0BE  0490              STR     R0, [SP,#0x28+var_18]
  0803F0C0  0022              MOVS    R2, #0
  0803F0C2  03A9              ADD     R1, SP, #0x28+var_1C
  0803F0C4  02A8              ADD     R0, SP, #0x28+var_20
  0803F0C6  FBF785FA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803F0CA  4220              MOVS    R0, #0x42 ; 'B'
  0803F0CC  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803F0D0  5720              MOVS    R0, #0x57 ; 'W'
  0803F0D2  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803F0D6  2A20              MOVS    R0, #0x2A ; '*'
  0803F0D8  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803F0DC  0C20              MOVS    R0, #0xC
  0803F0DE  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0803F0E2  0220              MOVS    R0, #2
  0803F0E4  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803F0E8  0720              MOVS    R0, #7
  0803F0EA  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803F0EE  0520              MOVS    R0, #5
  0803F0F0  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803F0F4  0FF66C40          ADR.W   R0, aSsid; "SSID:"  ; XREF OUT: 0x0803FD64:aSsid
  0803F0F8  0490              STR     R0, [SP,#0x28+var_18]
  0803F0FA  0022              MOVS    R2, #0
  0803F0FC  03A9              ADD     R1, SP, #0x28+var_1C
  0803F0FE  02A8              ADD     R0, SP, #0x28+var_20
  0803F100  FBF768FA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803F104  7020              MOVS    R0, #0x70 ; 'p'
  0803F106  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803F10A  5720              MOVS    R0, #0x57 ; 'W'
  0803F10C  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803F110  3020              MOVS    R0, #0x30 ; '0'
  0803F112  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803F116  0C20              MOVS    R0, #0xC
  0803F118  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0803F11C  0020              MOVS    R0, #0
  0803F11E  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803F122  0720              MOVS    R0, #7
  0803F124  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803F128  0221              MOVS    R1, #2
  0803F12A  05F12F00          ADD.W   R0, R5, #0x2F ; '/'
  0803F12E  F0F7FBFD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803F132  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803F136  05F22F00          ADDW    R0, R5, #0x2F ; '/'
  0803F13A  0490              STR     R0, [SP,#0x28+var_18]
  0803F13C  0022              MOVS    R2, #0
  0803F13E  03A9              ADD     R1, SP, #0x28+var_1C
  0803F140  02A8              ADD     R0, SP, #0x28+var_20
  0803F142  FBF747FA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803F146  4220              MOVS    R0, #0x42 ; 'B'
  0803F148  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803F14C  6420              MOVS    R0, #0x64 ; 'd'
  0803F14E  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803F152  2A20              MOVS    R0, #0x2A ; '*'
  0803F154  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803F158  0C20              MOVS    R0, #0xC
  0803F15A  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0803F15E  0220              MOVS    R0, #2
  0803F160  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803F164  0720              MOVS    R0, #7
  0803F166  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803F16A  032C              CMP     R4, #3
  0803F16C  04BF              ITT EQ
  0803F16E  8DF81400          STRBEQ.W R0, [SP,#0x28+var_14]
  0803F172  0FF6F830          ADREQ.W R0, aCourse; "COURSE:"  ; XREF OUT: 0x0803FD6C:aCourse
  0803F176  04D0              BEQ     loc_803F182  ; XREF OUT: 0x0803F182:loc_803F182
  0803F178  0520              MOVS    R0, #5
  0803F17A  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803F17E  0FF6F430          ADR.W   R0, unk_803FD74  ; XREF OUT: 0x0803FD74:unk_803FD74
loc_803F182:
  ; XREF IN: 0x0803F176(Code_Near_Jump)
  0803F182  0490              STR     R0, [SP,#0x28+var_18]
  0803F184  0022              MOVS    R2, #0
  0803F186  03A9              ADD     R1, SP, #0x28+var_1C
  0803F188  02A8              ADD     R0, SP, #0x28+var_20
  0803F18A  FBF723FA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803F18E  7020              MOVS    R0, #0x70 ; 'p'
  0803F190  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803F194  6420              MOVS    R0, #0x64 ; 'd'
  0803F196  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803F19A  3020              MOVS    R0, #0x30 ; '0'
  0803F19C  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803F1A0  0C20              MOVS    R0, #0xC
  0803F1A2  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0803F1A6  0020              MOVS    R0, #0
  0803F1A8  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803F1AC  0720              MOVS    R0, #7
  0803F1AE  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803F1B2  0421              MOVS    R1, #4
  0803F1B4  05F13100          ADD.W   R0, R5, #0x31 ; '1'
  0803F1B8  F0F7B6FD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803F1BC  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803F1C0  05F23100          ADDW    R0, R5, #0x31 ; '1'
  0803F1C4  0490              STR     R0, [SP,#0x28+var_18]
  0803F1C6  0022              MOVS    R2, #0
  0803F1C8  03A9              ADD     R1, SP, #0x28+var_1C
  0803F1CA  02A8              ADD     R0, SP, #0x28+var_20
  0803F1CC  FBF702FA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803F1D0  4220              MOVS    R0, #0x42 ; 'B'
  0803F1D2  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803F1D6  7120              MOVS    R0, #0x71 ; 'q'
  0803F1D8  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803F1DC  2A20              MOVS    R0, #0x2A ; '*'
  0803F1DE  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803F1E2  0C20              MOVS    R0, #0xC
  0803F1E4  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0803F1E8  0220              MOVS    R0, #2
  0803F1EA  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803F1EE  0720              MOVS    R0, #7
  0803F1F0  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803F1F4  032C              CMP     R4, #3
  0803F1F6  02BF              ITTT EQ
  0803F1F8  0620              MOVEQ   R0, #6
  0803F1FA  8DF81400          STRBEQ.W R0, [SP,#0x28+var_14]
  0803F1FE  DFF8600B          LDREQ.W R0, =aSpeed; "SPEED:"  ; XREF OUT: 0x0803FD60:off_803FD60, 0x0804052C:aSpeed
  0803F202  01E0              B       loc_803F208  ; XREF OUT: 0x0803F208:loc_803F208
loc_803F204:
  ; XREF IN: 0x0803EF64(Data_Offset)
  0803F204  474C              LDR     R4, loc_803F324  ; XREF OUT: 0x0803F324:loc_803F324
  0803F206  3A00              MOVS    R2, R7
loc_803F208:
  ; XREF IN: 0x0803F202(Code_Near_Jump)
  0803F208  04D0              BEQ     loc_803F214  ; XREF OUT: 0x0803F214:loc_803F214
  0803F20A  0520              MOVS    R0, #5
  0803F20C  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803F210  DFF8D80E          LDR.W   R0, =unk_8040534  ; XREF OUT: 0x080400EC:off_80400EC, 0x08040534:unk_8040534
loc_803F214:
  ; XREF IN: 0x0803F208(Code_Near_Jump)
  0803F214  0490              STR     R0, [SP,#0x28+var_18]
  0803F216  0022              MOVS    R2, #0
  0803F218  03A9              ADD     R1, SP, #0x28+var_1C
  0803F21A  02A8              ADD     R0, SP, #0x28+var_20
  0803F21C  FBF7DAF9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803F220  7020              MOVS    R0, #0x70 ; 'p'
  0803F222  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803F226  7120              MOVS    R0, #0x71 ; 'q'
  0803F228  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803F22C  3020              MOVS    R0, #0x30 ; '0'
  0803F22E  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803F232  0C20              MOVS    R0, #0xC
  0803F234  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0803F238  0020              MOVS    R0, #0
  0803F23A  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803F23E  0720              MOVS    R0, #7
  0803F240  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803F244  0821              MOVS    R1, #8
  0803F246  05F13500          ADD.W   R0, R5, #0x35 ; '5'
  0803F24A  F0F76DFD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803F24E  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803F252  05F23500          ADDW    R0, R5, #0x35 ; '5'
  0803F256  0490              STR     R0, [SP,#0x28+var_18]
  0803F258  0022              MOVS    R2, #0
  0803F25A  03A9              ADD     R1, SP, #0x28+var_1C
  0803F25C  02A8              ADD     R0, SP, #0x28+var_20
  0803F25E  FBF7B9F9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803F262  0420              MOVS    R0, #4
  0803F264  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803F268  7120              MOVS    R0, #0x71 ; 'q'
  0803F26A  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803F26E  3C20              MOVS    R0, #0x3C ; '<'
  0803F270  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803F274  0C20              MOVS    R0, #0xC
  0803F276  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0803F27A  0020              MOVS    R0, #0
  0803F27C  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803F280  0720              MOVS    R0, #7
  0803F282  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803F286  0A21              MOVS    R1, #0xA
  0803F288  05F14500          ADD.W   R0, R5, #0x45 ; 'E'
  0803F28C  F0F74CFD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803F290  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803F294  05F24500          ADDW    R0, R5, #0x45 ; 'E'
  0803F298  0490              STR     R0, [SP,#0x28+var_18]
  0803F29A  0022              MOVS    R2, #0
  0803F29C  03A9              ADD     R1, SP, #0x28+var_1C
  0803F29E  02A8              ADD     R0, SP, #0x28+var_20
  0803F2A0  FBF798F9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803F2A4  687A              LDRB    R0, [R5,#9]
  0803F2A6  0106              LSLS    R1, R0, #0x18
  0803F2A8  33D5              BPL     loc_803F312  ; XREF OUT: 0x0803F312:loc_803F312
  0803F2AA  4106              LSLS    R1, R0, #0x19
  0803F2AC  22D5              BPL     loc_803F2F4  ; XREF OUT: 0x0803F2F4:loc_803F2F4
  0803F2AE  C0F30111          UBFX.W  R1, R0, #4, #2
  0803F2B2  F9B1              CBZ     R1, loc_803F2F4  ; XREF OUT: 0x0803F2F4:loc_803F2F4
  0803F2B4  0129              CMP     R1, #1
  0803F2B6  0DD1              BNE     loc_803F2D4  ; XREF OUT: 0x0803F2D4:loc_803F2D4
  0803F2B8  A97A              LDRB    R1, [R5,#0xA]
  0803F2BA  0022              MOVS    R2, #0
  0803F2BC  0192              STR     R2, [SP,#0x28+var_24]
  0803F2BE  C0F38010          UBFX.W  R0, R0, #6, #1
  0803F2C2  0090              STR     R0, [SP,#0x28+var_28]
  0803F2C4  01F00F00          AND.W   R0, R1, #0xF
  0803F2C8  431C              ADDS    R3, R0, #1
  0803F2CA  DBB2              UXTB    R3, R3
  0803F2CC  0809              LSRS    R0, R1, #4
  0803F2CE  421C              ADDS    R2, R0, #1
  0803F2D0  D2B2              UXTB    R2, R2
  0803F2D2  1AE0              B       loc_803F30A  ; XREF OUT: 0x0803F30A:loc_803F30A
loc_803F2D4:
  ; XREF IN: 0x0803F2B6(Code_Near_Jump)
  0803F2D4  0229              CMP     R1, #2
  0803F2D6  1CD1              BNE     loc_803F312  ; XREF OUT: 0x0803F312:loc_803F312
  0803F2D8  A97A              LDRB    R1, [R5,#0xA]
  0803F2DA  0122              MOVS    R2, #1
  0803F2DC  0192              STR     R2, [SP,#0x28+var_24]
  0803F2DE  C0F38010          UBFX.W  R0, R0, #6, #1
  0803F2E2  0090              STR     R0, [SP,#0x28+var_28]
  0803F2E4  01F00F00          AND.W   R0, R1, #0xF
  0803F2E8  431C              ADDS    R3, R0, #1
  0803F2EA  DBB2              UXTB    R3, R3
  0803F2EC  0809              LSRS    R0, R1, #4
  0803F2EE  421C              ADDS    R2, R0, #1
  0803F2F0  D2B2              UXTB    R2, R2
  0803F2F2  0AE0              B       loc_803F30A  ; XREF OUT: 0x0803F30A:loc_803F30A
loc_803F2F4:
  ; XREF IN: 0x0803F2AC(Code_Near_Jump), 0x0803F2B2(Code_Near_Jump)
  0803F2F4  0021              MOVS    R1, #0
  0803F2F6  0191              STR     R1, [SP,#0x28+var_24]
  0803F2F8  C0F38010          UBFX.W  R0, R0, #6, #1
  0803F2FC  0090              STR     R0, [SP,#0x28+var_28]
  0803F2FE  A87A              LDRB    R0, [R5,#0xA]
  0803F300  00F00F00          AND.W   R0, R0, #0xF
  0803F304  431C              ADDS    R3, R0, #1
  0803F306  DBB2              UXTB    R3, R3
  0803F308  0022              MOVS    R2, #0
loc_803F30A:
  ; XREF IN: 0x0803F2D2(Code_Near_Jump), 0x0803F2F2(Code_Near_Jump)
  0803F30A  1221              MOVS    R1, #0x12
  0803F30C  0A20              MOVS    R0, #0xA
  0803F30E  EFF755FA          BL      sub_802E7BC  ; XREF OUT: 0x0802E7BC:sub_802E7BC
loc_803F312:
  ; XREF IN: 0x0803F2A8(Code_Near_Jump), 0x0803F2D6(Code_Near_Jump)
  0803F312  E87A              LDRB    R0, [R5,#0xB]
  0803F314  FF28              CMP     R0, #0xFF
  0803F316  04BF              ITT EQ
  0803F318  287B              LDRBEQ  R0, [R5,#0xC]
  0803F31A  FF28              CMPEQ   R0, #0xFF
  0803F31C  08D0              BEQ     loc_803F330  ; XREF OUT: 0x0803F330:loc_803F330
  0803F31E  0020              MOVS    R0, #0
  0803F320  0090              STR     R0, [SP,#0x28+var_28]
  0803F322  0123              MOVS    R3, #1
loc_803F324:
  ; XREF IN: 0x0803F204(Data_Read)
  0803F324  05F10B02          ADD.W   R2, R5, #0xB
  0803F328  5B21              MOVS    R1, #0x5B ; '['
  0803F32A  8D20              MOVS    R0, #0x8D
  0803F32C  F0F714F8          BL      sub_802F358  ; XREF OUT: 0x0802F358:sub_802F358
loc_803F330:
  ; XREF IN: 0x0803EEAC(Code_Near_Jump), 0x0803F31C(Code_Near_Jump)
  0803F330  07B0              ADD     SP, SP, #0x1C
  0803F332  30BD              POP     {R4,R5,PC}
