; ============================================================================
; Function: sub_803B494
; Address:  0x0803B494 - 0x0803B9AA (size=1302 bytes, chunks=1)
; Callers (7):
;   <- 0x080591C4 (sub_8059194) [Code_Near_Call]
;   <- 0x080591EC (sub_8059194) [Code_Near_Call]
;   <- 0x08059214 (sub_8059194) [Code_Near_Call]
;   <- 0x0805923C (sub_8059194) [Code_Near_Call]
;   <- 0x08059264 (sub_8059194) [Code_Near_Call]
;   <- 0x0805928A (sub_8059194) [Code_Near_Call]
;   <- 0x080592B0 (sub_8059194) [Code_Near_Call]
; Callees (3):
;   -> 0x0803A74A (sub_803A74A) [Code_Near_Call]
;   -> 0x0803005E (sub_803005E) [Code_Near_Call]
;   -> 0x0803E2B8 (sub_803E128) [Code_Near_Jump]
; ============================================================================

sub_803B494:
  ; XREF IN: 0x080591C4(Code_Near_Call), 0x080591EC(Code_Near_Call), 0x08059214(Code_Near_Call), 0x0805923C(Code_Near_Call), 0x08059264(Code_Near_Call), 0x0805928A(Code_Near_Call), 0x080592B0(Code_Near_Call)
  0803B494  2DE9F043          PUSH.W  {R4-R9,LR}
  0803B498  83B0              SUB     SP, SP, #0xC
  0803B49A  0546              MOV     R5, R0
  0803B49C  0C46              MOV     R4, R1
  0803B49E  002D              CMP     R5, #0
  0803B4A0  18BF              IT NE
  0803B4A2  002C              CMPNE   R4, #0
  0803B4A4  00F07F82          BEQ.W   def_803B4AE; jumptable 0803B4AE default case  ; XREF OUT: 0x0803B9A6:def_803B4AE
  0803B4A8  062A              CMP     R2, #6; switch 7 cases
  0803B4AA  00F27C82          BHI.W   def_803B4AE; jumptable 0803B4AE default case  ; XREF OUT: 0x0803B9A6:def_803B4AE
  0803B4AE  DFE812F0          TBH.W   [PC,R2,LSL#1]; switch jump  ; XREF OUT: 0x0803B4C0:loc_803B4C0, 0x0803B5B0:loc_803B5B0, 0x0803B65A:loc_803B65A, 0x0803B704:loc_803B704
jpt_803B4AE:
  0803B4B2  0700              DCW 7; jump table for switch statement
  0803B4B4  7F00              DCW 0x7F
  0803B4B6  D400              DCW 0xD4
  0803B4B8  2901              DCW 0x129
  0803B4BA  9301              DCW 0x193
  0803B4BC  F601              DCW 0x1F6
  0803B4BE  3902              DCW 0x239
loc_803B4C0:
  ; XREF IN: 0x0803B4AE(Code_Near_Jump)
  0803B4C0  DFF8F80C          LDR.W   R0, =unk_804C474; jumptable 0803B4AE case 0  ; XREF OUT: 0x0803C1BC:off_803C1BC, 0x0804C474:unk_804C474
  0803B4C4  0190              STR     R0, [SP,#0x28+var_24]
  0803B4C6  0022              MOVS    R2, #0
  0803B4C8  01A9              ADD     R1, SP, #0x28+var_24
  0803B4CA  2846              MOV     R0, R5
  0803B4CC  FFF73DF9          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  0803B4D0  2878              LDRB    R0, [R5]
  0803B4D2  8DF80000          STRB.W  R0, [SP,#0x28+var_28]
  0803B4D6  6878              LDRB    R0, [R5,#1]
  0803B4D8  0D30              ADDS    R0, #0xD
  0803B4DA  8DF80100          STRB.W  R0, [SP,#0x28+var_27]
  0803B4DE  A878              LDRB    R0, [R5,#2]
  0803B4E0  8DF80200          STRB.W  R0, [SP,#0x28+var_26]
  0803B4E4  E878              LDRB    R0, [R5,#3]
  0803B4E6  8DF80300          STRB.W  R0, [SP,#0x28+var_25]
  0803B4EA  DFF8D80C          LDR.W   R0, =unk_804C6E0  ; XREF OUT: 0x0803C1C4:off_803C1C4, 0x0804C6E0:unk_804C6E0
  0803B4EE  0190              STR     R0, [SP,#0x28+var_24]
  0803B4F0  0022              MOVS    R2, #0
  0803B4F2  01A9              ADD     R1, SP, #0x28+var_24
  0803B4F4  00A8              ADD     R0, SP, #0x28+var_28
  0803B4F6  FFF728F9          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  0803B4FA  2878              LDRB    R0, [R5]
  0803B4FC  0A30              ADDS    R0, #0xA
  0803B4FE  8DF80000          STRB.W  R0, [SP,#0x28+var_28]
  0803B502  6878              LDRB    R0, [R5,#1]
  0803B504  801D              ADDS    R0, R0, #6
  0803B506  8DF80100          STRB.W  R0, [SP,#0x28+var_27]
  0803B50A  9DF80000          LDRB.W  R0, [SP,#0x28+var_28]
  0803B50E  00F10A05          ADD.W   R5, R0, #0xA
  0803B512  EDB2              UXTB    R5, R5
  0803B514  2078              LDRB    R0, [R4]
  0803B516  D8B1              CBZ     R0, loc_803B550  ; XREF OUT: 0x0803B550:loc_803B550
  0803B518  0026              MOVS    R6, #0
  0803B51A  DFF8AC7C          LDR.W   R7, =unk_804C498  ; XREF OUT: 0x0803C1C8:off_803C1C8, 0x0804C498:unk_804C498
  0803B51E  0FF2F049          ADR.W   R9, unk_803BA10  ; XREF OUT: 0x0803BA10:unk_803BA10
  0803B522  0128              CMP     R0, #1
  0803B524  14DB              BLT     loc_803B550  ; XREF OUT: 0x0803B550:loc_803B550
loc_803B526:
  ; XREF IN: 0x0803B54E(Code_Near_Jump)
  0803B526  19F81600          LDRB.W  R0, [R9,R6,LSL#1]
  0803B52A  09EB4601          ADD.W   R1, R9, R6,LSL#1
  0803B52E  4978              LDRB    R1, [R1,#1]
  0803B530  4919              ADDS    R1, R1, R5
  0803B532  8DF80010          STRB.W  R1, [SP,#0x28+var_28]
  0803B536  07EBC000          ADD.W   R0, R7, R0,LSL#3
  0803B53A  0190              STR     R0, [SP,#0x28+var_24]
  0803B53C  0022              MOVS    R2, #0
  0803B53E  01A9              ADD     R1, SP, #0x28+var_24
  0803B540  00A8              ADD     R0, SP, #0x28+var_28
  0803B542  FFF702F9          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  0803B546  761C              ADDS    R6, R6, #1
  0803B548  F6B2              UXTB    R6, R6
  0803B54A  2078              LDRB    R0, [R4]
  0803B54C  8642              CMP     R6, R0
  0803B54E  EADB              BLT     loc_803B526  ; XREF OUT: 0x0803B526:loc_803B526
loc_803B550:
  ; XREF IN: 0x0803B516(Code_Near_Jump), 0x0803B524(Code_Near_Jump)
  0803B550  6078              LDRB    R0, [R4,#1]
  0803B552  A0B1              CBZ     R0, loc_803B57E  ; XREF OUT: 0x0803B57E:loc_803B57E
  0803B554  0FF2B842          ADR.W   R2, unk_803BA10  ; XREF OUT: 0x0803BA10:unk_803BA10
  0803B558  02EB4001          ADD.W   R1, R2, R0,LSL#1
  0803B55C  11F8020C          LDRB.W  R0, [R1,#-2]
  0803B560  11F8011C          LDRB.W  R1, [R1,#-1]
  0803B564  4919              ADDS    R1, R1, R5
  0803B566  8DF80010          STRB.W  R1, [SP,#0x28+var_28]
  0803B56A  DFF85C1C          LDR.W   R1, =unk_804C498  ; XREF OUT: 0x0803C1C8:off_803C1C8, 0x0804C498:unk_804C498
  0803B56E  01EBC000          ADD.W   R0, R1, R0,LSL#3
  0803B572  0190              STR     R0, [SP,#0x28+var_24]
  0803B574  0022              MOVS    R2, #0
  0803B576  01A9              ADD     R1, SP, #0x28+var_24
  0803B578  00A8              ADD     R0, SP, #0x28+var_28
  0803B57A  FFF7E6F8          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
loc_803B57E:
  ; XREF IN: 0x0803B552(Code_Near_Jump)
  0803B57E  A178              LDRB    R1, [R4,#2]
  0803B580  0029              CMP     R1, #0
  0803B582  00F01082          BEQ.W   def_803B4AE; jumptable 0803B4AE default case  ; XREF OUT: 0x0803B9A6:def_803B4AE
  0803B586  0FF28840          ADR.W   R0, unk_803BA10  ; XREF OUT: 0x0803BA10:unk_803BA10
  0803B58A  00EB4100          ADD.W   R0, R0, R1,LSL#1
  0803B58E  10F8020C          LDRB.W  R0, [R0,#-2]
  0803B592  0FF23C42          ADR.W   R2, unk_803B9D0  ; XREF OUT: 0x0803B9D0:unk_803B9D0
  0803B596  02EB4101          ADD.W   R1, R2, R1,LSL#1
  0803B59A  11F8011C          LDRB.W  R1, [R1,#-1]
  0803B59E  4919              ADDS    R1, R1, R5
  0803B5A0  8DF80010          STRB.W  R1, [SP,#0x28+var_28]
  0803B5A4  DFF8201C          LDR.W   R1, =unk_804C498  ; XREF OUT: 0x0803C1C8:off_803C1C8, 0x0804C498:unk_804C498
  0803B5A8  01EBC000          ADD.W   R0, R1, R0,LSL#3
  0803B5AC  0190              STR     R0, [SP,#0x28+var_24]
  0803B5AE  70E1              B       loc_803B892  ; XREF OUT: 0x0803B892:loc_803B892
loc_803B5B0:
  ; XREF IN: 0x0803B4AE(Code_Near_Jump)
  0803B5B0  2878              LDRB    R0, [R5]; jumptable 0803B4AE case 1
  0803B5B2  8DF80000          STRB.W  R0, [SP,#0x28+var_28]
  0803B5B6  6878              LDRB    R0, [R5,#1]
  0803B5B8  8DF80100          STRB.W  R0, [SP,#0x28+var_27]
  0803B5BC  A878              LDRB    R0, [R5,#2]
  0803B5BE  8DF80200          STRB.W  R0, [SP,#0x28+var_26]
  0803B5C2  E878              LDRB    R0, [R5,#3]
  0803B5C4  8DF80300          STRB.W  R0, [SP,#0x28+var_25]
  0803B5C8  DFF8000C          LDR.W   R0, =unk_804C6E8  ; XREF OUT: 0x0803C1CC:off_803C1CC, 0x0804C6E8:unk_804C6E8
  0803B5CC  0190              STR     R0, [SP,#0x28+var_24]
  0803B5CE  0022              MOVS    R2, #0
  0803B5D0  01A9              ADD     R1, SP, #0x28+var_24
  0803B5D2  00A8              ADD     R0, SP, #0x28+var_28
  0803B5D4  FFF7B9F8          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  0803B5D8  2878              LDRB    R0, [R5]
  0803B5DA  0A30              ADDS    R0, #0xA
  0803B5DC  8DF80000          STRB.W  R0, [SP,#0x28+var_28]
  0803B5E0  6878              LDRB    R0, [R5,#1]
  0803B5E2  001F              SUBS    R0, R0, #4
  0803B5E4  8DF80100          STRB.W  R0, [SP,#0x28+var_27]
  0803B5E8  9DF80000          LDRB.W  R0, [SP,#0x28+var_28]
  0803B5EC  00F10A05          ADD.W   R5, R0, #0xA
  0803B5F0  EDB2              UXTB    R5, R5
  0803B5F2  2078              LDRB    R0, [R4]
  0803B5F4  E0B1              CBZ     R0, loc_803B630  ; XREF OUT: 0x0803B630:loc_803B630
  0803B5F6  0026              MOVS    R6, #0
  0803B5F8  DFF8D47B          LDR.W   R7, =unk_804C8C0  ; XREF OUT: 0x0803C1D0:off_803C1D0, 0x0804C8C0:unk_804C8C0
  0803B5FC  0FF21049          ADR.W   R9, unk_803BA10  ; XREF OUT: 0x0803BA10:unk_803BA10
  0803B600  0128              CMP     R0, #1
  0803B602  15DB              BLT     loc_803B630  ; XREF OUT: 0x0803B630:loc_803B630
loc_803B604:
  ; XREF IN: 0x0803B62E(Code_Near_Jump)
  0803B604  09EB4601          ADD.W   R1, R9, R6,LSL#1
  0803B608  91F87800          LDRB.W  R0, [R1,#0x78]
  0803B60C  91F87910          LDRB.W  R1, [R1,#0x79]
  0803B610  4919              ADDS    R1, R1, R5
  0803B612  8DF80010          STRB.W  R1, [SP,#0x28+var_28]
  0803B616  07EBC000          ADD.W   R0, R7, R0,LSL#3
  0803B61A  0190              STR     R0, [SP,#0x28+var_24]
  0803B61C  0022              MOVS    R2, #0
  0803B61E  01A9              ADD     R1, SP, #0x28+var_24
  0803B620  00A8              ADD     R0, SP, #0x28+var_28
  0803B622  FFF792F8          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  0803B626  761C              ADDS    R6, R6, #1
  0803B628  F6B2              UXTB    R6, R6
  0803B62A  2078              LDRB    R0, [R4]
  0803B62C  8642              CMP     R6, R0
  0803B62E  E9DB              BLT     loc_803B604  ; XREF OUT: 0x0803B604:loc_803B604
loc_803B630:
  ; XREF IN: 0x0803B5F4(Code_Near_Jump), 0x0803B602(Code_Near_Jump)
  0803B630  6078              LDRB    R0, [R4,#1]
  0803B632  0028              CMP     R0, #0
  0803B634  00F0B781          BEQ.W   def_803B4AE; jumptable 0803B4AE default case  ; XREF OUT: 0x0803B9A6:def_803B4AE
  0803B638  0FF2D432          ADR.W   R2, unk_803BA10  ; XREF OUT: 0x0803BA10:unk_803BA10
  0803B63C  02EB4001          ADD.W   R1, R2, R0,LSL#1
  0803B640  91F87600          LDRB.W  R0, [R1,#0x76]
  0803B644  91F87710          LDRB.W  R1, [R1,#0x77]
  0803B648  4919              ADDS    R1, R1, R5
  0803B64A  8DF80010          STRB.W  R1, [SP,#0x28+var_28]
  0803B64E  DFF8801B          LDR.W   R1, =unk_804C8C0  ; XREF OUT: 0x0803C1D0:off_803C1D0, 0x0804C8C0:unk_804C8C0
  0803B652  01EBC000          ADD.W   R0, R1, R0,LSL#3
  0803B656  0190              STR     R0, [SP,#0x28+var_24]
  0803B658  1BE1              B       loc_803B892  ; XREF OUT: 0x0803B892:loc_803B892
loc_803B65A:
  ; XREF IN: 0x0803B4AE(Code_Near_Jump)
  0803B65A  2878              LDRB    R0, [R5]; jumptable 0803B4AE case 2
  0803B65C  8DF80000          STRB.W  R0, [SP,#0x28+var_28]
  0803B660  6878              LDRB    R0, [R5,#1]
  0803B662  8DF80100          STRB.W  R0, [SP,#0x28+var_27]
  0803B666  A878              LDRB    R0, [R5,#2]
  0803B668  8DF80200          STRB.W  R0, [SP,#0x28+var_26]
  0803B66C  E878              LDRB    R0, [R5,#3]
  0803B66E  8DF80300          STRB.W  R0, [SP,#0x28+var_25]
  0803B672  DFF8600B          LDR.W   R0, =unk_804C788  ; XREF OUT: 0x0803C1D4:off_803C1D4, 0x0804C788:unk_804C788
  0803B676  0190              STR     R0, [SP,#0x28+var_24]
  0803B678  0022              MOVS    R2, #0
  0803B67A  01A9              ADD     R1, SP, #0x28+var_24
  0803B67C  00A8              ADD     R0, SP, #0x28+var_28
  0803B67E  FFF764F8          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  0803B682  2878              LDRB    R0, [R5]
  0803B684  0A30              ADDS    R0, #0xA
  0803B686  8DF80000          STRB.W  R0, [SP,#0x28+var_28]
  0803B68A  6878              LDRB    R0, [R5,#1]
  0803B68C  401E              SUBS    R0, R0, #1
  0803B68E  8DF80100          STRB.W  R0, [SP,#0x28+var_27]
  0803B692  9DF80000          LDRB.W  R0, [SP,#0x28+var_28]
  0803B696  00F10A05          ADD.W   R5, R0, #0xA
  0803B69A  EDB2              UXTB    R5, R5
  0803B69C  2078              LDRB    R0, [R4]
  0803B69E  E0B1              CBZ     R0, loc_803B6DA  ; XREF OUT: 0x0803B6DA:loc_803B6DA
  0803B6A0  0026              MOVS    R6, #0
  0803B6A2  DFF8347B          LDR.W   R7, =unk_804C7A8  ; XREF OUT: 0x0803C1D8:off_803C1D8, 0x0804C7A8:unk_804C7A8
  0803B6A6  0FF26839          ADR.W   R9, unk_803BA10  ; XREF OUT: 0x0803BA10:unk_803BA10
  0803B6AA  0128              CMP     R0, #1
  0803B6AC  15DB              BLT     loc_803B6DA  ; XREF OUT: 0x0803B6DA:loc_803B6DA
loc_803B6AE:
  ; XREF IN: 0x0803B6D8(Code_Near_Jump)
  0803B6AE  09EB4601          ADD.W   R1, R9, R6,LSL#1
  0803B6B2  91F8F000          LDRB.W  R0, [R1,#0xF0]
  0803B6B6  91F8F110          LDRB.W  R1, [R1,#0xF1]
  0803B6BA  4919              ADDS    R1, R1, R5
  0803B6BC  8DF80010          STRB.W  R1, [SP,#0x28+var_28]
  0803B6C0  07EBC000          ADD.W   R0, R7, R0,LSL#3
  0803B6C4  0190              STR     R0, [SP,#0x28+var_24]
  0803B6C6  0022              MOVS    R2, #0
  0803B6C8  01A9              ADD     R1, SP, #0x28+var_24
  0803B6CA  00A8              ADD     R0, SP, #0x28+var_28
  0803B6CC  FFF73DF8          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  0803B6D0  761C              ADDS    R6, R6, #1
  0803B6D2  F6B2              UXTB    R6, R6
  0803B6D4  2078              LDRB    R0, [R4]
  0803B6D6  8642              CMP     R6, R0
  0803B6D8  E9DB              BLT     loc_803B6AE  ; XREF OUT: 0x0803B6AE:loc_803B6AE
loc_803B6DA:
  ; XREF IN: 0x0803B69E(Code_Near_Jump), 0x0803B6AC(Code_Near_Jump)
  0803B6DA  6078              LDRB    R0, [R4,#1]
  0803B6DC  0028              CMP     R0, #0
  0803B6DE  00F06281          BEQ.W   def_803B4AE; jumptable 0803B4AE default case  ; XREF OUT: 0x0803B9A6:def_803B4AE
  0803B6E2  0FF22C32          ADR.W   R2, unk_803BA10  ; XREF OUT: 0x0803BA10:unk_803BA10
  0803B6E6  02EB4001          ADD.W   R1, R2, R0,LSL#1
  0803B6EA  91F8EE00          LDRB.W  R0, [R1,#0xEE]
  0803B6EE  91F8EF10          LDRB.W  R1, [R1,#0xEF]
  0803B6F2  4919              ADDS    R1, R1, R5
  0803B6F4  8DF80010          STRB.W  R1, [SP,#0x28+var_28]
  0803B6F8  DFF8DC1A          LDR.W   R1, =unk_804C7A8  ; XREF OUT: 0x0803C1D8:off_803C1D8, 0x0804C7A8:unk_804C7A8
  0803B6FC  01EBC000          ADD.W   R0, R1, R0,LSL#3
  0803B700  0190              STR     R0, [SP,#0x28+var_24]
  0803B702  C6E0              B       loc_803B892  ; XREF OUT: 0x0803B892:loc_803B892
loc_803B704:
  ; XREF IN: 0x0803B4AE(Code_Near_Jump)
  0803B704  2878              LDRB    R0, [R5]; jumptable 0803B4AE case 3
  0803B706  8DF80000          STRB.W  R0, [SP,#0x28+var_28]
  0803B70A  6878              LDRB    R0, [R5,#1]
  0803B70C  8DF80100          STRB.W  R0, [SP,#0x28+var_27]
  0803B710  A878              LDRB    R0, [R5,#2]
  0803B712  8DF80200          STRB.W  R0, [SP,#0x28+var_26]
  0803B716  E878              LDRB    R0, [R5,#3]
  0803B718  8DF80300          STRB.W  R0, [SP,#0x28+var_25]
  0803B71C  DFF8BC0A          LDR.W   R0, =unk_804C848  ; XREF OUT: 0x0803C1DC:off_803C1DC, 0x0804C848:unk_804C848
  0803B720  0190              STR     R0, [SP,#0x28+var_24]
  0803B722  0022              MOVS    R2, #0
  0803B724  01A9              ADD     R1, SP, #0x28+var_24
  0803B726  00A8              ADD     R0, SP, #0x28+var_28
  0803B728  FFF70FF8          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  0803B72C  2878              LDRB    R0, [R5]
  0803B72E  0A30              ADDS    R0, #0xA
  0803B730  8DF80000          STRB.W  R0, [SP,#0x28+var_28]
  0803B734  6878              LDRB    R0, [R5,#1]
  0803B736  8DF80100          STRB.W  R0, [SP,#0x28+var_27]
  0803B73A  9DF80000          LDRB.W  R0, [SP,#0x28+var_28]
  0803B73E  00F10A05          ADD.W   R5, R0, #0xA
  0803B742  EDB2              UXTB    R5, R5
  0803B744  2078              LDRB    R0, [R4]
  0803B746  38B3              CBZ     R0, loc_803B798  ; XREF OUT: 0x0803B798:loc_803B798
  0803B748  0026              MOVS    R6, #0
  0803B74A  DFF8947A          LDR.W   R7, =unk_804C884  ; XREF OUT: 0x0803C1E0:off_803C1E0, 0x0804C884:unk_804C884
  0803B74E  0FF2C029          ADR.W   R9, unk_803BA10  ; XREF OUT: 0x0803BA10:unk_803BA10
  0803B752  0128              CMP     R0, #1
  0803B754  20DB              BLT     loc_803B798  ; XREF OUT: 0x0803B798:loc_803B798
loc_803B756:
  ; XREF IN: 0x0803B796(Code_Near_Jump)
  0803B756  09EB4601          ADD.W   R1, R9, R6,LSL#1
  0803B75A  91F86801          LDRB.W  R0, [R1,#0x168]
  0803B75E  91F86911          LDRB.W  R1, [R1,#0x169]
  0803B762  4919              ADDS    R1, R1, R5
  0803B764  8DF80010          STRB.W  R1, [SP,#0x28+var_28]
  0803B768  07EBC001          ADD.W   R1, R7, R0,LSL#3
  0803B76C  401E              SUBS    R0, R0, #1
  0803B76E  0528              CMP     R0, #5
  0803B770  0191              STR     R1, [SP,#0x28+var_24]
  0803B772  07D2              BCS     loc_803B784  ; XREF OUT: 0x0803B784:loc_803B784
  0803B774  0723              MOVS    R3, #7
  0803B776  0A78              LDRB    R2, [R1]
  0803B778  9DF80110          LDRB.W  R1, [SP,#0x28+var_27]
  0803B77C  9DF80000          LDRB.W  R0, [SP,#0x28+var_28]
  0803B780  F4F76DFC          BL      sub_803005E  ; XREF OUT: 0x0803005E:sub_803005E
loc_803B784:
  ; XREF IN: 0x0803B772(Code_Near_Jump)
  0803B784  0022              MOVS    R2, #0
  0803B786  01A9              ADD     R1, SP, #0x28+var_24
  0803B788  00A8              ADD     R0, SP, #0x28+var_28
  0803B78A  FEF7DEFF          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  0803B78E  761C              ADDS    R6, R6, #1
  0803B790  F6B2              UXTB    R6, R6
  0803B792  2078              LDRB    R0, [R4]
  0803B794  8642              CMP     R6, R0
  0803B796  DEDB              BLT     loc_803B756  ; XREF OUT: 0x0803B756:loc_803B756
loc_803B798:
  ; XREF IN: 0x0803B746(Code_Near_Jump), 0x0803B754(Code_Near_Jump)
  0803B798  6078              LDRB    R0, [R4,#1]
  0803B79A  0028              CMP     R0, #0
  0803B79C  00F00381          BEQ.W   def_803B4AE; jumptable 0803B4AE default case  ; XREF OUT: 0x0803B9A6:def_803B4AE
  0803B7A0  0FF26C22          ADR.W   R2, unk_803BA10  ; XREF OUT: 0x0803BA10:unk_803BA10
  0803B7A4  02EB4001          ADD.W   R1, R2, R0,LSL#1
  0803B7A8  91F86601          LDRB.W  R0, [R1,#0x166]
  0803B7AC  91F86711          LDRB.W  R1, [R1,#0x167]
  0803B7B0  4919              ADDS    R1, R1, R5
  0803B7B2  8DF80010          STRB.W  R1, [SP,#0x28+var_28]
  0803B7B6  DFF8282A          LDR.W   R2, =unk_804C884  ; XREF OUT: 0x0803C1E0:off_803C1E0, 0x0804C884:unk_804C884
  0803B7BA  02EBC001          ADD.W   R1, R2, R0,LSL#3
  0803B7BE  401E              SUBS    R0, R0, #1
  0803B7C0  0528              CMP     R0, #5
  0803B7C2  0191              STR     R1, [SP,#0x28+var_24]
  0803B7C4  65D2              BCS     loc_803B892  ; XREF OUT: 0x0803B892:loc_803B892
  0803B7C6  0723              MOVS    R3, #7
  0803B7C8  0A78              LDRB    R2, [R1]
  0803B7CA  9DF80110          LDRB.W  R1, [SP,#0x28+var_27]
  0803B7CE  9DF80000          LDRB.W  R0, [SP,#0x28+var_28]
  0803B7D2  F4F744FC          BL      sub_803005E  ; XREF OUT: 0x0803005E:sub_803005E
  0803B7D6  5CE0              B       loc_803B892  ; XREF OUT: 0x0803B892:loc_803B892
loc_803B7D8:
  ; XREF IN: 0x0803B4AE(Code_Near_Jump)
  0803B7D8  2878              LDRB    R0, [R5]; jumptable 0803B4AE case 4
  0803B7DA  8DF80000          STRB.W  R0, [SP,#0x28+var_28]
  0803B7DE  6878              LDRB    R0, [R5,#1]
  0803B7E0  8DF80100          STRB.W  R0, [SP,#0x28+var_27]
  0803B7E4  A878              LDRB    R0, [R5,#2]
  0803B7E6  8DF80200          STRB.W  R0, [SP,#0x28+var_26]
  0803B7EA  E878              LDRB    R0, [R5,#3]
  0803B7EC  8DF80300          STRB.W  R0, [SP,#0x28+var_25]
  0803B7F0  DFF8F009          LDR.W   R0, =unk_804C960  ; XREF OUT: 0x0803C1E4:off_803C1E4, 0x0804C960:unk_804C960
  0803B7F4  0190              STR     R0, [SP,#0x28+var_24]
  0803B7F6  0022              MOVS    R2, #0
  0803B7F8  01A9              ADD     R1, SP, #0x28+var_24
  0803B7FA  00A8              ADD     R0, SP, #0x28+var_28
  0803B7FC  FEF7A5FF          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  0803B800  2878              LDRB    R0, [R5]
  0803B802  0A30              ADDS    R0, #0xA
  0803B804  8DF80000          STRB.W  R0, [SP,#0x28+var_28]
  0803B808  6878              LDRB    R0, [R5,#1]
  0803B80A  001F              SUBS    R0, R0, #4
  0803B80C  8DF80100          STRB.W  R0, [SP,#0x28+var_27]
  0803B810  9DF80000          LDRB.W  R0, [SP,#0x28+var_28]
  0803B814  00F10A05          ADD.W   R5, R0, #0xA
  0803B818  EDB2              UXTB    R5, R5
  0803B81A  2078              LDRB    R0, [R4]
  0803B81C  08B3              CBZ     R0, loc_803B862  ; XREF OUT: 0x0803B862:loc_803B862
  0803B81E  0026              MOVS    R6, #0
  0803B820  DFF8AC89          LDR.W   R8, =unk_804C8C0  ; XREF OUT: 0x0803C1D0:off_803C1D0, 0x0804C8C0:unk_804C8C0
  0803B824  DFF8C079          LDR.W   R7, =unk_804C96C  ; XREF OUT: 0x0803C1E8:off_803C1E8, 0x0804C96C:unk_804C96C
  0803B828  0FF2E419          ADR.W   R9, unk_803BA10  ; XREF OUT: 0x0803BA10:unk_803BA10
  0803B82C  0128              CMP     R0, #1
  0803B82E  18DB              BLT     loc_803B862  ; XREF OUT: 0x0803B862:loc_803B862
loc_803B830:
  ; XREF IN: 0x0803B860(Code_Near_Jump)
  0803B830  09EB4601          ADD.W   R1, R9, R6,LSL#1
  0803B834  91F8E001          LDRB.W  R0, [R1,#0x1E0]
  0803B838  91F8E111          LDRB.W  R1, [R1,#0x1E1]
  0803B83C  4919              ADDS    R1, R1, R5
  0803B83E  8DF80010          STRB.W  R1, [SP,#0x28+var_28]
  0803B842  0028              CMP     R0, #0
  0803B844  0EBF              ITEE EQ
  0803B846  0197              STREQ   R7, [SP,#0x28+var_24]
  0803B848  08EBC000          ADDNE.W R0, R8, R0,LSL#3
  0803B84C  0190              STRNE   R0, [SP,#0x28+var_24]
  0803B84E  0022              MOVS    R2, #0
  0803B850  01A9              ADD     R1, SP, #0x28+var_24
  0803B852  00A8              ADD     R0, SP, #0x28+var_28
  0803B854  FEF779FF          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  0803B858  761C              ADDS    R6, R6, #1
  0803B85A  F6B2              UXTB    R6, R6
  0803B85C  2078              LDRB    R0, [R4]
  0803B85E  8642              CMP     R6, R0
  0803B860  E6DB              BLT     loc_803B830  ; XREF OUT: 0x0803B830:loc_803B830
loc_803B862:
  ; XREF IN: 0x0803B81C(Code_Near_Jump), 0x0803B82E(Code_Near_Jump)
  0803B862  6078              LDRB    R0, [R4,#1]
  0803B864  0028              CMP     R0, #0
  0803B866  00F09E80          BEQ.W   def_803B4AE; jumptable 0803B4AE default case  ; XREF OUT: 0x0803B9A6:def_803B4AE
  0803B86A  0FF2A412          ADR.W   R2, unk_803BA10  ; XREF OUT: 0x0803BA10:unk_803BA10
  0803B86E  02EB4001          ADD.W   R1, R2, R0,LSL#1
  0803B872  91F8DE01          LDRB.W  R0, [R1,#0x1DE]
  0803B876  91F8DF11          LDRB.W  R1, [R1,#0x1DF]
  0803B87A  4919              ADDS    R1, R1, R5
  0803B87C  8DF80010          STRB.W  R1, [SP,#0x28+var_28]
  0803B880  0028              CMP     R0, #0
  0803B882  0EBF              ITEE EQ
  0803B884  DFF86009          LDREQ.W R0, =unk_804C96C  ; XREF OUT: 0x0803C1E8:off_803C1E8, 0x0804C96C:unk_804C96C
  0803B888  DFF84419          LDRNE.W R1, =unk_804C8C0  ; XREF OUT: 0x0803C1D0:off_803C1D0, 0x0804C8C0:unk_804C8C0
  0803B88C  01EBC000          ADDNE.W R0, R1, R0,LSL#3
  0803B890  0190              STR     R0, [SP,#0x28+var_24]
loc_803B892:
  ; XREF IN: 0x0803B5AE(Code_Near_Jump), 0x0803B658(Code_Near_Jump), 0x0803B702(Code_Near_Jump), 0x0803B7C4(Code_Near_Jump), 0x0803B7D6(Code_Near_Jump)
  0803B892  0022              MOVS    R2, #0
  0803B894  01A9              ADD     R1, SP, #0x28+var_24
  0803B896  00A8              ADD     R0, SP, #0x28+var_28
  0803B898  FEF757FF          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  0803B89C  83E0              B       def_803B4AE; jumptable 0803B4AE default case  ; XREF OUT: 0x0803B9A6:def_803B4AE
loc_803B89E:
  ; XREF IN: 0x0803B4AE(Code_Near_Jump)
  0803B89E  2878              LDRB    R0, [R5]; jumptable 0803B4AE case 5
  0803B8A0  7738              SUBS    R0, #0x77 ; 'w'
  0803B8A2  8DF80000          STRB.W  R0, [SP,#0x28+var_28]
  0803B8A6  6878              LDRB    R0, [R5,#1]
  0803B8A8  8DF80100          STRB.W  R0, [SP,#0x28+var_27]
  0803B8AC  A878              LDRB    R0, [R5,#2]
  0803B8AE  8DF80200          STRB.W  R0, [SP,#0x28+var_26]
  0803B8B2  E878              LDRB    R0, [R5,#3]
  0803B8B4  8DF80300          STRB.W  R0, [SP,#0x28+var_25]
  0803B8B8  DFF8380E          LDR.W   R0, =unk_804CA34  ; XREF OUT: 0x0803C6F4:off_803C6F4, 0x0804CA34:unk_804CA34
  0803B8BC  0190              STR     R0, [SP,#0x28+var_24]
  0803B8BE  0022              MOVS    R2, #0
  0803B8C0  01A9              ADD     R1, SP, #0x28+var_24
  0803B8C2  00A8              ADD     R0, SP, #0x28+var_28
  0803B8C4  FEF741FF          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  0803B8C8  2878              LDRB    R0, [R5]
  0803B8CA  7E38              SUBS    R0, #0x7E ; '~'
  0803B8CC  8DF80000          STRB.W  R0, [SP,#0x28+var_28]
  0803B8D0  6878              LDRB    R0, [R5,#1]
  0803B8D2  0A30              ADDS    R0, #0xA
  0803B8D4  8DF80100          STRB.W  R0, [SP,#0x28+var_27]
  0803B8D8  9DF80000          LDRB.W  R0, [SP,#0x28+var_28]
  0803B8DC  00F10A05          ADD.W   R5, R0, #0xA
  0803B8E0  EDB2              UXTB    R5, R5
  0803B8E2  2078              LDRB    R0, [R4]
  0803B8E4  0028              CMP     R0, #0
  0803B8E6  5ED0              BEQ     def_803B4AE; jumptable 0803B4AE default case  ; XREF OUT: 0x0803B9A6:def_803B4AE
  0803B8E8  0026              MOVS    R6, #0
  0803B8EA  DFF80C7E          LDR.W   R7, =unk_804CA40  ; XREF OUT: 0x0803C6F8:off_803C6F8, 0x0804CA40:unk_804CA40
  0803B8EE  0FF22019          ADR.W   R9, unk_803BA10  ; XREF OUT: 0x0803BA10:unk_803BA10
  0803B8F2  0128              CMP     R0, #1
  0803B8F4  57DB              BLT     def_803B4AE; jumptable 0803B4AE default case  ; XREF OUT: 0x0803B9A6:def_803B4AE
loc_803B8F6:
  ; XREF IN: 0x0803B920(Code_Near_Jump)
  0803B8F6  09EB4601          ADD.W   R1, R9, R6,LSL#1
  0803B8FA  91F85802          LDRB.W  R0, [R1,#0x258]
  0803B8FE  91F85912          LDRB.W  R1, [R1,#0x259]
  0803B902  4919              ADDS    R1, R1, R5
  0803B904  8DF80010          STRB.W  R1, [SP,#0x28+var_28]
  0803B908  07EBC000          ADD.W   R0, R7, R0,LSL#3
  0803B90C  0190              STR     R0, [SP,#0x28+var_24]
  0803B90E  0022              MOVS    R2, #0
  0803B910  01A9              ADD     R1, SP, #0x28+var_24
  0803B912  00A8              ADD     R0, SP, #0x28+var_28
  0803B914  FEF719FF          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  0803B918  761C              ADDS    R6, R6, #1
  0803B91A  F6B2              UXTB    R6, R6
  0803B91C  2078              LDRB    R0, [R4]
  0803B91E  8642              CMP     R6, R0
  0803B920  E9DB              BLT     loc_803B8F6  ; XREF OUT: 0x0803B8F6:loc_803B8F6
  0803B922  40E0              B       def_803B4AE; jumptable 0803B4AE default case  ; XREF OUT: 0x0803B9A6:def_803B4AE
loc_803B924:
  ; XREF IN: 0x0803B4AE(Code_Near_Jump)
  0803B924  2878              LDRB    R0, [R5]; jumptable 0803B4AE case 6
  0803B926  7738              SUBS    R0, #0x77 ; 'w'
  0803B928  8DF80000          STRB.W  R0, [SP,#0x28+var_28]
  0803B92C  6878              LDRB    R0, [R5,#1]
  0803B92E  8DF80100          STRB.W  R0, [SP,#0x28+var_27]
  0803B932  A878              LDRB    R0, [R5,#2]
  0803B934  8DF80200          STRB.W  R0, [SP,#0x28+var_26]
  0803B938  E878              LDRB    R0, [R5,#3]
  0803B93A  8DF80300          STRB.W  R0, [SP,#0x28+var_25]
  0803B93E  DFF8BC0D          LDR.W   R0, =unk_804CB08  ; XREF OUT: 0x0803C6FC:off_803C6FC, 0x0804CB08:unk_804CB08
  0803B942  0190              STR     R0, [SP,#0x28+var_24]
  0803B944  0022              MOVS    R2, #0
  0803B946  01A9              ADD     R1, SP, #0x28+var_24
  0803B948  00A8              ADD     R0, SP, #0x28+var_28
  0803B94A  FEF7FEFE          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  0803B94E  2878              LDRB    R0, [R5]
  0803B950  7E38              SUBS    R0, #0x7E ; '~'
  0803B952  8DF80000          STRB.W  R0, [SP,#0x28+var_28]
  0803B956  6878              LDRB    R0, [R5,#1]
  0803B958  0A30              ADDS    R0, #0xA
  0803B95A  8DF80100          STRB.W  R0, [SP,#0x28+var_27]
  0803B95E  9DF80000          LDRB.W  R0, [SP,#0x28+var_28]
  0803B962  00F10A05          ADD.W   R5, R0, #0xA
  0803B966  EDB2              UXTB    R5, R5
  0803B968  2078              LDRB    R0, [R4]
  0803B96A  E0B1              CBZ     R0, def_803B4AE; jumptable 0803B4AE default case  ; XREF OUT: 0x0803B9A6:def_803B4AE
  0803B96C  0026              MOVS    R6, #0
  0803B96E  DFF8907D          LDR.W   R7, =unk_804CB14  ; XREF OUT: 0x0803C700:off_803C700, 0x0804CB14:unk_804CB14
  0803B972  0FF29C09          ADR.W   R9, unk_803BA10  ; XREF OUT: 0x0803BA10:unk_803BA10
  0803B976  0128              CMP     R0, #1
  0803B978  15DB              BLT     def_803B4AE; jumptable 0803B4AE default case  ; XREF OUT: 0x0803B9A6:def_803B4AE
loc_803B97A:
  ; XREF IN: 0x0803B9A4(Code_Near_Jump)
  0803B97A  09EB4601          ADD.W   R1, R9, R6,LSL#1
  0803B97E  91F8D002          LDRB.W  R0, [R1,#0x2D0]
  0803B982  91F8D112          LDRB.W  R1, [R1,#0x2D1]
  0803B986  4919              ADDS    R1, R1, R5
  0803B988  8DF80010          STRB.W  R1, [SP,#0x28+var_28]
  0803B98C  07EBC000          ADD.W   R0, R7, R0,LSL#3
  0803B990  0190              STR     R0, [SP,#0x28+var_24]
  0803B992  0022              MOVS    R2, #0
  0803B994  01A9              ADD     R1, SP, #0x28+var_24
  0803B996  00A8              ADD     R0, SP, #0x28+var_28
  0803B998  FEF7D7FE          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  0803B99C  761C              ADDS    R6, R6, #1
  0803B99E  F6B2              UXTB    R6, R6
  0803B9A0  2078              LDRB    R0, [R4]
  0803B9A2  8642              CMP     R6, R0
  0803B9A4  E9DB              BLT     loc_803B97A  ; XREF OUT: 0x0803B97A:loc_803B97A
def_803B4AE:
  ; XREF IN: 0x0803B4A4(Code_Near_Jump), 0x0803B4AA(Code_Near_Jump), 0x0803B582(Code_Near_Jump), 0x0803B634(Code_Near_Jump), 0x0803B6DE(Code_Near_Jump), 0x0803B79C(Code_Near_Jump), 0x0803B866(Code_Near_Jump), 0x0803B89C(Code_Near_Jump), ... (+5)
  0803B9A6  02F087BC          B.W     loc_803E2B8; jumptable 0803B4AE default case  ; XREF OUT: 0x0803E2B8:loc_803E2B8
