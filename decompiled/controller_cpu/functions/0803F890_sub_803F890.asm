; ============================================================================
; Function: sub_803F890
; Address:  0x0803F890 - 0x0803FD50 (size=1216 bytes, chunks=1)
; Callers (1):
;   <- 0x08040112 (sub_80400F0) [Code_Near_Jump]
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

sub_803F890:
  ; XREF IN: 0x08040112(Code_Near_Jump)
  0803F890  30B5              PUSH    {R4,R5,LR}
  0803F892  87B0              SUB     SP, SP, #0x1C
  0803F894  0446              MOV     R4, R0
  0803F896  0D00              MOVS    R5, R1
  0803F898  00F05882          BEQ.W   loc_803FD4C  ; XREF OUT: 0x0803FD4C:loc_803FD4C
  0803F89C  5A20              MOVS    R0, #0x5A ; 'Z'
  0803F89E  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803F8A2  1420              MOVS    R0, #0x14
  0803F8A4  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803F8A8  3C20              MOVS    R0, #0x3C ; '<'
  0803F8AA  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803F8AE  0C20              MOVS    R0, #0xC
  0803F8B0  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0803F8B4  0220              MOVS    R0, #2
  0803F8B6  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803F8BA  0020              MOVS    R0, #0
  0803F8BC  8DF81600          STRB.W  R0, [SP,#0x28+var_12]
  0803F8C0  0720              MOVS    R0, #7
  0803F8C2  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803F8C6  0A21              MOVS    R1, #0xA
  0803F8C8  A81D              ADDS    R0, R5, #6
  0803F8CA  F0F72DFA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803F8CE  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803F8D2  05F20600          ADDW    R0, R5, #6
  0803F8D6  0490              STR     R0, [SP,#0x28+var_18]
  0803F8D8  0022              MOVS    R2, #0
  0803F8DA  03A9              ADD     R1, SP, #0x28+var_1C
  0803F8DC  02A8              ADD     R0, SP, #0x28+var_20
  0803F8DE  FAF779FE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803F8E2  5420              MOVS    R0, #0x54 ; 'T'
  0803F8E4  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803F8E8  2220              MOVS    R0, #0x22 ; '"'
  0803F8EA  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803F8EE  4220              MOVS    R0, #0x42 ; 'B'
  0803F8F0  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803F8F4  0220              MOVS    R0, #2
  0803F8F6  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803F8FA  0720              MOVS    R0, #7
  0803F8FC  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803F900  0B21              MOVS    R1, #0xB
  0803F902  05F11000          ADD.W   R0, R5, #0x10
  0803F906  F0F70FFA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803F90A  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803F90E  05F11000          ADD.W   R0, R5, #0x10
  0803F912  0490              STR     R0, [SP,#0x28+var_18]
  0803F914  0022              MOVS    R2, #0
  0803F916  03A9              ADD     R1, SP, #0x28+var_1C
  0803F918  02A8              ADD     R0, SP, #0x28+var_20
  0803F91A  FAF75BFE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803F91E  5A20              MOVS    R0, #0x5A ; 'Z'
  0803F920  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803F924  3020              MOVS    R0, #0x30 ; '0'
  0803F926  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803F92A  1220              MOVS    R0, #0x12
  0803F92C  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803F930  0220              MOVS    R0, #2
  0803F932  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803F936  0720              MOVS    R0, #7
  0803F938  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803F93C  0320              MOVS    R0, #3
  0803F93E  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803F942  E8A0              ADR     R0, loc_803FCE4  ; XREF OUT: 0x0803FCE4:loc_803FCE4
  0803F944  0490              STR     R0, [SP,#0x28+var_18]
  0803F946  0022              MOVS    R2, #0
  0803F948  03A9              ADD     R1, SP, #0x28+var_1C
  0803F94A  02A8              ADD     R0, SP, #0x28+var_20
  0803F94C  FAF742FE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803F950  7020              MOVS    R0, #0x70 ; 'p'
  0803F952  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803F956  3020              MOVS    R0, #0x30 ; '0'
  0803F958  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803F95C  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803F960  0020              MOVS    R0, #0
  0803F962  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803F966  0720              MOVS    R0, #7
  0803F968  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803F96C  0621              MOVS    R1, #6
  0803F96E  05F11B00          ADD.W   R0, R5, #0x1B
  0803F972  F0F7D9F9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803F976  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803F97A  05F21B00          ADDW    R0, R5, #0x1B
  0803F97E  0490              STR     R0, [SP,#0x28+var_18]
  0803F980  0022              MOVS    R2, #0
  0803F982  03A9              ADD     R1, SP, #0x28+var_1C
  0803F984  02A8              ADD     R0, SP, #0x28+var_20
  0803F986  FAF725FE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803F98A  4E20              MOVS    R0, #0x4E ; 'N'
  0803F98C  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803F990  3D20              MOVS    R0, #0x3D ; '='
  0803F992  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803F996  1E20              MOVS    R0, #0x1E
  0803F998  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803F99C  0220              MOVS    R0, #2
  0803F99E  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803F9A2  0720              MOVS    R0, #7
  0803F9A4  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803F9A8  032C              CMP     R4, #3
  0803F9AA  02BF              ITTT EQ
  0803F9AC  0420              MOVEQ   R0, #4
  0803F9AE  8DF81400          STRBEQ.W R0, [SP,#0x28+var_14]
  0803F9B2  0FF65830          ADREQ.W R0, aAlt_0; "ALT:"  ; XREF OUT: 0x0804050C:aAlt_0
  0803F9B6  04D0              BEQ     loc_803F9C2  ; XREF OUT: 0x0803F9C2:loc_803F9C2
  0803F9B8  0520              MOVS    R0, #5
  0803F9BA  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803F9BE  0FF65430          ADR.W   R0, unk_8040514  ; XREF OUT: 0x08040514:unk_8040514
loc_803F9C2:
  ; XREF IN: 0x0803F9B6(Code_Near_Jump)
  0803F9C2  0490              STR     R0, [SP,#0x28+var_18]
  0803F9C4  0022              MOVS    R2, #0
  0803F9C6  03A9              ADD     R1, SP, #0x28+var_1C
  0803F9C8  02A8              ADD     R0, SP, #0x28+var_20
  0803F9CA  FAF703FE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803F9CE  7020              MOVS    R0, #0x70 ; 'p'
  0803F9D0  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803F9D4  3D20              MOVS    R0, #0x3D ; '='
  0803F9D6  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803F9DA  3020              MOVS    R0, #0x30 ; '0'
  0803F9DC  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803F9E0  0020              MOVS    R0, #0
  0803F9E2  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803F9E6  0720              MOVS    R0, #7
  0803F9E8  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803F9EC  0821              MOVS    R1, #8
  0803F9EE  05F12600          ADD.W   R0, R5, #0x26 ; '&'
  0803F9F2  F0F799F9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803F9F6  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803F9FA  05F22600          ADDW    R0, R5, #0x26 ; '&'
  0803F9FE  0490              STR     R0, [SP,#0x28+var_18]
  0803FA00  0022              MOVS    R2, #0
  0803FA02  03A9              ADD     R1, SP, #0x28+var_1C
  0803FA04  02A8              ADD     R0, SP, #0x28+var_20
  0803FA06  FAF7E5FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803FA0A  4E20              MOVS    R0, #0x4E ; 'N'
  0803FA0C  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803FA10  4A20              MOVS    R0, #0x4A ; 'J'
  0803FA12  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803FA16  1E20              MOVS    R0, #0x1E
  0803FA18  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803FA1C  0220              MOVS    R0, #2
  0803FA1E  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803FA22  0720              MOVS    R0, #7
  0803FA24  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803FA28  032C              CMP     R4, #3
  0803FA2A  02BF              ITTT EQ
  0803FA2C  0420              MOVEQ   R0, #4
  0803FA2E  8DF81400          STRBEQ.W R0, [SP,#0x28+var_14]
  0803FA32  0FF6E820          ADREQ.W R0, aDst_0; "DST:"  ; XREF OUT: 0x0804051C:aDst_0
  0803FA36  04D0              BEQ     loc_803FA42  ; XREF OUT: 0x0803FA42:loc_803FA42
  0803FA38  0520              MOVS    R0, #5
  0803FA3A  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803FA3E  0FF6E420          ADR.W   R0, unk_8040524  ; XREF OUT: 0x08040524:unk_8040524
loc_803FA42:
  ; XREF IN: 0x0803FA36(Code_Near_Jump)
  0803FA42  0490              STR     R0, [SP,#0x28+var_18]
  0803FA44  0022              MOVS    R2, #0
  0803FA46  03A9              ADD     R1, SP, #0x28+var_1C
  0803FA48  02A8              ADD     R0, SP, #0x28+var_20
  0803FA4A  FAF7C3FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803FA4E  7020              MOVS    R0, #0x70 ; 'p'
  0803FA50  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803FA54  4A20              MOVS    R0, #0x4A ; 'J'
  0803FA56  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803FA5A  3020              MOVS    R0, #0x30 ; '0'
  0803FA5C  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803FA60  0020              MOVS    R0, #0
  0803FA62  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803FA66  0720              MOVS    R0, #7
  0803FA68  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803FA6C  0721              MOVS    R1, #7
  0803FA6E  05F12E00          ADD.W   R0, R5, #0x2E ; '.'
  0803FA72  F0F759F9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803FA76  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803FA7A  05F22E00          ADDW    R0, R5, #0x2E ; '.'
  0803FA7E  0490              STR     R0, [SP,#0x28+var_18]
  0803FA80  0022              MOVS    R2, #0
  0803FA82  03A9              ADD     R1, SP, #0x28+var_1C
  0803FA84  02A8              ADD     R0, SP, #0x28+var_20
  0803FA86  FAF7A5FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803FA8A  4E20              MOVS    R0, #0x4E ; 'N'
  0803FA8C  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803FA90  5720              MOVS    R0, #0x57 ; 'W'
  0803FA92  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803FA96  1E20              MOVS    R0, #0x1E
  0803FA98  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803FA9C  0220              MOVS    R0, #2
  0803FA9E  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803FAA2  0720              MOVS    R0, #7
  0803FAA4  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803FAA8  0520              MOVS    R0, #5
  0803FAAA  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803FAAE  0FF2B420          ADR.W   R0, aSsid; "SSID:"  ; XREF OUT: 0x0803FD64:aSsid
  0803FAB2  0490              STR     R0, [SP,#0x28+var_18]
  0803FAB4  0022              MOVS    R2, #0
  0803FAB6  03A9              ADD     R1, SP, #0x28+var_1C
  0803FAB8  02A8              ADD     R0, SP, #0x28+var_20
  0803FABA  FAF78BFD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803FABE  7020              MOVS    R0, #0x70 ; 'p'
  0803FAC0  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803FAC4  5720              MOVS    R0, #0x57 ; 'W'
  0803FAC6  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803FACA  0C20              MOVS    R0, #0xC
  0803FACC  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803FAD0  0020              MOVS    R0, #0
  0803FAD2  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803FAD6  0720              MOVS    R0, #7
  0803FAD8  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803FADC  0221              MOVS    R1, #2
  0803FADE  05F13500          ADD.W   R0, R5, #0x35 ; '5'
  0803FAE2  F0F721F9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803FAE6  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803FAEA  05F23500          ADDW    R0, R5, #0x35 ; '5'
  0803FAEE  0490              STR     R0, [SP,#0x28+var_18]
  0803FAF0  0022              MOVS    R2, #0
  0803FAF2  03A9              ADD     R1, SP, #0x28+var_1C
  0803FAF4  02A8              ADD     R0, SP, #0x28+var_20
  0803FAF6  FAF76DFD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803FAFA  4220              MOVS    R0, #0x42 ; 'B'
  0803FAFC  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803FB00  6420              MOVS    R0, #0x64 ; 'd'
  0803FB02  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803FB06  2A20              MOVS    R0, #0x2A ; '*'
  0803FB08  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803FB0C  0220              MOVS    R0, #2
  0803FB0E  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803FB12  0720              MOVS    R0, #7
  0803FB14  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803FB18  032C              CMP     R4, #3
  0803FB1A  04BF              ITT EQ
  0803FB1C  8DF81400          STRBEQ.W R0, [SP,#0x28+var_14]
  0803FB20  0FF24820          ADREQ.W R0, aCourse; "COURSE:"  ; XREF OUT: 0x0803FD6C:aCourse
  0803FB24  04D0              BEQ     loc_803FB30  ; XREF OUT: 0x0803FB30:loc_803FB30
  0803FB26  0520              MOVS    R0, #5
  0803FB28  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803FB2C  0FF24420          ADR.W   R0, unk_803FD74  ; XREF OUT: 0x0803FD74:unk_803FD74
loc_803FB30:
  ; XREF IN: 0x0803FB24(Code_Near_Jump)
  0803FB30  0490              STR     R0, [SP,#0x28+var_18]
  0803FB32  0022              MOVS    R2, #0
  0803FB34  03A9              ADD     R1, SP, #0x28+var_1C
  0803FB36  02A8              ADD     R0, SP, #0x28+var_20
  0803FB38  FAF74CFD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803FB3C  7020              MOVS    R0, #0x70 ; 'p'
  0803FB3E  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803FB42  6420              MOVS    R0, #0x64 ; 'd'
  0803FB44  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803FB48  1820              MOVS    R0, #0x18
  0803FB4A  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803FB4E  0020              MOVS    R0, #0
  0803FB50  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803FB54  0720              MOVS    R0, #7
  0803FB56  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803FB5A  0421              MOVS    R1, #4
  0803FB5C  05F13700          ADD.W   R0, R5, #0x37 ; '7'
  0803FB60  F0F7E2F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803FB64  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803FB68  05F23700          ADDW    R0, R5, #0x37 ; '7'
  0803FB6C  0490              STR     R0, [SP,#0x28+var_18]
  0803FB6E  0022              MOVS    R2, #0
  0803FB70  03A9              ADD     R1, SP, #0x28+var_1C
  0803FB72  02A8              ADD     R0, SP, #0x28+var_20
  0803FB74  FAF72EFD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803FB78  4820              MOVS    R0, #0x48 ; 'H'
  0803FB7A  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803FB7E  7120              MOVS    R0, #0x71 ; 'q'
  0803FB80  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803FB84  2420              MOVS    R0, #0x24 ; '$'
  0803FB86  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803FB8A  0220              MOVS    R0, #2
  0803FB8C  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803FB90  0720              MOVS    R0, #7
  0803FB92  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803FB96  032C              CMP     R4, #3
  0803FB98  02BF              ITTT EQ
  0803FB9A  0620              MOVEQ   R0, #6
  0803FB9C  8DF81400          STRBEQ.W R0, [SP,#0x28+var_14]
  0803FBA0  0FF68810          ADREQ.W R0, aSpeed; "SPEED:"  ; XREF OUT: 0x0804052C:aSpeed
  0803FBA4  04D0              BEQ     loc_803FBB0  ; XREF OUT: 0x0803FBB0:loc_803FBB0
  0803FBA6  0520              MOVS    R0, #5
  0803FBA8  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803FBAC  0FF68410          ADR.W   R0, unk_8040534  ; XREF OUT: 0x08040534:unk_8040534
loc_803FBB0:
  ; XREF IN: 0x0803FBA4(Code_Near_Jump)
  0803FBB0  0490              STR     R0, [SP,#0x28+var_18]
  0803FBB2  0022              MOVS    R2, #0
  0803FBB4  03A9              ADD     R1, SP, #0x28+var_1C
  0803FBB6  02A8              ADD     R0, SP, #0x28+var_20
  0803FBB8  FAF70CFD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803FBBC  7020              MOVS    R0, #0x70 ; 'p'
  0803FBBE  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803FBC2  7120              MOVS    R0, #0x71 ; 'q'
  0803FBC4  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803FBC8  3020              MOVS    R0, #0x30 ; '0'
  0803FBCA  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803FBCE  0020              MOVS    R0, #0
  0803FBD0  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803FBD4  0720              MOVS    R0, #7
  0803FBD6  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803FBDA  0821              MOVS    R1, #8
  0803FBDC  05F13B00          ADD.W   R0, R5, #0x3B ; ';'
  0803FBE0  F0F7A2F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803FBE4  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803FBE8  05F23B00          ADDW    R0, R5, #0x3B ; ';'
  0803FBEC  0490              STR     R0, [SP,#0x28+var_18]
  0803FBEE  0022              MOVS    R2, #0
  0803FBF0  03A9              ADD     R1, SP, #0x28+var_1C
  0803FBF2  02A8              ADD     R0, SP, #0x28+var_20
  0803FBF4  FAF7EEFC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803FBF8  0420              MOVS    R0, #4
  0803FBFA  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803FBFE  5720              MOVS    R0, #0x57 ; 'W'
  0803FC00  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803FC04  3C20              MOVS    R0, #0x3C ; '<'
  0803FC06  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803FC0A  0020              MOVS    R0, #0
  0803FC0C  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803FC10  0720              MOVS    R0, #7
  0803FC12  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803FC16  0A21              MOVS    R1, #0xA
  0803FC18  05F14500          ADD.W   R0, R5, #0x45 ; 'E'
  0803FC1C  F0F784F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803FC20  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803FC24  05F24500          ADDW    R0, R5, #0x45 ; 'E'
  0803FC28  0490              STR     R0, [SP,#0x28+var_18]
  0803FC2A  0022              MOVS    R2, #0
  0803FC2C  03A9              ADD     R1, SP, #0x28+var_1C
  0803FC2E  02A8              ADD     R0, SP, #0x28+var_20
  0803FC30  FAF7D0FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803FC34  0420              MOVS    R0, #4
  0803FC36  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803FC3A  6420              MOVS    R0, #0x64 ; 'd'
  0803FC3C  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803FC40  3620              MOVS    R0, #0x36 ; '6'
  0803FC42  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803FC46  0020              MOVS    R0, #0
  0803FC48  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803FC4C  0720              MOVS    R0, #7
  0803FC4E  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803FC52  0921              MOVS    R1, #9
  0803FC54  05F14F00          ADD.W   R0, R5, #0x4F ; 'O'
  0803FC58  F0F766F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803FC5C  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803FC60  05F24F00          ADDW    R0, R5, #0x4F ; 'O'
  0803FC64  0490              STR     R0, [SP,#0x28+var_18]
  0803FC66  0022              MOVS    R2, #0
  0803FC68  03A9              ADD     R1, SP, #0x28+var_1C
  0803FC6A  02A8              ADD     R0, SP, #0x28+var_20
  0803FC6C  FAF7B2FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803FC70  95F82400          LDRB.W  R0, [R5,#0x24]
  0803FC74  E8B1              CBZ     R0, loc_803FCB2  ; XREF OUT: 0x0803FCB2:loc_803FCB2
  0803FC76  0420              MOVS    R0, #4
  0803FC78  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803FC7C  7120              MOVS    R0, #0x71 ; 'q'
  0803FC7E  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0803FC82  1120              MOVS    R0, #0x11
  0803FC84  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0803FC88  0020              MOVS    R0, #0
  0803FC8A  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803FC8E  0320              MOVS    R0, #3
  0803FC90  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803FC94  0321              MOVS    R1, #3
  0803FC96  05F12100          ADD.W   R0, R5, #0x21 ; '!'
  0803FC9A  F0F745F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803FC9E  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0803FCA2  05F22100          ADDW    R0, R5, #0x21 ; '!'
  0803FCA6  0490              STR     R0, [SP,#0x28+var_18]
  0803FCA8  0022              MOVS    R2, #0
  0803FCAA  03A9              ADD     R1, SP, #0x28+var_1C
  0803FCAC  02A8              ADD     R0, SP, #0x28+var_20
  0803FCAE  FAF791FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_803FCB2:
  ; XREF IN: 0x0803FC74(Code_Near_Jump)
  0803FCB2  2879              LDRB    R0, [R5,#4]
  0803FCB4  0106              LSLS    R1, R0, #0x18
  0803FCB6  38D5              BPL     loc_803FD2A  ; XREF OUT: 0x0803FD2A:loc_803FD2A
  0803FCB8  4106              LSLS    R1, R0, #0x19
  0803FCBA  26D5              BPL     loc_803FD0A  ; XREF OUT: 0x0803FD0A:loc_803FD0A
  0803FCBC  C0F30111          UBFX.W  R1, R0, #4, #2
  0803FCC0  19B3              CBZ     R1, loc_803FD0A  ; XREF OUT: 0x0803FD0A:loc_803FD0A
  0803FCC2  0129              CMP     R1, #1
  0803FCC4  10D1              BNE     loc_803FCE8  ; XREF OUT: 0x0803FCE8:loc_803FCE8
  0803FCC6  291D              ADDS    R1, R5, #4
  0803FCC8  4978              LDRB    R1, [R1,#1]
  0803FCCA  0022              MOVS    R2, #0
  0803FCCC  0192              STR     R2, [SP,#0x28+var_24]
  0803FCCE  C0F38010          UBFX.W  R0, R0, #6, #1
  0803FCD2  0090              STR     R0, [SP,#0x28+var_28]
  0803FCD4  01F00F00          AND.W   R0, R1, #0xF
  0803FCD8  431C              ADDS    R3, R0, #1
  0803FCDA  DBB2              UXTB    R3, R3
  0803FCDC  0809              LSRS    R0, R1, #4
  0803FCDE  421C              ADDS    R2, R0, #1
  0803FCE0  D2B2              UXTB    R2, R2
  0803FCE2  1EE0              B       loc_803FD22  ; XREF OUT: 0x0803FD22:loc_803FD22
loc_803FCE4:
  ; XREF IN: 0x0803F942(Data_Offset)
  0803FCE4  474C              LDR     R4, loc_803FE04  ; XREF OUT: 0x0803FE04:loc_803FE04
  0803FCE6  3A00              MOVS    R2, R7
loc_803FCE8:
  ; XREF IN: 0x0803FCC4(Code_Near_Jump)
  0803FCE8  0229              CMP     R1, #2
  0803FCEA  1ED1              BNE     loc_803FD2A  ; XREF OUT: 0x0803FD2A:loc_803FD2A
  0803FCEC  291D              ADDS    R1, R5, #4
  0803FCEE  4978              LDRB    R1, [R1,#1]
  0803FCF0  0122              MOVS    R2, #1
  0803FCF2  0192              STR     R2, [SP,#0x28+var_24]
  0803FCF4  C0F38010          UBFX.W  R0, R0, #6, #1
  0803FCF8  0090              STR     R0, [SP,#0x28+var_28]
  0803FCFA  01F00F00          AND.W   R0, R1, #0xF
  0803FCFE  431C              ADDS    R3, R0, #1
  0803FD00  DBB2              UXTB    R3, R3
  0803FD02  0809              LSRS    R0, R1, #4
  0803FD04  421C              ADDS    R2, R0, #1
  0803FD06  D2B2              UXTB    R2, R2
  0803FD08  0BE0              B       loc_803FD22  ; XREF OUT: 0x0803FD22:loc_803FD22
loc_803FD0A:
  ; XREF IN: 0x0803FCBA(Code_Near_Jump), 0x0803FCC0(Code_Near_Jump)
  0803FD0A  0021              MOVS    R1, #0
  0803FD0C  0191              STR     R1, [SP,#0x28+var_24]
  0803FD0E  C0F38010          UBFX.W  R0, R0, #6, #1
  0803FD12  0090              STR     R0, [SP,#0x28+var_28]
  0803FD14  281D              ADDS    R0, R5, #4
  0803FD16  4078              LDRB    R0, [R0,#1]
  0803FD18  00F00F00          AND.W   R0, R0, #0xF
  0803FD1C  431C              ADDS    R3, R0, #1
  0803FD1E  DBB2              UXTB    R3, R3
  0803FD20  0022              MOVS    R2, #0
loc_803FD22:
  ; XREF IN: 0x0803FCE2(Code_Near_Jump), 0x0803FD08(Code_Near_Jump)
  0803FD22  1221              MOVS    R1, #0x12
  0803FD24  0A20              MOVS    R0, #0xA
  0803FD26  EEF749FD          BL      sub_802E7BC  ; XREF OUT: 0x0802E7BC:sub_802E7BC
loc_803FD2A:
  ; XREF IN: 0x0803FCB6(Code_Near_Jump), 0x0803FCEA(Code_Near_Jump)
  0803FD2A  95F84300          LDRB.W  R0, [R5,#0x43]
  0803FD2E  FF28              CMP     R0, #0xFF
  0803FD30  04BF              ITT EQ
  0803FD32  95F84400          LDRBEQ.W R0, [R5,#0x44]
  0803FD36  FF28              CMPEQ   R0, #0xFF
  0803FD38  08D0              BEQ     loc_803FD4C  ; XREF OUT: 0x0803FD4C:loc_803FD4C
  0803FD3A  0020              MOVS    R0, #0
  0803FD3C  0090              STR     R0, [SP,#0x28+var_28]
  0803FD3E  0123              MOVS    R3, #1
  0803FD40  05F14302          ADD.W   R2, R5, #0x43 ; 'C'
  0803FD44  5C21              MOVS    R1, #0x5C ; '\'
  0803FD46  8E20              MOVS    R0, #0x8E
  0803FD48  EFF706FB          BL      sub_802F358  ; XREF OUT: 0x0802F358:sub_802F358
loc_803FD4C:
  ; XREF IN: 0x0803F898(Code_Near_Jump), 0x0803FD38(Code_Near_Jump)
  0803FD4C  07B0              ADD     SP, SP, #0x1C
  0803FD4E  30BD              POP     {R4,R5,PC}
