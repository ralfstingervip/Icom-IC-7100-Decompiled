; ============================================================================
; Function: sub_80348F4
; Address:  0x080348F4 - 0x08034E86 (size=1426 bytes, chunks=1)
; Callees (13):
;   -> 0x0802EEAC (sub_802EEAC) [Code_Near_Call]
;   -> 0x0802F0FA (sub_802F0FA) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x08030648 (sub_8030648) [Code_Near_Call]
;   -> 0x080306FE (sub_80306FE) [Code_Near_Call]
;   -> 0x080306A8 (sub_8030688) [Code_Near_Call]
;   -> 0x0803C078 (sub_803C078) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803AF92 (sub_803AF92) [Code_Near_Call]
;   -> 0x0803C09A (sub_803C09A) [Code_Near_Call]
;   -> 0x0803C0DE (sub_803C0DE) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
;   -> 0x0802F002 (sub_802F002) [Code_Near_Call]
; Strings referenced (5):
;   0x08034EAC: 'GENE'
;   0x08034EB4: 'CW-R'
;   0x08034EBC: 'RTTY'
;   0x08034EC4: 'RTTY-R'
;   0x08034ECC: 'F-INP'
; ============================================================================

sub_80348F4:
  ; XREF IN: 0x08040754(Data_Offset)
  080348F4  70B5              PUSH    {R4-R6,LR}
  080348F6  8CB0              SUB     SP, SP, #0x30
  080348F8  03A8              ADD     R0, SP, #0x40+var_34
  080348FA  0021              MOVS    R1, #0
  080348FC  0160              STR     R1, [R0]
  080348FE  C822              MOVS    R2, #0xC8
  08034900  1621              MOVS    R1, #0x16
  08034902  0020              MOVS    R0, #0
  08034904  FAF7D2FA          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08034908  C822              MOVS    R2, #0xC8
  0803490A  3021              MOVS    R1, #0x30 ; '0'
  0803490C  0020              MOVS    R0, #0
  0803490E  FAF7CDFA          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08034912  9422              MOVS    R2, #0x94
  08034914  4A21              MOVS    R1, #0x4A ; 'J'
  08034916  0020              MOVS    R0, #0
  08034918  FAF7C8FA          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803491C  9422              MOVS    R2, #0x94
  0803491E  6421              MOVS    R1, #0x64 ; 'd'
  08034920  0020              MOVS    R0, #0
  08034922  FAF7C3FA          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08034926  C822              MOVS    R2, #0xC8
  08034928  7F21              MOVS    R1, #0x7F
  0803492A  0020              MOVS    R0, #0
  0803492C  FAF7BEFA          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08034930  6A22              MOVS    R2, #0x6A ; 'j'
  08034932  1621              MOVS    R1, #0x16
  08034934  0020              MOVS    R0, #0
  08034936  FAF7E0FB          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  0803493A  6A22              MOVS    R2, #0x6A ; 'j'
  0803493C  1621              MOVS    R1, #0x16
  0803493E  3120              MOVS    R0, #0x31 ; '1'
  08034940  FAF7DBFB          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08034944  6A22              MOVS    R2, #0x6A ; 'j'
  08034946  1621              MOVS    R1, #0x16
  08034948  6220              MOVS    R0, #0x62 ; 'b'
  0803494A  FAF7D6FB          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  0803494E  6A22              MOVS    R2, #0x6A ; 'j'
  08034950  1621              MOVS    R1, #0x16
  08034952  9320              MOVS    R0, #0x93
  08034954  FAF7D1FB          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08034958  6A22              MOVS    R2, #0x6A ; 'j'
  0803495A  1621              MOVS    R1, #0x16
  0803495C  C720              MOVS    R0, #0xC7
  0803495E  FAF7CCFB          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08034962  0320              MOVS    R0, #3
  08034964  8DF81000          STRB.W  R0, [SP,#0x40+var_30]
  08034968  0120              MOVS    R0, #1
  0803496A  8DF81900          STRB.W  R0, [SP,#0x40+var_27]
  0803496E  0020              MOVS    R0, #0
  08034970  8DF81A00          STRB.W  R0, [SP,#0x40+var_26]
  08034974  0120              MOVS    R0, #1
  08034976  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  0803497A  1E20              MOVS    R0, #0x1E
  0803497C  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  08034980  3020              MOVS    R0, #0x30 ; '0'
  08034982  8DF80E00          STRB.W  R0, [SP,#0x40+var_32]
  08034986  97A0              ADR     R0, loc_8034BE4  ; XREF OUT: 0x08034BE4:loc_8034BE4
  08034988  0590              STR     R0, [SP,#0x40+var_2C]
  0803498A  0320              MOVS    R0, #3
  0803498C  8DF81800          STRB.W  R0, [SP,#0x40+var_28]
  08034990  0022              MOVS    R2, #0
  08034992  04A9              ADD     R1, SP, #0x40+var_30
  08034994  03A8              ADD     R0, SP, #0x40+var_34
  08034996  05F01DFE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803499A  3220              MOVS    R0, #0x32 ; '2'
  0803499C  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  080349A0  1E20              MOVS    R0, #0x1E
  080349A2  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  080349A6  3020              MOVS    R0, #0x30 ; '0'
  080349A8  8DF80E00          STRB.W  R0, [SP,#0x40+var_32]
  080349AC  8EA0              ADR     R0, loc_8034BE8  ; XREF OUT: 0x08034BE8:loc_8034BE8
  080349AE  0590              STR     R0, [SP,#0x40+var_2C]
  080349B0  0320              MOVS    R0, #3
  080349B2  8DF81800          STRB.W  R0, [SP,#0x40+var_28]
  080349B6  0022              MOVS    R2, #0
  080349B8  04A9              ADD     R1, SP, #0x40+var_30
  080349BA  03A8              ADD     R0, SP, #0x40+var_34
  080349BC  05F00AFE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080349C0  6320              MOVS    R0, #0x63 ; 'c'
  080349C2  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  080349C6  1E20              MOVS    R0, #0x1E
  080349C8  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  080349CC  3020              MOVS    R0, #0x30 ; '0'
  080349CE  8DF80E00          STRB.W  R0, [SP,#0x40+var_32]
  080349D2  86A0              ADR     R0, loc_8034BEC  ; XREF OUT: 0x08034BEC:loc_8034BEC
  080349D4  0590              STR     R0, [SP,#0x40+var_2C]
  080349D6  0120              MOVS    R0, #1
  080349D8  8DF81800          STRB.W  R0, [SP,#0x40+var_28]
  080349DC  0022              MOVS    R2, #0
  080349DE  04A9              ADD     R1, SP, #0x40+var_30
  080349E0  03A8              ADD     R0, SP, #0x40+var_34
  080349E2  05F0F7FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080349E6  0120              MOVS    R0, #1
  080349E8  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  080349EC  3820              MOVS    R0, #0x38 ; '8'
  080349EE  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  080349F2  3020              MOVS    R0, #0x30 ; '0'
  080349F4  8DF80E00          STRB.W  R0, [SP,#0x40+var_32]
  080349F8  7DA0              ADR     R0, loc_8034BF0  ; XREF OUT: 0x08034BF0:loc_8034BF0
  080349FA  0590              STR     R0, [SP,#0x40+var_2C]
  080349FC  0220              MOVS    R0, #2
  080349FE  8DF81800          STRB.W  R0, [SP,#0x40+var_28]
  08034A02  0022              MOVS    R2, #0
  08034A04  04A9              ADD     R1, SP, #0x40+var_30
  08034A06  03A8              ADD     R0, SP, #0x40+var_34
  08034A08  05F0E4FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08034A0C  3220              MOVS    R0, #0x32 ; '2'
  08034A0E  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  08034A12  3820              MOVS    R0, #0x38 ; '8'
  08034A14  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  08034A18  3020              MOVS    R0, #0x30 ; '0'
  08034A1A  8DF80E00          STRB.W  R0, [SP,#0x40+var_32]
  08034A1E  75A0              ADR     R0, loc_8034BF4  ; XREF OUT: 0x08034BF4:loc_8034BF4
  08034A20  0590              STR     R0, [SP,#0x40+var_2C]
  08034A22  0220              MOVS    R0, #2
  08034A24  8DF81800          STRB.W  R0, [SP,#0x40+var_28]
  08034A28  0022              MOVS    R2, #0
  08034A2A  04A9              ADD     R1, SP, #0x40+var_30
  08034A2C  03A8              ADD     R0, SP, #0x40+var_34
  08034A2E  05F0D1FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08034A32  6320              MOVS    R0, #0x63 ; 'c'
  08034A34  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  08034A38  3820              MOVS    R0, #0x38 ; '8'
  08034A3A  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  08034A3E  3020              MOVS    R0, #0x30 ; '0'
  08034A40  8DF80E00          STRB.W  R0, [SP,#0x40+var_32]
  08034A44  6CA0              ADR     R0, loc_8034BF8  ; XREF OUT: 0x08034BF8:loc_8034BF8
  08034A46  0590              STR     R0, [SP,#0x40+var_2C]
  08034A48  0220              MOVS    R0, #2
  08034A4A  8DF81800          STRB.W  R0, [SP,#0x40+var_28]
  08034A4E  0022              MOVS    R2, #0
  08034A50  04A9              ADD     R1, SP, #0x40+var_30
  08034A52  03A8              ADD     R0, SP, #0x40+var_34
  08034A54  05F0BEFD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08034A58  0120              MOVS    R0, #1
  08034A5A  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  08034A5E  5220              MOVS    R0, #0x52 ; 'R'
  08034A60  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  08034A64  3020              MOVS    R0, #0x30 ; '0'
  08034A66  8DF80E00          STRB.W  R0, [SP,#0x40+var_32]
  08034A6A  64A0              ADR     R0, loc_8034BFC  ; XREF OUT: 0x08034BFC:loc_8034BFC
  08034A6C  0590              STR     R0, [SP,#0x40+var_2C]
  08034A6E  0220              MOVS    R0, #2
  08034A70  8DF81800          STRB.W  R0, [SP,#0x40+var_28]
  08034A74  0022              MOVS    R2, #0
  08034A76  04A9              ADD     R1, SP, #0x40+var_30
  08034A78  03A8              ADD     R0, SP, #0x40+var_34
  08034A7A  05F0ABFD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08034A7E  3220              MOVS    R0, #0x32 ; '2'
  08034A80  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  08034A84  5220              MOVS    R0, #0x52 ; 'R'
  08034A86  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  08034A8A  3020              MOVS    R0, #0x30 ; '0'
  08034A8C  8DF80E00          STRB.W  R0, [SP,#0x40+var_32]
  08034A90  5BA0              ADR     R0, loc_8034C00  ; XREF OUT: 0x08034C00:loc_8034C00
  08034A92  0590              STR     R0, [SP,#0x40+var_2C]
  08034A94  0220              MOVS    R0, #2
  08034A96  8DF81800          STRB.W  R0, [SP,#0x40+var_28]
  08034A9A  0022              MOVS    R2, #0
  08034A9C  04A9              ADD     R1, SP, #0x40+var_30
  08034A9E  03A8              ADD     R0, SP, #0x40+var_34
  08034AA0  05F098FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08034AA4  6320              MOVS    R0, #0x63 ; 'c'
  08034AA6  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  08034AAA  5220              MOVS    R0, #0x52 ; 'R'
  08034AAC  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  08034AB0  3020              MOVS    R0, #0x30 ; '0'
  08034AB2  8DF80E00          STRB.W  R0, [SP,#0x40+var_32]
  08034AB6  53A0              ADR     R0, loc_8034C04  ; XREF OUT: 0x08034C04:loc_8034C04
  08034AB8  0590              STR     R0, [SP,#0x40+var_2C]
  08034ABA  0220              MOVS    R0, #2
  08034ABC  8DF81800          STRB.W  R0, [SP,#0x40+var_28]
  08034AC0  0022              MOVS    R2, #0
  08034AC2  04A9              ADD     R1, SP, #0x40+var_30
  08034AC4  03A8              ADD     R0, SP, #0x40+var_34
  08034AC6  05F085FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08034ACA  0120              MOVS    R0, #1
  08034ACC  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  08034AD0  6C20              MOVS    R0, #0x6C ; 'l'
  08034AD2  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  08034AD6  3020              MOVS    R0, #0x30 ; '0'
  08034AD8  8DF80E00          STRB.W  R0, [SP,#0x40+var_32]
  08034ADC  4AA0              ADR     R0, loc_8034C08  ; XREF OUT: 0x08034C08:loc_8034C08
  08034ADE  0590              STR     R0, [SP,#0x40+var_2C]
  08034AE0  0220              MOVS    R0, #2
  08034AE2  8DF81800          STRB.W  R0, [SP,#0x40+var_28]
  08034AE6  0022              MOVS    R2, #0
  08034AE8  04A9              ADD     R1, SP, #0x40+var_30
  08034AEA  03A8              ADD     R0, SP, #0x40+var_34
  08034AEC  05F072FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08034AF0  3220              MOVS    R0, #0x32 ; '2'
  08034AF2  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  08034AF6  6C20              MOVS    R0, #0x6C ; 'l'
  08034AF8  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  08034AFC  3020              MOVS    R0, #0x30 ; '0'
  08034AFE  8DF80E00          STRB.W  R0, [SP,#0x40+var_32]
  08034B02  42A0              ADR     R0, loc_8034C0C  ; XREF OUT: 0x08034C0C:loc_8034C0C
  08034B04  0590              STR     R0, [SP,#0x40+var_2C]
  08034B06  0320              MOVS    R0, #3
  08034B08  8DF81800          STRB.W  R0, [SP,#0x40+var_28]
  08034B0C  0022              MOVS    R2, #0
  08034B0E  04A9              ADD     R1, SP, #0x40+var_30
  08034B10  03A8              ADD     R0, SP, #0x40+var_34
  08034B12  05F05FFD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08034B16  6320              MOVS    R0, #0x63 ; 'c'
  08034B18  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  08034B1C  6C20              MOVS    R0, #0x6C ; 'l'
  08034B1E  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  08034B22  3020              MOVS    R0, #0x30 ; '0'
  08034B24  8DF80E00          STRB.W  R0, [SP,#0x40+var_32]
  08034B28  D7A0              ADR     R0, unk_8034E88  ; XREF OUT: 0x08034E88:unk_8034E88
  08034B2A  0590              STR     R0, [SP,#0x40+var_2C]
  08034B2C  0320              MOVS    R0, #3
  08034B2E  8DF81800          STRB.W  R0, [SP,#0x40+var_28]
  08034B32  0022              MOVS    R2, #0
  08034B34  04A9              ADD     R1, SP, #0x40+var_30
  08034B36  03A8              ADD     R0, SP, #0x40+var_34
  08034B38  05F04CFD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08034B3C  9420              MOVS    R0, #0x94
  08034B3E  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  08034B42  1E20              MOVS    R0, #0x1E
  08034B44  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  08034B48  3320              MOVS    R0, #0x33 ; '3'
  08034B4A  8DF80E00          STRB.W  R0, [SP,#0x40+var_32]
  08034B4E  0FF25C30          ADR.W   R0, aGene; "GENE"  ; XREF OUT: 0x08034EAC:aGene
  08034B52  0590              STR     R0, [SP,#0x40+var_2C]
  08034B54  0420              MOVS    R0, #4
  08034B56  8DF81800          STRB.W  R0, [SP,#0x40+var_28]
  08034B5A  0022              MOVS    R2, #0
  08034B5C  04A9              ADD     R1, SP, #0x40+var_30
  08034B5E  03A8              ADD     R0, SP, #0x40+var_34
  08034B60  05F038FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08034B64  1421              MOVS    R1, #0x14
  08034B66  07A8              ADD     R0, SP, #0x40+var_24
  08034B68  FBF76EFD          BL      sub_8030648  ; XREF OUT: 0x08030648:sub_8030648
  08034B6C  DFF8F067          LDR.W   R6, =unk_20001044  ; XREF OUT: 0x08035360:off_8035360, 0x20001044:unk_20001044
  08034B70  96F82700          LDRB.W  R0, [R6,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  08034B74  C108              LSRS    R1, R0, #3
  08034B76  491E              SUBS    R1, R1, #1; switch 10 cases
  08034B78  0929              CMP     R1, #9
  08034B7A  5CD8              BHI     def_8034B7C; jumptable 08034B7C default case  ; XREF OUT: 0x08034C36:def_8034B7C
  08034B7C  DFE801F0          TBB.W   [PC,R1]; switch jump  ; XREF OUT: 0x08034B8A:loc_8034B8A, 0x08034B90:loc_8034B90, 0x08034BA4:loc_8034BA4, 0x08034BB8:loc_8034BB8
jpt_8034B7C:
  08034B80  08                DCB 8; jump table for switch statement
  08034B81  12                DCB 0x12
  08034B82  2F                DCB 0x2F
  08034B83  48                DCB 0x48
  08034B84  4C                DCB 0x4C
  08034B85  50                DCB 0x50
  08034B86  1C                DCB 0x1C
  08034B87  21                DCB 0x21
  08034B88  57                DCB 0x57
  08034B89  05                DCB 5
loc_8034B8A:
  ; XREF IN: 0x08034B7C(Code_Near_Jump)
  08034B8A  0322              MOVS    R2, #3; jumptable 08034B7C case 10
  08034B8C  BFA1              ADR     R1, unk_8034E8C  ; XREF OUT: 0x08034E8C:unk_8034E8C
  08034B8E  4AE0              B       loc_8034C26  ; XREF OUT: 0x08034C26:loc_8034C26
loc_8034B90:
  ; XREF IN: 0x08034B7C(Code_Near_Jump)
  08034B90  BFA1              ADR     R1, dword_8034E90; jumptable 08034B7C case 1  ; XREF OUT: 0x08034E90:dword_8034E90
  08034B92  4007              LSLS    R0, R0, #0x1D
  08034B94  07A8              ADD     R0, SP, #0x40+var_24
  08034B96  0A68              LDR     R2, [R1]  ; XREF OUT: 0x08034E90:dword_8034E90
  08034B98  0260              STR     R2, [R0]
  08034B9A  4CD5              BPL     def_8034B7C; jumptable 08034B7C default case  ; XREF OUT: 0x08034C36:def_8034B7C
  08034B9C  BDA1              ADR     R1, unk_8034E94  ; XREF OUT: 0x08034E94:unk_8034E94
  08034B9E  FBF7AEFD          BL      sub_80306FE  ; XREF OUT: 0x080306FE:sub_80306FE
  08034BA2  48E0              B       def_8034B7C; jumptable 08034B7C default case  ; XREF OUT: 0x08034C36:def_8034B7C
loc_8034BA4:
  ; XREF IN: 0x08034B7C(Code_Near_Jump)
  08034BA4  BCA1              ADR     R1, dword_8034E98; jumptable 08034B7C case 2  ; XREF OUT: 0x08034E98:dword_8034E98
  08034BA6  4007              LSLS    R0, R0, #0x1D
  08034BA8  07A8              ADD     R0, SP, #0x40+var_24
  08034BAA  0A68              LDR     R2, [R1]  ; XREF OUT: 0x08034E98:dword_8034E98
  08034BAC  0260              STR     R2, [R0]
  08034BAE  42D5              BPL     def_8034B7C; jumptable 08034B7C default case  ; XREF OUT: 0x08034C36:def_8034B7C
  08034BB0  B8A1              ADR     R1, unk_8034E94  ; XREF OUT: 0x08034E94:unk_8034E94
  08034BB2  FBF7A4FD          BL      sub_80306FE  ; XREF OUT: 0x080306FE:sub_80306FE
  08034BB6  3EE0              B       def_8034B7C; jumptable 08034B7C default case  ; XREF OUT: 0x08034C36:def_8034B7C
loc_8034BB8:
  ; XREF IN: 0x08034B7C(Code_Near_Jump)
  08034BB8  B8A1              ADR     R1, unk_8034E9C; jumptable 08034B7C case 7  ; XREF OUT: 0x08034E9C:unk_8034E9C
  08034BBA  4007              LSLS    R0, R0, #0x1D
  08034BBC  04D4              BMI     loc_8034BC8  ; XREF OUT: 0x08034BC8:loc_8034BC8
  08034BBE  0322              MOVS    R2, #3
  08034BC0  31E0              B       loc_8034C26  ; XREF OUT: 0x08034C26:loc_8034C26
loc_8034BC2:
  ; XREF IN: 0x08034B7C(Code_Near_Jump)
  08034BC2  B7A1              ADR     R1, unk_8034EA0; jumptable 08034B7C case 8  ; XREF OUT: 0x08034EA0:unk_8034EA0
  08034BC4  4007              LSLS    R0, R0, #0x1D
  08034BC6  08D5              BPL     loc_8034BDA  ; XREF OUT: 0x08034BDA:loc_8034BDA
loc_8034BC8:
  ; XREF IN: 0x08034BBC(Code_Near_Jump)
  08034BC8  0322              MOVS    R2, #3
  08034BCA  07A8              ADD     R0, SP, #0x40+var_24
  08034BCC  FBF76CFD          BL      loc_80306A8  ; XREF OUT: 0x080306A8:loc_80306A8
  08034BD0  B0A1              ADR     R1, unk_8034E94  ; XREF OUT: 0x08034E94:unk_8034E94
  08034BD2  07A8              ADD     R0, SP, #0x40+var_24
  08034BD4  FBF793FD          BL      sub_80306FE  ; XREF OUT: 0x080306FE:sub_80306FE
  08034BD8  2DE0              B       def_8034B7C; jumptable 08034B7C default case  ; XREF OUT: 0x08034C36:def_8034B7C
loc_8034BDA:
  ; XREF IN: 0x08034BC6(Code_Near_Jump)
  08034BDA  0322              MOVS    R2, #3
  08034BDC  23E0              B       loc_8034C26  ; XREF OUT: 0x08034C26:loc_8034C26
loc_8034BDE:
  ; XREF IN: 0x08034B7C(Code_Near_Jump)
  08034BDE  0322              MOVS    R2, #3; jumptable 08034B7C case 3
  08034BE0  B0A1              ADR     R1, unk_8034EA4  ; XREF OUT: 0x08034EA4:unk_8034EA4
  08034BE2  20E0              B       loc_8034C26  ; XREF OUT: 0x08034C26:loc_8034C26
loc_8034BE4:
  ; XREF IN: 0x08034986(Data_Offset)
  08034BE4  312E              CMP     R6, #0x31 ; '1'
  08034BE6  3800              MOVS    R0, R7
loc_8034BE8:
  ; XREF IN: 0x080349AC(Data_Offset)
  08034BE8  332E              CMP     R6, #0x33 ; '3'
  08034BEA  3500              MOVS    R5, R6
loc_8034BEC:
  ; XREF IN: 0x080349D2(Data_Offset)
  08034BEC  3700              MOVS    R7, R6
  08034BEE  0000              MOVS    R0, R0
loc_8034BF0:
  ; XREF IN: 0x080349F8(Data_Offset)
  08034BF0  310F              LSRS    R1, R6, #0x1C
  08034BF2  0000              MOVS    R0, R0
loc_8034BF4:
  ; XREF IN: 0x08034A1E(Data_Offset)
  08034BF4  3134              ADDS    R4, #0x31 ; '1'
  08034BF6  0000              MOVS    R0, R0
loc_8034BF8:
  ; XREF IN: 0x08034A44(Data_Offset)
  08034BF8  3138              SUBS    R0, #0x31 ; '1'
  08034BFA  0000              MOVS    R0, R0
loc_8034BFC:
  ; XREF IN: 0x08034A6A(Data_Offset)
  08034BFC  3231              ADDS    R1, #0x32 ; '2'
  08034BFE  0000              MOVS    R0, R0
loc_8034C00:
  ; XREF IN: 0x08034A90(Data_Offset)
  08034C00  3234              ADDS    R4, #0x32 ; '2'
  08034C02  0000              MOVS    R0, R0
loc_8034C04:
  ; XREF IN: 0x08034AB6(Data_Offset)
  08034C04  3238              SUBS    R0, #0x32 ; '2'
  08034C06  0000              MOVS    R0, R0
loc_8034C08:
  ; XREF IN: 0x08034ADC(Data_Offset)
  08034C08  350F              LSRS    R5, R6, #0x1C
  08034C0A  0000              MOVS    R0, R0
loc_8034C0C:
  ; XREF IN: 0x08034B02(Data_Offset)
  08034C0C  3134              ADDS    R4, #0x31 ; '1'
  08034C0E  3400              MOVS    R4, R6
loc_8034C10:
  ; XREF IN: 0x08034B7C(Code_Near_Jump)
  08034C10  0522              MOVS    R2, #5; jumptable 08034B7C case 4
  08034C12  0FF2A021          ADR.W   R1, aCwR; "CW-R"  ; XREF OUT: 0x08034EB4:aCwR
  08034C16  06E0              B       loc_8034C26  ; XREF OUT: 0x08034C26:loc_8034C26
loc_8034C18:
  ; XREF IN: 0x08034B7C(Code_Near_Jump)
  08034C18  0522              MOVS    R2, #5; jumptable 08034B7C case 5
  08034C1A  0FF2A021          ADR.W   R1, aRtty; "RTTY"  ; XREF OUT: 0x08034EBC:aRtty
  08034C1E  02E0              B       loc_8034C26  ; XREF OUT: 0x08034C26:loc_8034C26
loc_8034C20:
  ; XREF IN: 0x08034B7C(Code_Near_Jump)
  08034C20  0722              MOVS    R2, #7; jumptable 08034B7C case 6
  08034C22  0FF2A021          ADR.W   R1, aRttyR_0; "RTTY-R"  ; XREF OUT: 0x08034EC4:aRttyR_0
loc_8034C26:
  ; XREF IN: 0x08034B8E(Code_Near_Jump), 0x08034BC0(Code_Near_Jump), 0x08034BDC(Code_Near_Jump), 0x08034BE2(Code_Near_Jump), 0x08034C16(Code_Near_Jump), 0x08034C1E(Code_Near_Jump)
  08034C26  07A8              ADD     R0, SP, #0x40+var_24
  08034C28  FBF73EFD          BL      loc_80306A8  ; XREF OUT: 0x080306A8:loc_80306A8
  08034C2C  03E0              B       def_8034B7C; jumptable 08034B7C default case  ; XREF OUT: 0x08034C36:def_8034B7C
loc_8034C2E:
  ; XREF IN: 0x08034B7C(Code_Near_Jump)
  08034C2E  9EA0              ADR     R0, dword_8034EA8; jumptable 08034B7C case 9  ; XREF OUT: 0x08034EA8:dword_8034EA8
  08034C30  07A9              ADD     R1, SP, #0x40+var_24
  08034C32  0268              LDR     R2, [R0]  ; XREF OUT: 0x08034EA8:dword_8034EA8
  08034C34  0A60              STR     R2, [R1]
def_8034B7C:
  ; XREF IN: 0x08034B7A(Code_Near_Jump), 0x08034B9A(Code_Near_Jump), 0x08034BA2(Code_Near_Jump), 0x08034BAE(Code_Near_Jump), 0x08034BB6(Code_Near_Jump), 0x08034BD8(Code_Near_Jump), 0x08034C2C(Code_Near_Jump)
  08034C36  0220              MOVS    R0, #2; jumptable 08034B7C default case
  08034C38  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  08034C3C  0120              MOVS    R0, #1
  08034C3E  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  08034C42  0220              MOVS    R0, #2
  08034C44  8DF81000          STRB.W  R0, [SP,#0x40+var_30]
  08034C48  1420              MOVS    R0, #0x14
  08034C4A  8DF81800          STRB.W  R0, [SP,#0x40+var_28]
  08034C4E  07A8              ADD     R0, SP, #0x40+var_24
  08034C50  0590              STR     R0, [SP,#0x40+var_2C]
  08034C52  0020              MOVS    R0, #0
  08034C54  8DF81900          STRB.W  R0, [SP,#0x40+var_27]
  08034C58  8DF81A00          STRB.W  R0, [SP,#0x40+var_26]
  08034C5C  0122              MOVS    R2, #1
  08034C5E  04A9              ADD     R1, SP, #0x40+var_30
  08034C60  03A8              ADD     R0, SP, #0x40+var_34
  08034C62  05F0B7FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08034C66  06F22704          ADDW    R4, R6, #0x27 ; '''
  08034C6A  6078              LDRB    R0, [R4,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  08034C6C  4006              LSLS    R0, R0, #0x19
  08034C6E  06D5              BPL     loc_8034C7E  ; XREF OUT: 0x08034C7E:loc_8034C7E
  08034C70  0023              MOVS    R3, #0
  08034C72  DFF8602A          LDR.W   R2, =unk_804BCBC  ; XREF OUT: 0x080356D4:off_80356D4, 0x0804BCBC:unk_804BCBC
  08034C76  0021              MOVS    R1, #0
  08034C78  5220              MOVS    R0, #0x52 ; 'R'
  08034C7A  07F0FDF9          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8034C7E:
  ; XREF IN: 0x08034C6E(Code_Near_Jump)
  08034C7E  6078              LDRB    R0, [R4,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  08034C80  0006              LSLS    R0, R0, #0x18
  08034C82  06D5              BPL     loc_8034C92  ; XREF OUT: 0x08034C92:loc_8034C92
  08034C84  0023              MOVS    R3, #0
  08034C86  DFF84C2A          LDR.W   R2, =unk_804BCBC  ; XREF OUT: 0x080356D4:off_80356D4, 0x0804BCBC:unk_804BCBC
  08034C8A  0021              MOVS    R1, #0
  08034C8C  8720              MOVS    R0, #0x87
  08034C8E  07F0F3F9          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8034C92:
  ; XREF IN: 0x08034C82(Code_Near_Jump)
  08034C92  6078              LDRB    R0, [R4,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  08034C94  C106              LSLS    R1, R0, #0x1B
  08034C96  4CBF              ITE MI
  08034C98  8021              MOVMI   R1, #0x80
  08034C9A  0821              MOVPL   R1, #8
  08034C9C  8206              LSLS    R2, R0, #0x1A
  08034C9E  46BF              ITTE MI
  08034CA0  4FF48072          MOVMI.W R2, #0x100
  08034CA4  1143              ORRMI   R1, R2
  08034CA6  41F00801          ORRPL.W R1, R1, #8
  08034CAA  4206              LSLS    R2, R0, #0x19
  08034CAC  4CBF              ITE MI
  08034CAE  41F02001          ORRMI.W R1, R1, #0x20 ; ' '
  08034CB2  41F01001          ORRPL.W R1, R1, #0x10
  08034CB6  0006              LSLS    R0, R0, #0x18
  08034CB8  4CBF              ITE MI
  08034CBA  41F04005          ORRMI.W R5, R1, #0x40 ; '@'
  08034CBE  41F01005          ORRPL.W R5, R1, #0x10
  08034CC2  2D20              MOVS    R0, #0x2D ; '-'
  08034CC4  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  08034CC8  0320              MOVS    R0, #3
  08034CCA  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  08034CCE  0120              MOVS    R0, #1
  08034CD0  8DF81000          STRB.W  R0, [SP,#0x40+var_30]
  08034CD4  0921              MOVS    R1, #9
  08034CD6  06F12900          ADD.W   R0, R6, #0x29 ; ')'
  08034CDA  FBF725F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08034CDE  8DF81800          STRB.W  R0, [SP,#0x40+var_28]
  08034CE2  06F22900          ADDW    R0, R6, #0x29 ; ')'
  08034CE6  0590              STR     R0, [SP,#0x40+var_2C]
  08034CE8  0020              MOVS    R0, #0
  08034CEA  8DF81900          STRB.W  R0, [SP,#0x40+var_27]
  08034CEE  0220              MOVS    R0, #2
  08034CF0  8DF81A00          STRB.W  R0, [SP,#0x40+var_26]
  08034CF4  2B46              MOV     R3, R5
  08034CF6  0022              MOVS    R2, #0
  08034CF8  04A9              ADD     R1, SP, #0x40+var_30
  08034CFA  03A8              ADD     R0, SP, #0x40+var_34
  08034CFC  06F049F9          BL      sub_803AF92  ; XREF OUT: 0x0803AF92:sub_803AF92
  08034D00  0520              MOVS    R0, #5
  08034D02  0190              STR     R0, [SP,#0x40+var_3C]
  08034D04  0FF2C410          ADR.W   R0, aFInp; "F-INP"  ; XREF OUT: 0x08034ECC:aFInp
  08034D08  0090              STR     R0, [SP,#0x40+var_40]
  08034D0A  1823              MOVS    R3, #0x18
  08034D0C  2F22              MOVS    R2, #0x2F ; '/'
  08034D0E  4C21              MOVS    R1, #0x4C ; 'L'
  08034D10  9620              MOVS    R0, #0x96
  08034D12  07F0C2F9          BL      sub_803C09A  ; XREF OUT: 0x0803C09A:sub_803C09A
  08034D16  0520              MOVS    R0, #5
  08034D18  0290              STR     R0, [SP,#0x40+var_38]
  08034D1A  0E20              MOVS    R0, #0xE
  08034D1C  0190              STR     R0, [SP,#0x40+var_3C]
  08034D1E  DFF84406          LDR.W   R0, =unk_804BDCC  ; XREF OUT: 0x08035364:off_8035364, 0x0804BDCC:unk_804BDCC
  08034D22  0090              STR     R0, [SP,#0x40+var_40]
  08034D24  1823              MOVS    R3, #0x18
  08034D26  2F22              MOVS    R2, #0x2F ; '/'
  08034D28  6621              MOVS    R1, #0x66 ; 'f'
  08034D2A  9620              MOVS    R0, #0x96
  08034D2C  07F0D7F9          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  08034D30  E07A              LDRB    R0, [R4,#(byte_20001076 - 0x2000106B)]  ; XREF OUT: 0x20001076:byte_20001076
  08034D32  0128              CMP     R0, #1
  08034D34  06D1              BNE     loc_8034D44  ; XREF OUT: 0x08034D44:loc_8034D44
  08034D36  0090              STR     R0, [SP,#0x40+var_40]
  08034D38  1923              MOVS    R3, #0x19
  08034D3A  3022              MOVS    R2, #0x30 ; '0'
  08034D3C  1721              MOVS    R1, #0x17
  08034D3E  FAF753FF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08034D42  9EE0              B       loc_8034E82  ; XREF OUT: 0x08034E82:loc_8034E82
loc_8034D44:
  ; XREF IN: 0x08034D34(Code_Near_Jump)
  08034D44  0228              CMP     R0, #2
  08034D46  08D1              BNE     loc_8034D5A  ; XREF OUT: 0x08034D5A:loc_8034D5A
  08034D48  0120              MOVS    R0, #1
  08034D4A  0090              STR     R0, [SP,#0x40+var_40]
  08034D4C  1923              MOVS    R3, #0x19
  08034D4E  3022              MOVS    R2, #0x30 ; '0'
  08034D50  1721              MOVS    R1, #0x17
  08034D52  3220              MOVS    R0, #0x32 ; '2'
  08034D54  FAF748FF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08034D58  93E0              B       loc_8034E82  ; XREF OUT: 0x08034E82:loc_8034E82
loc_8034D5A:
  ; XREF IN: 0x08034D46(Code_Near_Jump)
  08034D5A  0328              CMP     R0, #3
  08034D5C  08D1              BNE     loc_8034D70  ; XREF OUT: 0x08034D70:loc_8034D70
  08034D5E  0120              MOVS    R0, #1
  08034D60  0090              STR     R0, [SP,#0x40+var_40]
  08034D62  1923              MOVS    R3, #0x19
  08034D64  3022              MOVS    R2, #0x30 ; '0'
  08034D66  1721              MOVS    R1, #0x17
  08034D68  6320              MOVS    R0, #0x63 ; 'c'
  08034D6A  FAF73DFF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08034D6E  88E0              B       loc_8034E82  ; XREF OUT: 0x08034E82:loc_8034E82
loc_8034D70:
  ; XREF IN: 0x08034D5C(Code_Near_Jump)
  08034D70  0428              CMP     R0, #4
  08034D72  07D1              BNE     loc_8034D84  ; XREF OUT: 0x08034D84:loc_8034D84
  08034D74  0120              MOVS    R0, #1
  08034D76  0090              STR     R0, [SP,#0x40+var_40]
  08034D78  1923              MOVS    R3, #0x19
  08034D7A  3022              MOVS    R2, #0x30 ; '0'
  08034D7C  3121              MOVS    R1, #0x31 ; '1'
  08034D7E  FAF733FF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08034D82  7EE0              B       loc_8034E82  ; XREF OUT: 0x08034E82:loc_8034E82
loc_8034D84:
  ; XREF IN: 0x08034D72(Code_Near_Jump)
  08034D84  0528              CMP     R0, #5
  08034D86  08D1              BNE     loc_8034D9A  ; XREF OUT: 0x08034D9A:loc_8034D9A
  08034D88  0120              MOVS    R0, #1
  08034D8A  0090              STR     R0, [SP,#0x40+var_40]
  08034D8C  1923              MOVS    R3, #0x19
  08034D8E  3022              MOVS    R2, #0x30 ; '0'
  08034D90  3121              MOVS    R1, #0x31 ; '1'
  08034D92  3220              MOVS    R0, #0x32 ; '2'
  08034D94  FAF728FF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08034D98  73E0              B       loc_8034E82  ; XREF OUT: 0x08034E82:loc_8034E82
loc_8034D9A:
  ; XREF IN: 0x08034D86(Code_Near_Jump)
  08034D9A  0628              CMP     R0, #6
  08034D9C  08D1              BNE     loc_8034DB0  ; XREF OUT: 0x08034DB0:loc_8034DB0
  08034D9E  0120              MOVS    R0, #1
  08034DA0  0090              STR     R0, [SP,#0x40+var_40]
  08034DA2  1923              MOVS    R3, #0x19
  08034DA4  3022              MOVS    R2, #0x30 ; '0'
  08034DA6  3121              MOVS    R1, #0x31 ; '1'
  08034DA8  6320              MOVS    R0, #0x63 ; 'c'
  08034DAA  FAF71DFF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08034DAE  68E0              B       loc_8034E82  ; XREF OUT: 0x08034E82:loc_8034E82
loc_8034DB0:
  ; XREF IN: 0x08034D9C(Code_Near_Jump)
  08034DB0  0728              CMP     R0, #7
  08034DB2  07D1              BNE     loc_8034DC4  ; XREF OUT: 0x08034DC4:loc_8034DC4
  08034DB4  0120              MOVS    R0, #1
  08034DB6  0090              STR     R0, [SP,#0x40+var_40]
  08034DB8  1923              MOVS    R3, #0x19
  08034DBA  3022              MOVS    R2, #0x30 ; '0'
  08034DBC  4B21              MOVS    R1, #0x4B ; 'K'
  08034DBE  FAF713FF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08034DC2  5EE0              B       loc_8034E82  ; XREF OUT: 0x08034E82:loc_8034E82
loc_8034DC4:
  ; XREF IN: 0x08034DB2(Code_Near_Jump)
  08034DC4  0828              CMP     R0, #8
  08034DC6  08D1              BNE     loc_8034DDA  ; XREF OUT: 0x08034DDA:loc_8034DDA
  08034DC8  0120              MOVS    R0, #1
  08034DCA  0090              STR     R0, [SP,#0x40+var_40]
  08034DCC  1923              MOVS    R3, #0x19
  08034DCE  3022              MOVS    R2, #0x30 ; '0'
  08034DD0  4B21              MOVS    R1, #0x4B ; 'K'
  08034DD2  3220              MOVS    R0, #0x32 ; '2'
  08034DD4  FAF708FF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08034DD8  53E0              B       loc_8034E82  ; XREF OUT: 0x08034E82:loc_8034E82
loc_8034DDA:
  ; XREF IN: 0x08034DC6(Code_Near_Jump)
  08034DDA  0928              CMP     R0, #9
  08034DDC  08D1              BNE     loc_8034DF0  ; XREF OUT: 0x08034DF0:loc_8034DF0
  08034DDE  0120              MOVS    R0, #1
  08034DE0  0090              STR     R0, [SP,#0x40+var_40]
  08034DE2  1923              MOVS    R3, #0x19
  08034DE4  3022              MOVS    R2, #0x30 ; '0'
  08034DE6  4B21              MOVS    R1, #0x4B ; 'K'
  08034DE8  6320              MOVS    R0, #0x63 ; 'c'
  08034DEA  FAF7FDFE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08034DEE  48E0              B       loc_8034E82  ; XREF OUT: 0x08034E82:loc_8034E82
loc_8034DF0:
  ; XREF IN: 0x08034DDC(Code_Near_Jump)
  08034DF0  0A28              CMP     R0, #0xA
  08034DF2  07D1              BNE     loc_8034E04  ; XREF OUT: 0x08034E04:loc_8034E04
  08034DF4  0120              MOVS    R0, #1
  08034DF6  0090              STR     R0, [SP,#0x40+var_40]
  08034DF8  1A23              MOVS    R3, #0x1A
  08034DFA  3022              MOVS    R2, #0x30 ; '0'
  08034DFC  6521              MOVS    R1, #0x65 ; 'e'
  08034DFE  FAF7F3FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08034E02  3EE0              B       loc_8034E82  ; XREF OUT: 0x08034E82:loc_8034E82
loc_8034E04:
  ; XREF IN: 0x08034DF2(Code_Near_Jump)
  08034E04  0B28              CMP     R0, #0xB
  08034E06  08D1              BNE     loc_8034E1A  ; XREF OUT: 0x08034E1A:loc_8034E1A
  08034E08  0120              MOVS    R0, #1
  08034E0A  0090              STR     R0, [SP,#0x40+var_40]
  08034E0C  1A23              MOVS    R3, #0x1A
  08034E0E  3022              MOVS    R2, #0x30 ; '0'
  08034E10  6521              MOVS    R1, #0x65 ; 'e'
  08034E12  3220              MOVS    R0, #0x32 ; '2'
  08034E14  FAF7E8FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08034E18  33E0              B       loc_8034E82  ; XREF OUT: 0x08034E82:loc_8034E82
loc_8034E1A:
  ; XREF IN: 0x08034E06(Code_Near_Jump)
  08034E1A  0C28              CMP     R0, #0xC
  08034E1C  08D1              BNE     loc_8034E30  ; XREF OUT: 0x08034E30:loc_8034E30
  08034E1E  0120              MOVS    R0, #1
  08034E20  0090              STR     R0, [SP,#0x40+var_40]
  08034E22  1A23              MOVS    R3, #0x1A
  08034E24  3022              MOVS    R2, #0x30 ; '0'
  08034E26  6521              MOVS    R1, #0x65 ; 'e'
  08034E28  6320              MOVS    R0, #0x63 ; 'c'
  08034E2A  FAF7DDFE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08034E2E  28E0              B       loc_8034E82  ; XREF OUT: 0x08034E82:loc_8034E82
loc_8034E30:
  ; XREF IN: 0x08034E1C(Code_Near_Jump)
  08034E30  0D28              CMP     R0, #0xD
  08034E32  08D1              BNE     loc_8034E46  ; XREF OUT: 0x08034E46:loc_8034E46
  08034E34  0120              MOVS    R0, #1
  08034E36  0090              STR     R0, [SP,#0x40+var_40]
  08034E38  1923              MOVS    R3, #0x19
  08034E3A  3322              MOVS    R2, #0x33 ; '3'
  08034E3C  1721              MOVS    R1, #0x17
  08034E3E  9420              MOVS    R0, #0x94
  08034E40  FAF7D2FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08034E44  1DE0              B       loc_8034E82  ; XREF OUT: 0x08034E82:loc_8034E82
loc_8034E46:
  ; XREF IN: 0x08034E32(Code_Near_Jump)
  08034E46  0E28              CMP     R0, #0xE
  08034E48  0BD1              BNE     loc_8034E62  ; XREF OUT: 0x08034E62:loc_8034E62
  08034E4A  0120              MOVS    R0, #1
  08034E4C  0090              STR     R0, [SP,#0x40+var_40]
  08034E4E  1423              MOVS    R3, #0x14
  08034E50  2B22              MOVS    R2, #0x2B ; '+'
  08034E52  4E21              MOVS    R1, #0x4E ; 'N'
  08034E54  9820              MOVS    R0, #0x98
  08034E56  FAF7C7FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08034E5A  1823              MOVS    R3, #0x18
  08034E5C  2F22              MOVS    R2, #0x2F ; '/'
  08034E5E  4C21              MOVS    R1, #0x4C ; 'L'
  08034E60  0CE0              B       loc_8034E7C  ; XREF OUT: 0x08034E7C:loc_8034E7C
loc_8034E62:
  ; XREF IN: 0x08034E48(Code_Near_Jump)
  08034E62  0F28              CMP     R0, #0xF
  08034E64  0DD1              BNE     loc_8034E82  ; XREF OUT: 0x08034E82:loc_8034E82
  08034E66  0120              MOVS    R0, #1
  08034E68  0090              STR     R0, [SP,#0x40+var_40]
  08034E6A  1423              MOVS    R3, #0x14
  08034E6C  2B22              MOVS    R2, #0x2B ; '+'
  08034E6E  6821              MOVS    R1, #0x68 ; 'h'
  08034E70  9820              MOVS    R0, #0x98
  08034E72  FAF7B9FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08034E76  1823              MOVS    R3, #0x18
  08034E78  2F22              MOVS    R2, #0x2F ; '/'
  08034E7A  6621              MOVS    R1, #0x66 ; 'f'
loc_8034E7C:
  ; XREF IN: 0x08034E60(Code_Near_Jump)
  08034E7C  9620              MOVS    R0, #0x96
  08034E7E  FAF7C0F8          BL      sub_802F002  ; XREF OUT: 0x0802F002:sub_802F002
loc_8034E82:
  ; XREF IN: 0x08034D42(Code_Near_Jump), 0x08034D58(Code_Near_Jump), 0x08034D6E(Code_Near_Jump), 0x08034D82(Code_Near_Jump), 0x08034D98(Code_Near_Jump), 0x08034DAE(Code_Near_Jump), 0x08034DC2(Code_Near_Jump), 0x08034DD8(Code_Near_Jump), ... (+6)
  08034E82  0CB0              ADD     SP, SP, #0x30 ; '0'
  08034E84  70BD              POP     {R4-R6,PC}
