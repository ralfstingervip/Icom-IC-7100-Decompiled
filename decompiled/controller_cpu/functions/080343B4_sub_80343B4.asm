; ============================================================================
; Function: sub_80343B4
; Address:  0x080343B4 - 0x08034854 (size=1184 bytes, chunks=1)
; Callees (10):
;   -> 0x0802EEAC (sub_802EEAC) [Code_Near_Call]
;   -> 0x0802F0FA (sub_802F0FA) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803C078 (sub_803C078) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803AF92 (sub_803AF92) [Code_Near_Call]
;   -> 0x0803C09A (sub_803C09A) [Code_Near_Call]
;   -> 0x0803C0DE (sub_803C0DE) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
;   -> 0x0802F002 (sub_802F002) [Code_Near_Call]
; Strings referenced (2):
;   0x080348E4: 'SPLIT'
;   0x080348EC: 'MEMO'
; ============================================================================

sub_80343B4:
  ; XREF IN: 0x0804074C(Data_Offset)
  080343B4  30B5              PUSH    {R4,R5,LR}
  080343B6  87B0              SUB     SP, SP, #0x1C
  080343B8  03A8              ADD     R0, SP, #0x28+var_1C
  080343BA  0021              MOVS    R1, #0
  080343BC  0160              STR     R1, [R0]
  080343BE  C822              MOVS    R2, #0xC8
  080343C0  1621              MOVS    R1, #0x16
  080343C2  0020              MOVS    R0, #0
  080343C4  FAF772FD          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  080343C8  9422              MOVS    R2, #0x94
  080343CA  3021              MOVS    R1, #0x30 ; '0'
  080343CC  0020              MOVS    R0, #0
  080343CE  FAF76DFD          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  080343D2  9422              MOVS    R2, #0x94
  080343D4  4A21              MOVS    R1, #0x4A ; 'J'
  080343D6  0020              MOVS    R0, #0
  080343D8  FAF768FD          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  080343DC  9422              MOVS    R2, #0x94
  080343DE  6421              MOVS    R1, #0x64 ; 'd'
  080343E0  0020              MOVS    R0, #0
  080343E2  FAF763FD          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  080343E6  C822              MOVS    R2, #0xC8
  080343E8  7F21              MOVS    R1, #0x7F
  080343EA  0020              MOVS    R0, #0
  080343EC  FAF75EFD          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  080343F0  6A22              MOVS    R2, #0x6A ; 'j'
  080343F2  1621              MOVS    R1, #0x16
  080343F4  0020              MOVS    R0, #0
  080343F6  FAF780FE          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  080343FA  6A22              MOVS    R2, #0x6A ; 'j'
  080343FC  1621              MOVS    R1, #0x16
  080343FE  3120              MOVS    R0, #0x31 ; '1'
  08034400  FAF77BFE          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08034404  6A22              MOVS    R2, #0x6A ; 'j'
  08034406  1621              MOVS    R1, #0x16
  08034408  6220              MOVS    R0, #0x62 ; 'b'
  0803440A  FAF776FE          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  0803440E  6A22              MOVS    R2, #0x6A ; 'j'
  08034410  1621              MOVS    R1, #0x16
  08034412  9320              MOVS    R0, #0x93
  08034414  FAF771FE          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08034418  6A22              MOVS    R2, #0x6A ; 'j'
  0803441A  1621              MOVS    R1, #0x16
  0803441C  C720              MOVS    R0, #0xC7
  0803441E  FAF76CFE          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08034422  0320              MOVS    R0, #3
  08034424  8DF81000          STRB.W  R0, [SP,#0x28+var_18]
  08034428  0120              MOVS    R0, #1
  0803442A  8DF81900          STRB.W  R0, [SP,#0x28+var_F]
  0803442E  0020              MOVS    R0, #0
  08034430  8DF81A00          STRB.W  R0, [SP,#0x28+var_E]
  08034434  0120              MOVS    R0, #1
  08034436  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803443A  1E20              MOVS    R0, #0x1E
  0803443C  8DF80D00          STRB.W  R0, [SP,#0x28+var_1B]
  08034440  3020              MOVS    R0, #0x30 ; '0'
  08034442  8DF80E00          STRB.W  R0, [SP,#0x28+var_1A]
  08034446  0120              MOVS    R0, #1
  08034448  8DF81800          STRB.W  R0, [SP,#0x28+var_10]
  0803444C  8AA0              ADR     R0, unk_8034678  ; XREF OUT: 0x08034678:unk_8034678
  0803444E  0590              STR     R0, [SP,#0x28+var_14]
  08034450  0022              MOVS    R2, #0
  08034452  04A9              ADD     R1, SP, #0x28+var_18
  08034454  03A8              ADD     R0, SP, #0x28+var_1C
  08034456  06F0BDF8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803445A  3220              MOVS    R0, #0x32 ; '2'
  0803445C  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  08034460  1E20              MOVS    R0, #0x1E
  08034462  8DF80D00          STRB.W  R0, [SP,#0x28+var_1B]
  08034466  3020              MOVS    R0, #0x30 ; '0'
  08034468  8DF80E00          STRB.W  R0, [SP,#0x28+var_1A]
  0803446C  0120              MOVS    R0, #1
  0803446E  8DF81800          STRB.W  R0, [SP,#0x28+var_10]
  08034472  82A0              ADR     R0, unk_803467C  ; XREF OUT: 0x0803467C:unk_803467C
  08034474  0590              STR     R0, [SP,#0x28+var_14]
  08034476  0022              MOVS    R2, #0
  08034478  04A9              ADD     R1, SP, #0x28+var_18
  0803447A  03A8              ADD     R0, SP, #0x28+var_1C
  0803447C  06F0AAF8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08034480  6320              MOVS    R0, #0x63 ; 'c'
  08034482  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  08034486  1E20              MOVS    R0, #0x1E
  08034488  8DF80D00          STRB.W  R0, [SP,#0x28+var_1B]
  0803448C  3020              MOVS    R0, #0x30 ; '0'
  0803448E  8DF80E00          STRB.W  R0, [SP,#0x28+var_1A]
  08034492  0120              MOVS    R0, #1
  08034494  8DF81800          STRB.W  R0, [SP,#0x28+var_10]
  08034498  79A0              ADR     R0, unk_8034680  ; XREF OUT: 0x08034680:unk_8034680
  0803449A  0590              STR     R0, [SP,#0x28+var_14]
  0803449C  0022              MOVS    R2, #0
  0803449E  04A9              ADD     R1, SP, #0x28+var_18
  080344A0  03A8              ADD     R0, SP, #0x28+var_1C
  080344A2  06F097F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080344A6  0120              MOVS    R0, #1
  080344A8  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  080344AC  3820              MOVS    R0, #0x38 ; '8'
  080344AE  8DF80D00          STRB.W  R0, [SP,#0x28+var_1B]
  080344B2  3020              MOVS    R0, #0x30 ; '0'
  080344B4  8DF80E00          STRB.W  R0, [SP,#0x28+var_1A]
  080344B8  0120              MOVS    R0, #1
  080344BA  8DF81800          STRB.W  R0, [SP,#0x28+var_10]
  080344BE  71A0              ADR     R0, unk_8034684  ; XREF OUT: 0x08034684:unk_8034684
  080344C0  0590              STR     R0, [SP,#0x28+var_14]
  080344C2  0022              MOVS    R2, #0
  080344C4  04A9              ADD     R1, SP, #0x28+var_18
  080344C6  03A8              ADD     R0, SP, #0x28+var_1C
  080344C8  06F084F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080344CC  3220              MOVS    R0, #0x32 ; '2'
  080344CE  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  080344D2  3820              MOVS    R0, #0x38 ; '8'
  080344D4  8DF80D00          STRB.W  R0, [SP,#0x28+var_1B]
  080344D8  3020              MOVS    R0, #0x30 ; '0'
  080344DA  8DF80E00          STRB.W  R0, [SP,#0x28+var_1A]
  080344DE  0120              MOVS    R0, #1
  080344E0  8DF81800          STRB.W  R0, [SP,#0x28+var_10]
  080344E4  DBA0              ADR     R0, unk_8034854  ; XREF OUT: 0x08034854:unk_8034854
  080344E6  0590              STR     R0, [SP,#0x28+var_14]
  080344E8  0022              MOVS    R2, #0
  080344EA  04A9              ADD     R1, SP, #0x28+var_18
  080344EC  03A8              ADD     R0, SP, #0x28+var_1C
  080344EE  06F071F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080344F2  6320              MOVS    R0, #0x63 ; 'c'
  080344F4  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  080344F8  3820              MOVS    R0, #0x38 ; '8'
  080344FA  8DF80D00          STRB.W  R0, [SP,#0x28+var_1B]
  080344FE  3020              MOVS    R0, #0x30 ; '0'
  08034500  8DF80E00          STRB.W  R0, [SP,#0x28+var_1A]
  08034504  0120              MOVS    R0, #1
  08034506  8DF81800          STRB.W  R0, [SP,#0x28+var_10]
  0803450A  D3A0              ADR     R0, unk_8034858  ; XREF OUT: 0x08034858:unk_8034858
  0803450C  0590              STR     R0, [SP,#0x28+var_14]
  0803450E  0022              MOVS    R2, #0
  08034510  04A9              ADD     R1, SP, #0x28+var_18
  08034512  03A8              ADD     R0, SP, #0x28+var_1C
  08034514  06F05EF8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08034518  0120              MOVS    R0, #1
  0803451A  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803451E  5220              MOVS    R0, #0x52 ; 'R'
  08034520  8DF80D00          STRB.W  R0, [SP,#0x28+var_1B]
  08034524  3020              MOVS    R0, #0x30 ; '0'
  08034526  8DF80E00          STRB.W  R0, [SP,#0x28+var_1A]
  0803452A  0120              MOVS    R0, #1
  0803452C  8DF81800          STRB.W  R0, [SP,#0x28+var_10]
  08034530  CAA0              ADR     R0, unk_803485C  ; XREF OUT: 0x0803485C:unk_803485C
  08034532  0590              STR     R0, [SP,#0x28+var_14]
  08034534  0022              MOVS    R2, #0
  08034536  04A9              ADD     R1, SP, #0x28+var_18
  08034538  03A8              ADD     R0, SP, #0x28+var_1C
  0803453A  06F04BF8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803453E  3220              MOVS    R0, #0x32 ; '2'
  08034540  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  08034544  5220              MOVS    R0, #0x52 ; 'R'
  08034546  8DF80D00          STRB.W  R0, [SP,#0x28+var_1B]
  0803454A  3020              MOVS    R0, #0x30 ; '0'
  0803454C  8DF80E00          STRB.W  R0, [SP,#0x28+var_1A]
  08034550  0120              MOVS    R0, #1
  08034552  8DF81800          STRB.W  R0, [SP,#0x28+var_10]
  08034556  C3A0              ADR     R0, unk_8034864  ; XREF OUT: 0x08034864:unk_8034864
  08034558  0590              STR     R0, [SP,#0x28+var_14]
  0803455A  0022              MOVS    R2, #0
  0803455C  04A9              ADD     R1, SP, #0x28+var_18
  0803455E  03A8              ADD     R0, SP, #0x28+var_1C
  08034560  06F038F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08034564  6320              MOVS    R0, #0x63 ; 'c'
  08034566  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803456A  5220              MOVS    R0, #0x52 ; 'R'
  0803456C  8DF80D00          STRB.W  R0, [SP,#0x28+var_1B]
  08034570  3020              MOVS    R0, #0x30 ; '0'
  08034572  8DF80E00          STRB.W  R0, [SP,#0x28+var_1A]
  08034576  0120              MOVS    R0, #1
  08034578  8DF81800          STRB.W  R0, [SP,#0x28+var_10]
  0803457C  BBA0              ADR     R0, unk_803486C  ; XREF OUT: 0x0803486C:unk_803486C
  0803457E  0590              STR     R0, [SP,#0x28+var_14]
  08034580  0022              MOVS    R2, #0
  08034582  04A9              ADD     R1, SP, #0x28+var_18
  08034584  03A8              ADD     R0, SP, #0x28+var_1C
  08034586  06F025F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803458A  3220              MOVS    R0, #0x32 ; '2'
  0803458C  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  08034590  6C20              MOVS    R0, #0x6C ; 'l'
  08034592  8DF80D00          STRB.W  R0, [SP,#0x28+var_1B]
  08034596  3020              MOVS    R0, #0x30 ; '0'
  08034598  8DF80E00          STRB.W  R0, [SP,#0x28+var_1A]
  0803459C  0120              MOVS    R0, #1
  0803459E  8DF81800          STRB.W  R0, [SP,#0x28+var_10]
  080345A2  B4A0              ADR     R0, unk_8034874  ; XREF OUT: 0x08034874:unk_8034874
  080345A4  0590              STR     R0, [SP,#0x28+var_14]
  080345A6  0022              MOVS    R2, #0
  080345A8  04A9              ADD     R1, SP, #0x28+var_18
  080345AA  03A8              ADD     R0, SP, #0x28+var_1C
  080345AC  06F012F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080345B0  0120              MOVS    R0, #1
  080345B2  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  080345B6  6520              MOVS    R0, #0x65 ; 'e'
  080345B8  8DF80D00          STRB.W  R0, [SP,#0x28+var_1B]
  080345BC  0023              MOVS    R3, #0
  080345BE  DFF89C2D          LDR.W   R2, =unk_804D398  ; XREF OUT: 0x0803535C:off_803535C, 0x0804D398:unk_804D398
  080345C2  6521              MOVS    R1, #0x65 ; 'e'
  080345C4  0120              MOVS    R0, #1
  080345C6  07F057FD          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
  080345CA  6320              MOVS    R0, #0x63 ; 'c'
  080345CC  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  080345D0  6C20              MOVS    R0, #0x6C ; 'l'
  080345D2  8DF80D00          STRB.W  R0, [SP,#0x28+var_1B]
  080345D6  3020              MOVS    R0, #0x30 ; '0'
  080345D8  8DF80E00          STRB.W  R0, [SP,#0x28+var_1A]
  080345DC  0220              MOVS    R0, #2
  080345DE  8DF81800          STRB.W  R0, [SP,#0x28+var_10]
  080345E2  A5A0              ADR     R0, unk_8034878  ; XREF OUT: 0x08034878:unk_8034878
  080345E4  0590              STR     R0, [SP,#0x28+var_14]
  080345E6  0022              MOVS    R2, #0
  080345E8  04A9              ADD     R1, SP, #0x28+var_18
  080345EA  03A8              ADD     R0, SP, #0x28+var_1C
  080345EC  05F0F2FF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080345F0  DFF86C4D          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x08035360:off_8035360, 0x20001044:unk_20001044
  080345F4  94F82700          LDRB.W  R0, [R4,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  080345F8  C106              LSLS    R1, R0, #0x1B
  080345FA  4CBF              ITE MI
  080345FC  8021              MOVMI   R1, #0x80
  080345FE  0821              MOVPL   R1, #8
  08034600  8206              LSLS    R2, R0, #0x1A
  08034602  46BF              ITTE MI
  08034604  4FF48072          MOVMI.W R2, #0x100
  08034608  1143              ORRMI   R1, R2
  0803460A  41F00801          ORRPL.W R1, R1, #8
  0803460E  4206              LSLS    R2, R0, #0x19
  08034610  4CBF              ITE MI
  08034612  41F02001          ORRMI.W R1, R1, #0x20 ; ' '
  08034616  41F01001          ORRPL.W R1, R1, #0x10
  0803461A  0006              LSLS    R0, R0, #0x18
  0803461C  4CBF              ITE MI
  0803461E  41F04005          ORRMI.W R5, R1, #0x40 ; '@'
  08034622  41F01005          ORRPL.W R5, R1, #0x10
  08034626  2D20              MOVS    R0, #0x2D ; '-'
  08034628  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803462C  0320              MOVS    R0, #3
  0803462E  8DF80D00          STRB.W  R0, [SP,#0x28+var_1B]
  08034632  0120              MOVS    R0, #1
  08034634  8DF81000          STRB.W  R0, [SP,#0x28+var_18]
  08034638  0921              MOVS    R1, #9
  0803463A  04F12800          ADD.W   R0, R4, #0x28 ; '('
  0803463E  FBF773FB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08034642  8DF81800          STRB.W  R0, [SP,#0x28+var_10]
  08034646  04F22800          ADDW    R0, R4, #0x28 ; '('
  0803464A  0590              STR     R0, [SP,#0x28+var_14]
  0803464C  0020              MOVS    R0, #0
  0803464E  8DF81900          STRB.W  R0, [SP,#0x28+var_F]
  08034652  0220              MOVS    R0, #2
  08034654  8DF81A00          STRB.W  R0, [SP,#0x28+var_E]
  08034658  2B46              MOV     R3, R5
  0803465A  0022              MOVS    R2, #0
  0803465C  04A9              ADD     R1, SP, #0x28+var_18
  0803465E  03A8              ADD     R0, SP, #0x28+var_1C
  08034660  06F097FC          BL      sub_803AF92  ; XREF OUT: 0x0803AF92:sub_803AF92
  08034664  04F22704          ADDW    R4, R4, #0x27 ; '''
  08034668  A07A              LDRB    R0, [R4,#(byte_20001075 - 0x2000106B)]  ; XREF OUT: 0x20001075:byte_20001075
  0803466A  68B1              CBZ     R0, loc_8034688  ; XREF OUT: 0x08034688:loc_8034688
  0803466C  0620              MOVS    R0, #6
  0803466E  8DF81800          STRB.W  R0, [SP,#0x28+var_10]
  08034672  0FF26820          ADR.W   R0, unk_80348DC  ; XREF OUT: 0x080348DC:unk_80348DC
  08034676  0CE0              B       loc_8034692  ; XREF OUT: 0x08034692:loc_8034692
loc_8034688:
  ; XREF IN: 0x0803466A(Code_Near_Jump)
  08034688  0520              MOVS    R0, #5
  0803468A  8DF81800          STRB.W  R0, [SP,#0x28+var_10]
  0803468E  0FF25420          ADR.W   R0, aSplit; "SPLIT"  ; XREF OUT: 0x080348E4:aSplit
loc_8034692:
  ; XREF IN: 0x08034676(Code_Near_Jump)
  08034692  0590              STR     R0, [SP,#0x28+var_14]
  08034694  9DF81800          LDRB.W  R0, [SP,#0x28+var_10]
  08034698  0190              STR     R0, [SP,#0x28+var_24]
  0803469A  0598              LDR     R0, [SP,#0x28+var_14]
  0803469C  0090              STR     R0, [SP,#0x28+var_28]
  0803469E  1823              MOVS    R3, #0x18
  080346A0  2F22              MOVS    R2, #0x2F ; '/'
  080346A2  1821              MOVS    R1, #0x18
  080346A4  9620              MOVS    R0, #0x96
  080346A6  07F0F8FC          BL      sub_803C09A  ; XREF OUT: 0x0803C09A:sub_803C09A
  080346AA  0420              MOVS    R0, #4
  080346AC  0190              STR     R0, [SP,#0x28+var_24]
  080346AE  0FF23C20          ADR.W   R0, aMemo; "MEMO"  ; XREF OUT: 0x080348EC:aMemo
  080346B2  0090              STR     R0, [SP,#0x28+var_28]
  080346B4  1823              MOVS    R3, #0x18
  080346B6  2F22              MOVS    R2, #0x2F ; '/'
  080346B8  3221              MOVS    R1, #0x32 ; '2'
  080346BA  9620              MOVS    R0, #0x96
  080346BC  07F0EDFC          BL      sub_803C09A  ; XREF OUT: 0x0803C09A:sub_803C09A
  080346C0  0320              MOVS    R0, #3
  080346C2  0190              STR     R0, [SP,#0x28+var_24]
  080346C4  6EA0              ADR     R0, unk_8034880  ; XREF OUT: 0x08034880:unk_8034880
  080346C6  0090              STR     R0, [SP,#0x28+var_28]
  080346C8  1823              MOVS    R3, #0x18
  080346CA  2F22              MOVS    R2, #0x2F ; '/'
  080346CC  4C21              MOVS    R1, #0x4C ; 'L'
  080346CE  9620              MOVS    R0, #0x96
  080346D0  07F0E3FC          BL      sub_803C09A  ; XREF OUT: 0x0803C09A:sub_803C09A
  080346D4  0520              MOVS    R0, #5
  080346D6  0290              STR     R0, [SP,#0x28+var_20]
  080346D8  0E20              MOVS    R0, #0xE
  080346DA  0190              STR     R0, [SP,#0x28+var_24]
  080346DC  DFF8840C          LDR.W   R0, =unk_804BDCC  ; XREF OUT: 0x08035364:off_8035364, 0x0804BDCC:unk_804BDCC
  080346E0  0090              STR     R0, [SP,#0x28+var_28]
  080346E2  1823              MOVS    R3, #0x18
  080346E4  2F22              MOVS    R2, #0x2F ; '/'
  080346E6  6621              MOVS    R1, #0x66 ; 'f'
  080346E8  9620              MOVS    R0, #0x96
  080346EA  07F0F8FC          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  080346EE  E07A              LDRB    R0, [R4,#(byte_20001076 - 0x2000106B)]  ; XREF OUT: 0x20001076:byte_20001076
  080346F0  0128              CMP     R0, #1
  080346F2  06D1              BNE     loc_8034702  ; XREF OUT: 0x08034702:loc_8034702
  080346F4  0090              STR     R0, [SP,#0x28+var_28]
  080346F6  1923              MOVS    R3, #0x19
  080346F8  3022              MOVS    R2, #0x30 ; '0'
  080346FA  1721              MOVS    R1, #0x17
  080346FC  FBF774FA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08034700  A6E0              B       loc_8034850  ; XREF OUT: 0x08034850:loc_8034850
loc_8034702:
  ; XREF IN: 0x080346F2(Code_Near_Jump)
  08034702  0228              CMP     R0, #2
  08034704  08D1              BNE     loc_8034718  ; XREF OUT: 0x08034718:loc_8034718
  08034706  0120              MOVS    R0, #1
  08034708  0090              STR     R0, [SP,#0x28+var_28]
  0803470A  1923              MOVS    R3, #0x19
  0803470C  3022              MOVS    R2, #0x30 ; '0'
  0803470E  1721              MOVS    R1, #0x17
  08034710  3220              MOVS    R0, #0x32 ; '2'
  08034712  FBF769FA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08034716  9BE0              B       loc_8034850  ; XREF OUT: 0x08034850:loc_8034850
loc_8034718:
  ; XREF IN: 0x08034704(Code_Near_Jump)
  08034718  0328              CMP     R0, #3
  0803471A  05D1              BNE     loc_8034728  ; XREF OUT: 0x08034728:loc_8034728
  0803471C  0120              MOVS    R0, #1
  0803471E  0090              STR     R0, [SP,#0x28+var_28]
  08034720  1923              MOVS    R3, #0x19
  08034722  3022              MOVS    R2, #0x30 ; '0'
  08034724  1721              MOVS    R1, #0x17
  08034726  55E0              B       loc_80347D4  ; XREF OUT: 0x080347D4:loc_80347D4
loc_8034728:
  ; XREF IN: 0x0803471A(Code_Near_Jump)
  08034728  0428              CMP     R0, #4
  0803472A  07D1              BNE     loc_803473C  ; XREF OUT: 0x0803473C:loc_803473C
  0803472C  0120              MOVS    R0, #1
  0803472E  0090              STR     R0, [SP,#0x28+var_28]
  08034730  1923              MOVS    R3, #0x19
  08034732  3022              MOVS    R2, #0x30 ; '0'
  08034734  3121              MOVS    R1, #0x31 ; '1'
  08034736  FBF757FA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0803473A  89E0              B       loc_8034850  ; XREF OUT: 0x08034850:loc_8034850
loc_803473C:
  ; XREF IN: 0x0803472A(Code_Near_Jump)
  0803473C  0528              CMP     R0, #5
  0803473E  08D1              BNE     loc_8034752  ; XREF OUT: 0x08034752:loc_8034752
  08034740  0120              MOVS    R0, #1
  08034742  0090              STR     R0, [SP,#0x28+var_28]
  08034744  1923              MOVS    R3, #0x19
  08034746  3022              MOVS    R2, #0x30 ; '0'
  08034748  3121              MOVS    R1, #0x31 ; '1'
  0803474A  3220              MOVS    R0, #0x32 ; '2'
  0803474C  FBF74CFA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08034750  7EE0              B       loc_8034850  ; XREF OUT: 0x08034850:loc_8034850
loc_8034752:
  ; XREF IN: 0x0803473E(Code_Near_Jump)
  08034752  0628              CMP     R0, #6
  08034754  05D1              BNE     loc_8034762  ; XREF OUT: 0x08034762:loc_8034762
  08034756  0120              MOVS    R0, #1
  08034758  0090              STR     R0, [SP,#0x28+var_28]
  0803475A  1923              MOVS    R3, #0x19
  0803475C  3022              MOVS    R2, #0x30 ; '0'
  0803475E  3121              MOVS    R1, #0x31 ; '1'
  08034760  38E0              B       loc_80347D4  ; XREF OUT: 0x080347D4:loc_80347D4
loc_8034762:
  ; XREF IN: 0x08034754(Code_Near_Jump)
  08034762  0728              CMP     R0, #7
  08034764  07D1              BNE     loc_8034776  ; XREF OUT: 0x08034776:loc_8034776
  08034766  0120              MOVS    R0, #1
  08034768  0090              STR     R0, [SP,#0x28+var_28]
  0803476A  1923              MOVS    R3, #0x19
  0803476C  3022              MOVS    R2, #0x30 ; '0'
  0803476E  4B21              MOVS    R1, #0x4B ; 'K'
  08034770  FBF73AFA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08034774  6CE0              B       loc_8034850  ; XREF OUT: 0x08034850:loc_8034850
loc_8034776:
  ; XREF IN: 0x08034764(Code_Near_Jump)
  08034776  0828              CMP     R0, #8
  08034778  08D1              BNE     loc_803478C  ; XREF OUT: 0x0803478C:loc_803478C
  0803477A  0120              MOVS    R0, #1
  0803477C  0090              STR     R0, [SP,#0x28+var_28]
  0803477E  1923              MOVS    R3, #0x19
  08034780  3022              MOVS    R2, #0x30 ; '0'
  08034782  4B21              MOVS    R1, #0x4B ; 'K'
  08034784  3220              MOVS    R0, #0x32 ; '2'
  08034786  FBF72FFA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0803478A  61E0              B       loc_8034850  ; XREF OUT: 0x08034850:loc_8034850
loc_803478C:
  ; XREF IN: 0x08034778(Code_Near_Jump)
  0803478C  0928              CMP     R0, #9
  0803478E  05D1              BNE     loc_803479C  ; XREF OUT: 0x0803479C:loc_803479C
  08034790  0120              MOVS    R0, #1
  08034792  0090              STR     R0, [SP,#0x28+var_28]
  08034794  1923              MOVS    R3, #0x19
  08034796  3022              MOVS    R2, #0x30 ; '0'
  08034798  4B21              MOVS    R1, #0x4B ; 'K'
  0803479A  1BE0              B       loc_80347D4  ; XREF OUT: 0x080347D4:loc_80347D4
loc_803479C:
  ; XREF IN: 0x0803478E(Code_Near_Jump)
  0803479C  0B28              CMP     R0, #0xB
  0803479E  07D1              BNE     loc_80347B0  ; XREF OUT: 0x080347B0:loc_80347B0
  080347A0  0120              MOVS    R0, #1
  080347A2  0090              STR     R0, [SP,#0x28+var_28]
  080347A4  1A23              MOVS    R3, #0x1A
  080347A6  3022              MOVS    R2, #0x30 ; '0'
  080347A8  6521              MOVS    R1, #0x65 ; 'e'
  080347AA  FBF71DFA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  080347AE  4FE0              B       loc_8034850  ; XREF OUT: 0x08034850:loc_8034850
loc_80347B0:
  ; XREF IN: 0x0803479E(Code_Near_Jump)
  080347B0  0A28              CMP     R0, #0xA
  080347B2  08D1              BNE     loc_80347C6  ; XREF OUT: 0x080347C6:loc_80347C6
  080347B4  0120              MOVS    R0, #1
  080347B6  0090              STR     R0, [SP,#0x28+var_28]
  080347B8  1A23              MOVS    R3, #0x1A
  080347BA  3022              MOVS    R2, #0x30 ; '0'
  080347BC  6521              MOVS    R1, #0x65 ; 'e'
  080347BE  3220              MOVS    R0, #0x32 ; '2'
  080347C0  FBF712FA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  080347C4  44E0              B       loc_8034850  ; XREF OUT: 0x08034850:loc_8034850
loc_80347C6:
  ; XREF IN: 0x080347B2(Code_Near_Jump)
  080347C6  0C28              CMP     R0, #0xC
  080347C8  08D1              BNE     loc_80347DC  ; XREF OUT: 0x080347DC:loc_80347DC
  080347CA  0120              MOVS    R0, #1
  080347CC  0090              STR     R0, [SP,#0x28+var_28]
  080347CE  1A23              MOVS    R3, #0x1A
  080347D0  3022              MOVS    R2, #0x30 ; '0'
  080347D2  6521              MOVS    R1, #0x65 ; 'e'
loc_80347D4:
  ; XREF IN: 0x08034726(Code_Near_Jump), 0x08034760(Code_Near_Jump), 0x0803479A(Code_Near_Jump)
  080347D4  6320              MOVS    R0, #0x63 ; 'c'
  080347D6  FBF707FA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  080347DA  39E0              B       loc_8034850  ; XREF OUT: 0x08034850:loc_8034850
loc_80347DC:
  ; XREF IN: 0x080347C8(Code_Near_Jump)
  080347DC  0D28              CMP     R0, #0xD
  080347DE  0BD1              BNE     loc_80347F8  ; XREF OUT: 0x080347F8:loc_80347F8
  080347E0  0120              MOVS    R0, #1
  080347E2  0090              STR     R0, [SP,#0x28+var_28]
  080347E4  1423              MOVS    R3, #0x14
  080347E6  2B22              MOVS    R2, #0x2B ; '+'
  080347E8  1A21              MOVS    R1, #0x1A
  080347EA  9820              MOVS    R0, #0x98
  080347EC  FBF7FCF9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  080347F0  1823              MOVS    R3, #0x18
  080347F2  2F22              MOVS    R2, #0x2F ; '/'
  080347F4  1821              MOVS    R1, #0x18
  080347F6  28E0              B       loc_803484A  ; XREF OUT: 0x0803484A:loc_803484A
loc_80347F8:
  ; XREF IN: 0x080347DE(Code_Near_Jump)
  080347F8  0E28              CMP     R0, #0xE
  080347FA  0BD1              BNE     loc_8034814  ; XREF OUT: 0x08034814:loc_8034814
  080347FC  0120              MOVS    R0, #1
  080347FE  0090              STR     R0, [SP,#0x28+var_28]
  08034800  1423              MOVS    R3, #0x14
  08034802  2B22              MOVS    R2, #0x2B ; '+'
  08034804  3421              MOVS    R1, #0x34 ; '4'
  08034806  9820              MOVS    R0, #0x98
  08034808  FBF7EEF9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0803480C  1823              MOVS    R3, #0x18
  0803480E  2F22              MOVS    R2, #0x2F ; '/'
  08034810  3221              MOVS    R1, #0x32 ; '2'
  08034812  1AE0              B       loc_803484A  ; XREF OUT: 0x0803484A:loc_803484A
loc_8034814:
  ; XREF IN: 0x080347FA(Code_Near_Jump)
  08034814  0F28              CMP     R0, #0xF
  08034816  0BD1              BNE     loc_8034830  ; XREF OUT: 0x08034830:loc_8034830
  08034818  0120              MOVS    R0, #1
  0803481A  0090              STR     R0, [SP,#0x28+var_28]
  0803481C  1423              MOVS    R3, #0x14
  0803481E  2B22              MOVS    R2, #0x2B ; '+'
  08034820  4E21              MOVS    R1, #0x4E ; 'N'
  08034822  9820              MOVS    R0, #0x98
  08034824  FBF7E0F9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08034828  1823              MOVS    R3, #0x18
  0803482A  2F22              MOVS    R2, #0x2F ; '/'
  0803482C  4C21              MOVS    R1, #0x4C ; 'L'
  0803482E  0CE0              B       loc_803484A  ; XREF OUT: 0x0803484A:loc_803484A
loc_8034830:
  ; XREF IN: 0x08034816(Code_Near_Jump)
  08034830  1028              CMP     R0, #0x10
  08034832  0DD1              BNE     loc_8034850  ; XREF OUT: 0x08034850:loc_8034850
  08034834  0120              MOVS    R0, #1
  08034836  0090              STR     R0, [SP,#0x28+var_28]
  08034838  1423              MOVS    R3, #0x14
  0803483A  2B22              MOVS    R2, #0x2B ; '+'
  0803483C  6821              MOVS    R1, #0x68 ; 'h'
  0803483E  9820              MOVS    R0, #0x98
  08034840  FBF7D2F9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08034844  1823              MOVS    R3, #0x18
  08034846  2F22              MOVS    R2, #0x2F ; '/'
  08034848  6621              MOVS    R1, #0x66 ; 'f'
loc_803484A:
  ; XREF IN: 0x080347F6(Code_Near_Jump), 0x08034812(Code_Near_Jump), 0x0803482E(Code_Near_Jump)
  0803484A  9620              MOVS    R0, #0x96
  0803484C  FAF7D9FB          BL      sub_802F002  ; XREF OUT: 0x0802F002:sub_802F002
loc_8034850:
  ; XREF IN: 0x08034700(Code_Near_Jump), 0x08034716(Code_Near_Jump), 0x0803473A(Code_Near_Jump), 0x08034750(Code_Near_Jump), 0x08034774(Code_Near_Jump), 0x0803478A(Code_Near_Jump), 0x080347AE(Code_Near_Jump), 0x080347C4(Code_Near_Jump), ... (+2)
  08034850  07B0              ADD     SP, SP, #0x1C
  08034852  30BD              POP     {R4,R5,PC}
