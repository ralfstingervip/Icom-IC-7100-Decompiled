; ============================================================================
; Function: sub_8031CEE
; Address:  0x08031CEE - 0x08031DD8 (size=234 bytes, chunks=1)
; Callers (1):
;   <- 0x08031C3A (sub_8031BA6) [Code_Near_Call]
; Callees (8):
;   -> 0x0802F0FA (sub_802F0FA) [Code_Near_Call]
;   -> 0x0802EEAC (sub_802EEAC) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
;   -> 0x08004596 (sub_8004596) [Code_Near_Call]
;   -> 0x0803005E (sub_803005E) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x08004BA0 (sub_8004BA0) [Code_Near_Call]
;   -> 0x0802FCD8 (sub_802FCD8) [Code_Near_Call]
; ============================================================================

sub_8031CEE:
  ; XREF IN: 0x08031C3A(Code_Near_Call)
  08031CEE  70B5              PUSH    {R4-R6,LR}
  08031CF0  84B0              SUB     SP, SP, #0x10
  08031CF2  0446              MOV     R4, R0
  08031CF4  A4F12100          SUB.W   R0, R4, #0x21 ; '!'
  08031CF8  0928              CMP     R0, #9
  08031CFA  39D2              BCS     loc_8031D70  ; XREF OUT: 0x08031D70:loc_8031D70
  08031CFC  A4F12000          SUB.W   R0, R4, #0x20 ; ' '
  08031D00  0128              CMP     R0, #1
  08031D02  04D0              BEQ     loc_8031D0E  ; XREF OUT: 0x08031D0E:loc_8031D0E
  08031D04  28D3              BCC     loc_8031D58  ; XREF OUT: 0x08031D58:loc_8031D58
  08031D06  0328              CMP     R0, #3
  08031D08  1ED0              BEQ     loc_8031D48  ; XREF OUT: 0x08031D48:loc_8031D48
  08031D0A  13D3              BCC     loc_8031D34  ; XREF OUT: 0x08031D34:loc_8031D34
  08031D0C  24E0              B       loc_8031D58  ; XREF OUT: 0x08031D58:loc_8031D58
loc_8031D0E:
  ; XREF IN: 0x08031D02(Code_Near_Jump)
  08031D0E  0020              MOVS    R0, #0
  08031D10  8DF80800          STRB.W  R0, [SP,#0x20+var_18]
loc_8031D14:
  ; XREF IN: 0x08031D30(Code_Near_Jump)
  08031D14  8022              MOVS    R2, #0x80
  08031D16  0021              MOVS    R1, #0
  08031D18  9DF80800          LDRB.W  R0, [SP,#0x20+var_18]
  08031D1C  FDF7EDF9          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08031D20  9DF80800          LDRB.W  R0, [SP,#0x20+var_18]
  08031D24  801C              ADDS    R0, R0, #2
  08031D26  8DF80800          STRB.W  R0, [SP,#0x20+var_18]
  08031D2A  9DF80800          LDRB.W  R0, [SP,#0x20+var_18]
  08031D2E  C828              CMP     R0, #0xC8
  08031D30  F0D3              BCC     loc_8031D14  ; XREF OUT: 0x08031D14:loc_8031D14
  08031D32  1DE0              B       loc_8031D70  ; XREF OUT: 0x08031D70:loc_8031D70
loc_8031D34:
  ; XREF IN: 0x08031D0A(Code_Near_Jump)
  08031D34  0025              MOVS    R5, #0
loc_8031D36:
  ; XREF IN: 0x08031D44(Code_Near_Jump)
  08031D36  C822              MOVS    R2, #0xC8
  08031D38  2946              MOV     R1, R5
  08031D3A  0020              MOVS    R0, #0
  08031D3C  FDF7B6F8          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08031D40  AD1C              ADDS    R5, R5, #2
  08031D42  802D              CMP     R5, #0x80
  08031D44  F7D3              BCC     loc_8031D36  ; XREF OUT: 0x08031D36:loc_8031D36
  08031D46  13E0              B       loc_8031D70  ; XREF OUT: 0x08031D70:loc_8031D70
loc_8031D48:
  ; XREF IN: 0x08031D08(Code_Near_Jump)
  08031D48  0020              MOVS    R0, #0
  08031D4A  0090              STR     R0, [SP,#0x20+var_20]
  08031D4C  8023              MOVS    R3, #0x80
  08031D4E  C822              MOVS    R2, #0xC8
  08031D50  0021              MOVS    R1, #0
  08031D52  FDF749FF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08031D56  0BE0              B       loc_8031D70  ; XREF OUT: 0x08031D70:loc_8031D70
loc_8031D58:
  ; XREF IN: 0x08031D04(Code_Near_Jump), 0x08031D0C(Code_Near_Jump)
  08031D58  0023              MOVS    R3, #0
  08031D5A  0022              MOVS    R2, #0
  08031D5C  1146              MOV     R1, R2
  08031D5E  4E48              LDR     R0, =unk_8051E34  ; XREF OUT: 0x08031E98:off_8031E98, 0x08051E34:unk_8051E34
  08031D60  D2F719FC          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  08031D64  0C23              MOVS    R3, #0xC
  08031D66  8222              MOVS    R2, #0x82
  08031D68  5A21              MOVS    R1, #0x5A ; 'Z'
  08031D6A  2320              MOVS    R0, #0x23 ; '#'
  08031D6C  FEF777F9          BL      sub_803005E  ; XREF OUT: 0x0803005E:sub_803005E
loc_8031D70:
  ; XREF IN: 0x08031CFA(Code_Near_Jump), 0x08031D32(Code_Near_Jump), 0x08031D46(Code_Near_Jump), 0x08031D56(Code_Near_Jump)
  08031D70  1420              MOVS    R0, #0x14
  08031D72  8DF80800          STRB.W  R0, [SP,#0x20+var_18]
  08031D76  04EB4400          ADD.W   R0, R4, R4,LSL#1
  08031D7A  8400              LSLS    R4, R0, #2
  08031D7C  0FF25015          ADR.W   R5, unk_8031ED0  ; XREF OUT: 0x08031ED0:unk_8031ED0
  08031D80  6659              LDR     R6, [R4,R5]
  08031D82  3046              MOV     R0, R6
  08031D84  FEF7CAFC          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08031D88  0021              MOVS    R1, #0
  08031D8A  0191              STR     R1, [SP,#0x20+var_1C]
  08031D8C  1E21              MOVS    R1, #0x1E
  08031D8E  0091              STR     R1, [SP,#0x20+var_20]
  08031D90  02AB              ADD     R3, SP, #0x20+var_18
  08031D92  C2B2              UXTB    R2, R0
  08031D94  3146              MOV     R1, R6
  08031D96  0320              MOVS    R0, #3
  08031D98  D2F702FF          BL      sub_8004BA0  ; XREF OUT: 0x08004BA0:sub_8004BA0
  08031D9C  6419              ADDS    R4, R4, R5
  08031D9E  6568              LDR     R5, [R4,#4]
  08031DA0  2846              MOV     R0, R5
  08031DA2  FEF7BBFC          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08031DA6  0246              MOV     R2, R0
  08031DA8  0020              MOVS    R0, #0
  08031DAA  0190              STR     R0, [SP,#0x20+var_1C]
  08031DAC  0090              STR     R0, [SP,#0x20+var_20]
  08031DAE  3C23              MOVS    R3, #0x3C ; '<'
  08031DB0  D2B2              UXTB    R2, R2
  08031DB2  2946              MOV     R1, R5
  08031DB4  0320              MOVS    R0, #3
  08031DB6  FDF78FFF          BL      sub_802FCD8  ; XREF OUT: 0x0802FCD8:sub_802FCD8
  08031DBA  A468              LDR     R4, [R4,#8]
  08031DBC  2046              MOV     R0, R4
  08031DBE  FEF7ADFC          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08031DC2  0021              MOVS    R1, #0
  08031DC4  0191              STR     R1, [SP,#0x20+var_1C]
  08031DC6  0091              STR     R1, [SP,#0x20+var_20]
  08031DC8  5A23              MOVS    R3, #0x5A ; 'Z'
  08031DCA  C2B2              UXTB    R2, R0
  08031DCC  2146              MOV     R1, R4
  08031DCE  0320              MOVS    R0, #3
  08031DD0  FDF782FF          BL      sub_802FCD8  ; XREF OUT: 0x0802FCD8:sub_802FCD8
  08031DD4  04B0              ADD     SP, SP, #0x10
  08031DD6  70BD              POP     {R4-R6,PC}
