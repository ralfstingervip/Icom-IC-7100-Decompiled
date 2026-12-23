; ============================================================================
; Function: sub_802EC0C
; Address:  0x0802EC0C - 0x0802ECCE (size=194 bytes, chunks=1)
; Callers (1):
;   <- 0x080339EA (sub_8033990) [Code_Near_Call]
; Callees (2):
;   -> 0x08004596 (sub_8004596) [Code_Near_Call]
;   -> 0x0802F002 (sub_802F002) [Code_Near_Jump]
; ============================================================================

sub_802EC0C:
  ; XREF IN: 0x080339EA(Code_Near_Call)
  0802EC0C  70B5              PUSH    {R4-R6,LR}
  0802EC0E  0446              MOV     R4, R0
  0802EC10  0D46              MOV     R5, R1
  0802EC12  1220              MOVS    R0, #0x12
  0802EC14  DFF83C17          LDR.W   R1, =unk_20001044  ; XREF OUT: 0x0802F354:off_802F354, 0x20001044:unk_20001044
  0802EC18  91F85420          LDRB.W  R2, [R1,#(byte_20001098 - 0x20001044)]  ; XREF OUT: 0x20001098:byte_20001098
  0802EC1C  1306              LSLS    R3, R2, #0x18
  0802EC1E  33D5              BPL     locret_802EC88  ; XREF OUT: 0x0802EC88:locret_802EC88
  0802EC20  9308              LSRS    R3, R2, #2
  0802EC22  03F01F03          AND.W   R3, R3, #0x1F
  0802EC26  0A2B              CMP     R3, #0xA; switch 11 cases
  0802EC28  1CD8              BHI     def_802EC2A; jumptable 0802EC2A default case  ; XREF OUT: 0x0802EC64:def_802EC2A
  0802EC2A  DFE803F0          TBB.W   [PC,R3]; switch jump  ; XREF OUT: 0x0802EC3A:loc_802EC3A, 0x0802EC4A:loc_802EC4A, 0x0802EC5C:loc_802EC5C, 0x0802EC8A:loc_802EC8A
jpt_802EC2A:
  0802EC2E  06                DCB 6; jump table for switch statement
  0802EC2F  17                DCB 0x17
  0802EC30  2E                DCB 0x2E
  0802EC31  46                DCB 0x46
  0802EC32  48                DCB 0x48
  0802EC33  4A                DCB 0x4A
  0802EC34  4C                DCB 0x4C
  0802EC35  36                DCB 0x36
  0802EC36  3E                DCB 0x3E
  0802EC37  4E                DCB 0x4E
  0802EC38  0E                DCB 0xE
  0802EC39  00                ALIGN 2
loc_802EC3A:
  ; XREF IN: 0x0802EC2A(Code_Near_Jump)
  0802EC3A  D007              LSLS    R0, R2, #0x1F; jumptable 0802EC2A case 0
  0802EC3C  48BF              IT MI
  0802EC3E  1020              MOVMI   R0, #0x10
  0802EC40  12D4              BMI     loc_802EC68  ; XREF OUT: 0x0802EC68:loc_802EC68
  0802EC42  9007              LSLS    R0, R2, #0x1E
  0802EC44  19D5              BPL     loc_802EC7A  ; XREF OUT: 0x0802EC7A:loc_802EC7A
  0802EC46  1120              MOVS    R0, #0x11
  0802EC48  0EE0              B       loc_802EC68  ; XREF OUT: 0x0802EC68:loc_802EC68
loc_802EC4A:
  ; XREF IN: 0x0802EC2A(Code_Near_Jump)
  0802EC4A  D007              LSLS    R0, R2, #0x1F; jumptable 0802EC2A case 10
  0802EC4C  48BF              IT MI
  0802EC4E  0F20              MOVMI   R0, #0xF
  0802EC50  0AD4              BMI     loc_802EC68  ; XREF OUT: 0x0802EC68:loc_802EC68
  0802EC52  9007              LSLS    R0, R2, #0x1E
  0802EC54  54BF              ITE PL
  0802EC56  0D20              MOVPL   R0, #0xD
  0802EC58  0E20              MOVMI   R0, #0xE
  0802EC5A  05E0              B       loc_802EC68  ; XREF OUT: 0x0802EC68:loc_802EC68
loc_802EC5C:
  ; XREF IN: 0x0802EC2A(Code_Near_Jump)
  0802EC5C  01F15400          ADD.W   R0, R1, #0x54 ; 'T'; jumptable 0802EC2A case 1
  0802EC60  4078              LDRB    R0, [R0,#(byte_20001099 - 0x20001098)]  ; XREF OUT: 0x20001099:byte_20001099
  0802EC62  C009              LSRS    R0, R0, #7
def_802EC2A:
  ; XREF IN: 0x0802EC28(Code_Near_Jump)
  0802EC64  1228              CMP     R0, #0x12; jumptable 0802EC2A default case
  0802EC66  0FD0              BEQ     locret_802EC88  ; XREF OUT: 0x0802EC88:locret_802EC88
loc_802EC68:
  ; XREF IN: 0x0802EC40(Code_Near_Jump), 0x0802EC48(Code_Near_Jump), 0x0802EC50(Code_Near_Jump), 0x0802EC5A(Code_Near_Jump), 0x0802EC98(Code_Near_Jump), 0x0802ECA8(Code_Near_Jump), 0x0802ECB8(Code_Near_Jump), 0x0802ECBC(Code_Near_Jump), ... (+4)
  0802EC68  0023              MOVS    R3, #0
  0802EC6A  2A46              MOV     R2, R5
  0802EC6C  2146              MOV     R1, R4
  0802EC6E  0FF26006          ADR.W   R6, unk_802ECD0  ; XREF OUT: 0x0802ECD0:unk_802ECD0
  0802EC72  06EBC000          ADD.W   R0, R6, R0,LSL#3
  0802EC76  D5F78EFC          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
loc_802EC7A:
  ; XREF IN: 0x0802EC44(Code_Near_Jump)
  0802EC7A  0F23              MOVS    R3, #0xF
  0802EC7C  2A22              MOVS    R2, #0x2A ; '*'
  0802EC7E  2946              MOV     R1, R5
  0802EC80  2046              MOV     R0, R4
  0802EC82  BDE87040          POP.W   {R4-R6,LR}
  0802EC86  BCE1              B       sub_802F002  ; XREF OUT: 0x0802F002:sub_802F002
locret_802EC88:
  ; XREF IN: 0x0802EC1E(Code_Near_Jump), 0x0802EC66(Code_Near_Jump)
  0802EC88  70BD              POP     {R4-R6,PC}
loc_802EC8A:
  ; XREF IN: 0x0802EC2A(Code_Near_Jump)
  0802EC8A  01F15400          ADD.W   R0, R1, #0x54 ; 'T'; jumptable 0802EC2A case 2
  0802EC8E  4078              LDRB    R0, [R0,#(byte_20001099 - 0x20001098)]  ; XREF OUT: 0x20001099:byte_20001099
  0802EC90  0006              LSLS    R0, R0, #0x18
  0802EC92  54BF              ITE PL
  0802EC94  0220              MOVPL   R0, #2
  0802EC96  0320              MOVMI   R0, #3
  0802EC98  E6E7              B       loc_802EC68  ; XREF OUT: 0x0802EC68:loc_802EC68
loc_802EC9A:
  ; XREF IN: 0x0802EC2A(Code_Near_Jump)
  0802EC9A  01F15400          ADD.W   R0, R1, #0x54 ; 'T'; jumptable 0802EC2A case 7
  0802EC9E  4078              LDRB    R0, [R0,#(byte_20001099 - 0x20001098)]  ; XREF OUT: 0x20001099:byte_20001099
  0802ECA0  0006              LSLS    R0, R0, #0x18
  0802ECA2  54BF              ITE PL
  0802ECA4  0820              MOVPL   R0, #8
  0802ECA6  0920              MOVMI   R0, #9
  0802ECA8  DEE7              B       loc_802EC68  ; XREF OUT: 0x0802EC68:loc_802EC68
loc_802ECAA:
  ; XREF IN: 0x0802EC2A(Code_Near_Jump)
  0802ECAA  01F15400          ADD.W   R0, R1, #0x54 ; 'T'; jumptable 0802EC2A case 8
  0802ECAE  4078              LDRB    R0, [R0,#(byte_20001099 - 0x20001098)]  ; XREF OUT: 0x20001099:byte_20001099
  0802ECB0  0006              LSLS    R0, R0, #0x18
  0802ECB2  54BF              ITE PL
  0802ECB4  0A20              MOVPL   R0, #0xA
  0802ECB6  0B20              MOVMI   R0, #0xB
  0802ECB8  D6E7              B       loc_802EC68  ; XREF OUT: 0x0802EC68:loc_802EC68
loc_802ECBA:
  ; XREF IN: 0x0802EC2A(Code_Near_Jump)
  0802ECBA  0420              MOVS    R0, #4; jumptable 0802EC2A case 3
  0802ECBC  D4E7              B       loc_802EC68  ; XREF OUT: 0x0802EC68:loc_802EC68
loc_802ECBE:
  ; XREF IN: 0x0802EC2A(Code_Near_Jump)
  0802ECBE  0520              MOVS    R0, #5; jumptable 0802EC2A case 4
  0802ECC0  D2E7              B       loc_802EC68  ; XREF OUT: 0x0802EC68:loc_802EC68
loc_802ECC2:
  ; XREF IN: 0x0802EC2A(Code_Near_Jump)
  0802ECC2  0620              MOVS    R0, #6; jumptable 0802EC2A case 5
  0802ECC4  D0E7              B       loc_802EC68  ; XREF OUT: 0x0802EC68:loc_802EC68
loc_802ECC6:
  ; XREF IN: 0x0802EC2A(Code_Near_Jump)
  0802ECC6  0720              MOVS    R0, #7; jumptable 0802EC2A case 6
  0802ECC8  CEE7              B       loc_802EC68  ; XREF OUT: 0x0802EC68:loc_802EC68
loc_802ECCA:
  ; XREF IN: 0x0802EC2A(Code_Near_Jump)
  0802ECCA  0C20              MOVS    R0, #0xC; jumptable 0802EC2A case 9
  0802ECCC  CCE7              B       loc_802EC68  ; XREF OUT: 0x0802EC68:loc_802EC68
