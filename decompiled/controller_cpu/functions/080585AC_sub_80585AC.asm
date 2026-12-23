; ============================================================================
; Function: sub_80585AC
; Address:  0x080585AC - 0x08058786 (size=474 bytes, chunks=1)
; Callees (5):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A8E2 (sub_803A8E2) [Code_Near_Call]
;   -> 0x0803C078 (sub_803C078) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803A7F6 (sub_803A7F6) [Code_Near_Call]
; ============================================================================

sub_80585AC:
  ; XREF IN: 0x0804087C(Data_Offset)
  080585AC  30B5              PUSH    {R4,R5,LR}
  080585AE  85B0              SUB     SP, SP, #0x14
  080585B0  0020              MOVS    R0, #0
  080585B2  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  080585B6  5820              MOVS    R0, #0x58 ; 'X'
  080585B8  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  080585BC  C820              MOVS    R0, #0xC8
  080585BE  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  080585C2  0820              MOVS    R0, #8
  080585C4  8DF80300          STRB.W  R0, [SP,#0x20+var_1D]
  080585C8  0220              MOVS    R0, #2
  080585CA  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  080585CE  754C              LDR     R4, =unk_20001044  ; XREF OUT: 0x080587A4:off_80587A4, 0x20001044:unk_20001044
  080585D0  04F29E05          ADDW    R5, R4, #0x9E
  080585D4  1421              MOVS    R1, #0x14
  080585D6  2846              MOV     R0, R5
  080585D8  D7F7A6FB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080585DC  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  080585E0  0295              STR     R5, [SP,#0x20+var_18]
  080585E2  0020              MOVS    R0, #0
  080585E4  8DF80D00          STRB.W  R0, [SP,#0x20+var_13]
  080585E8  8DF80E00          STRB.W  R0, [SP,#0x20+var_12]
  080585EC  0298              LDR     R0, [SP,#0x20+var_18]
  080585EE  28B1              CBZ     R0, loc_80585FC  ; XREF OUT: 0x080585FC:loc_80585FC
  080585F0  0023              MOVS    R3, #0
  080585F2  0122              MOVS    R2, #1
  080585F4  01A9              ADD     R1, SP, #0x20+var_1C
  080585F6  00A8              ADD     R0, SP, #0x20+var_20
  080585F8  E2F773F9          BL      sub_803A8E2  ; XREF OUT: 0x0803A8E2:sub_803A8E2
loc_80585FC:
  ; XREF IN: 0x080585EE(Code_Near_Jump)
  080585FC  0023              MOVS    R3, #0
  080585FE  DFF8C42C          LDR.W   R2, =unk_804BFF4  ; XREF OUT: 0x0804BFF4:unk_804BFF4, 0x080592C4:off_80592C4
  08058602  6621              MOVS    R1, #0x66 ; 'f'
  08058604  0120              MOVS    R0, #1
  08058606  E3F737FD          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
  0805860A  2220              MOVS    R0, #0x22 ; '"'
  0805860C  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  08058610  6520              MOVS    R0, #0x65 ; 'e'
  08058612  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  08058616  0220              MOVS    R0, #2
  08058618  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  0805861C  04F2B205          ADDW    R5, R4, #0xB2
  08058620  0A21              MOVS    R1, #0xA
  08058622  2846              MOV     R0, R5
  08058624  D7F780FB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08058628  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  0805862C  0295              STR     R5, [SP,#0x20+var_18]
  0805862E  0020              MOVS    R0, #0
  08058630  8DF80D00          STRB.W  R0, [SP,#0x20+var_13]
  08058634  0022              MOVS    R2, #0
  08058636  01A9              ADD     R1, SP, #0x20+var_1C
  08058638  00A8              ADD     R0, SP, #0x20+var_20
  0805863A  E1F7CBFF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805863E  9920              MOVS    R0, #0x99
  08058640  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  08058644  6520              MOVS    R0, #0x65 ; 'e'
  08058646  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  0805864A  1220              MOVS    R0, #0x12
  0805864C  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  08058650  04F2BD05          ADDW    R5, R4, #0xBD
  08058654  0321              MOVS    R1, #3
  08058656  2846              MOV     R0, R5
  08058658  D7F766FB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805865C  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  08058660  0295              STR     R5, [SP,#0x20+var_18]
  08058662  0220              MOVS    R0, #2
  08058664  8DF80D00          STRB.W  R0, [SP,#0x20+var_13]
  08058668  0022              MOVS    R2, #0
  0805866A  01A9              ADD     R1, SP, #0x20+var_1C
  0805866C  00A8              ADD     R0, SP, #0x20+var_20
  0805866E  E1F7B1FF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08058672  AE20              MOVS    R0, #0xAE
  08058674  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  08058678  6520              MOVS    R0, #0x65 ; 'e'
  0805867A  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  0805867E  04F2C005          ADDW    R5, R4, #0xC0
  08058682  0321              MOVS    R1, #3
  08058684  2846              MOV     R0, R5
  08058686  D7F74FFB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805868A  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  0805868E  0295              STR     R5, [SP,#0x20+var_18]
  08058690  0020              MOVS    R0, #0
  08058692  8DF80D00          STRB.W  R0, [SP,#0x20+var_13]
  08058696  0246              MOV     R2, R0
  08058698  01A9              ADD     R1, SP, #0x20+var_1C
  0805869A  00A8              ADD     R0, SP, #0x20+var_20
  0805869C  E1F79AFF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080586A0  2220              MOVS    R0, #0x22 ; '"'
  080586A2  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  080586A6  7320              MOVS    R0, #0x73 ; 's'
  080586A8  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  080586AC  0220              MOVS    R0, #2
  080586AE  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  080586B2  04F2C305          ADDW    R5, R4, #0xC3
  080586B6  0A21              MOVS    R1, #0xA
  080586B8  2846              MOV     R0, R5
  080586BA  D7F735FB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080586BE  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  080586C2  0295              STR     R5, [SP,#0x20+var_18]
  080586C4  0020              MOVS    R0, #0
  080586C6  8DF80D00          STRB.W  R0, [SP,#0x20+var_13]
  080586CA  0246              MOV     R2, R0
  080586CC  01A9              ADD     R1, SP, #0x20+var_1C
  080586CE  00A8              ADD     R0, SP, #0x20+var_20
  080586D0  E1F780FF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080586D4  9920              MOVS    R0, #0x99
  080586D6  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  080586DA  7320              MOVS    R0, #0x73 ; 's'
  080586DC  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  080586E0  1220              MOVS    R0, #0x12
  080586E2  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  080586E6  04F2CE05          ADDW    R5, R4, #0xCE
  080586EA  0321              MOVS    R1, #3
  080586EC  2846              MOV     R0, R5
  080586EE  D7F71BFB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080586F2  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  080586F6  0295              STR     R5, [SP,#0x20+var_18]
  080586F8  0220              MOVS    R0, #2
  080586FA  8DF80D00          STRB.W  R0, [SP,#0x20+var_13]
  080586FE  0022              MOVS    R2, #0
  08058700  01A9              ADD     R1, SP, #0x20+var_1C
  08058702  00A8              ADD     R0, SP, #0x20+var_20
  08058704  E1F766FF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08058708  AE20              MOVS    R0, #0xAE
  0805870A  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  0805870E  7320              MOVS    R0, #0x73 ; 's'
  08058710  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  08058714  04F2D105          ADDW    R5, R4, #0xD1
  08058718  0321              MOVS    R1, #3
  0805871A  2846              MOV     R0, R5
  0805871C  D7F704FB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08058720  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  08058724  0295              STR     R5, [SP,#0x20+var_18]
  08058726  0020              MOVS    R0, #0
  08058728  8DF80D00          STRB.W  R0, [SP,#0x20+var_13]
  0805872C  0246              MOV     R2, R0
  0805872E  01A9              ADD     R1, SP, #0x20+var_1C
  08058730  00A8              ADD     R0, SP, #0x20+var_20
  08058732  E1F74FFF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08058736  5820              MOVS    R0, #0x58 ; 'X'
  08058738  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  0805873C  6620              MOVS    R0, #0x66 ; 'f'
  0805873E  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  08058742  3E20              MOVS    R0, #0x3E ; '>'
  08058744  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  08058748  0720              MOVS    R0, #7
  0805874A  8DF80300          STRB.W  R0, [SP,#0x20+var_1D]
  0805874E  0023              MOVS    R3, #0
  08058750  94F8BC20          LDRB.W  R2, [R4,#(byte_20001100 - 0x20001044)]  ; XREF OUT: 0x20001100:byte_20001100
  08058754  1946              MOV     R1, R3
  08058756  00A8              ADD     R0, SP, #0x20+var_20
  08058758  E2F74DF8          BL      sub_803A7F6  ; XREF OUT: 0x0803A7F6:sub_803A7F6
  0805875C  5820              MOVS    R0, #0x58 ; 'X'
  0805875E  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  08058762  7420              MOVS    R0, #0x74 ; 't'
  08058764  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  08058768  3E20              MOVS    R0, #0x3E ; '>'
  0805876A  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  0805876E  0720              MOVS    R0, #7
  08058770  8DF80300          STRB.W  R0, [SP,#0x20+var_1D]
  08058774  0023              MOVS    R3, #0
  08058776  94F8CD20          LDRB.W  R2, [R4,#(byte_20001111 - 0x20001044)]  ; XREF OUT: 0x20001111:byte_20001111
  0805877A  1946              MOV     R1, R3
  0805877C  00A8              ADD     R0, SP, #0x20+var_20
  0805877E  E2F73AF8          BL      sub_803A7F6  ; XREF OUT: 0x0803A7F6:sub_803A7F6
  08058782  05B0              ADD     SP, SP, #0x14
  08058784  30BD              POP     {R4,R5,PC}
