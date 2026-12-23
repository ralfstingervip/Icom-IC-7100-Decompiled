; ============================================================================
; Function: sub_803E606
; Address:  0x0803E606 - 0x0803E6F2 (size=236 bytes, chunks=1)
; Callers (1):
;   <- 0x080598B2 (sub_80592D0) [Code_Near_Call]
; Callees (2):
;   -> 0x0802EEAC (sub_802EEAC) [Code_Near_Call]
;   -> 0x0802EEAC (sub_802EEAC) [Code_Near_Jump]
; ============================================================================

sub_803E606:
  ; XREF IN: 0x080598B2(Code_Near_Call)
  0803E606  2DE9F84F          PUSH.W  {R3-R11,LR}
  0803E60A  8346              MOV     R11, R0
  0803E60C  0C46              MOV     R4, R1
  0803E60E  DFF8D80D          LDR.W   R0, =unk_20001044  ; XREF OUT: 0x0803F3E8:off_803F3E8, 0x20001044:unk_20001044
  0803E612  511E              SUBS    R1, R2, #1
  0803E614  90F8BF20          LDRB.W  R2, [R0,#(byte_20001103 - 0x20001044)]  ; XREF OUT: 0x20001103:byte_20001103
  0803E618  8E1A              SUBS    R6, R1, R2
  0803E61A  4FF00009          MOV.W   R9, #0
  0803E61E  00F2BF05          ADDW    R5, R0, #0xBF
  0803E622  4FF03408          MOV.W   R8, #0x34 ; '4'
loc_803E626:
  ; XREF IN: 0x0803E6DC(Code_Near_Jump)
  0803E626  09EB0B07          ADD.W   R7, R9, R11
  0803E62A  2878              LDRB    R0, [R5]
  0803E62C  6978              LDRB    R1, [R5,#1]
  0803E62E  8142              CMP     R1, R0
  0803E630  22D2              BCS     loc_803E678  ; XREF OUT: 0x0803E678:loc_803E678
  0803E632  8019              ADDS    R0, R0, R6
  0803E634  A0EB010A          SUB.W   R10, R0, R1
  0803E638  0AEB0600          ADD.W   R0, R10, R6
  0803E63C  00EBD070          ADD.W   R0, R0, R0,LSR#31
  0803E640  4010              ASRS    R0, R0, #1
  0803E642  0090              STR     R0, [SP,#0x28+var_28]
loc_803E644:
  ; XREF IN: 0x0803E656(Code_Near_Jump)
  0803E644  0122              MOVS    R2, #1
  0803E646  3119              ADDS    R1, R6, R4
  0803E648  C9B2              UXTB    R1, R1
  0803E64A  F8B2              UXTB    R0, R7
  0803E64C  F0F72EFC          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803E650  761C              ADDS    R6, R6, #1
  0803E652  0098              LDR     R0, [SP,#0x28+var_28]
  0803E654  8642              CMP     R6, R0
  0803E656  F5DB              BLT     loc_803E644  ; XREF OUT: 0x0803E644:loc_803E644
  0803E658  09F10109          ADD.W   R9, R9, #1
  0803E65C  5645              CMP     R6, R10
  0803E65E  3ADA              BGE     loc_803E6D6  ; XREF OUT: 0x0803E6D6:loc_803E6D6
  0803E660  09EB0B07          ADD.W   R7, R9, R11
loc_803E664:
  ; XREF IN: 0x0803E674(Code_Near_Jump)
  0803E664  0122              MOVS    R2, #1
  0803E666  3119              ADDS    R1, R6, R4
  0803E668  C9B2              UXTB    R1, R1
  0803E66A  F8B2              UXTB    R0, R7
  0803E66C  F0F71EFC          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803E670  761C              ADDS    R6, R6, #1
  0803E672  5645              CMP     R6, R10
  0803E674  F6DB              BLT     loc_803E664  ; XREF OUT: 0x0803E664:loc_803E664
  0803E676  2EE0              B       loc_803E6D6  ; XREF OUT: 0x0803E6D6:loc_803E6D6
loc_803E678:
  ; XREF IN: 0x0803E630(Code_Near_Jump)
  0803E678  0846              MOV     R0, R1
  0803E67A  2978              LDRB    R1, [R5]
  0803E67C  8142              CMP     R1, R0
  0803E67E  22D2              BCS     loc_803E6C6  ; XREF OUT: 0x0803E6C6:loc_803E6C6
  0803E680  301A              SUBS    R0, R6, R0
  0803E682  01EB000A          ADD.W   R10, R1, R0
  0803E686  0AEB0600          ADD.W   R0, R10, R6
  0803E68A  00EBD070          ADD.W   R0, R0, R0,LSR#31
  0803E68E  4010              ASRS    R0, R0, #1
  0803E690  0090              STR     R0, [SP,#0x28+var_28]
loc_803E692:
  ; XREF IN: 0x0803E6A4(Code_Near_Jump)
  0803E692  0122              MOVS    R2, #1
  0803E694  3119              ADDS    R1, R6, R4
  0803E696  C9B2              UXTB    R1, R1
  0803E698  F8B2              UXTB    R0, R7
  0803E69A  F0F707FC          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803E69E  761E              SUBS    R6, R6, #1
  0803E6A0  0098              LDR     R0, [SP,#0x28+var_28]
  0803E6A2  B042              CMP     R0, R6
  0803E6A4  F5DB              BLT     loc_803E692  ; XREF OUT: 0x0803E692:loc_803E692
  0803E6A6  09F10109          ADD.W   R9, R9, #1
  0803E6AA  B245              CMP     R10, R6
  0803E6AC  13DA              BGE     loc_803E6D6  ; XREF OUT: 0x0803E6D6:loc_803E6D6
  0803E6AE  09EB0B07          ADD.W   R7, R9, R11
loc_803E6B2:
  ; XREF IN: 0x0803E6C2(Code_Near_Jump)
  0803E6B2  0122              MOVS    R2, #1
  0803E6B4  3119              ADDS    R1, R6, R4
  0803E6B6  C9B2              UXTB    R1, R1
  0803E6B8  F8B2              UXTB    R0, R7
  0803E6BA  F0F7F7FB          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803E6BE  761E              SUBS    R6, R6, #1
  0803E6C0  B245              CMP     R10, R6
  0803E6C2  F6DB              BLT     loc_803E6B2  ; XREF OUT: 0x0803E6B2:loc_803E6B2
  0803E6C4  07E0              B       loc_803E6D6  ; XREF OUT: 0x0803E6D6:loc_803E6D6
loc_803E6C6:
  ; XREF IN: 0x0803E67E(Code_Near_Jump)
  0803E6C6  0122              MOVS    R2, #1
  0803E6C8  3119              ADDS    R1, R6, R4
  0803E6CA  C9B2              UXTB    R1, R1
  0803E6CC  F8B2              UXTB    R0, R7
  0803E6CE  F0F7EDFB          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803E6D2  09F10109          ADD.W   R9, R9, #1
loc_803E6D6:
  ; XREF IN: 0x0803E65E(Code_Near_Jump), 0x0803E676(Code_Near_Jump), 0x0803E6AC(Code_Near_Jump), 0x0803E6C4(Code_Near_Jump)
  0803E6D6  6D1C              ADDS    R5, R5, #1
  0803E6D8  B8F10108          SUBS.W  R8, R8, #1
  0803E6DC  A3D1              BNE     loc_803E626  ; XREF OUT: 0x0803E626:loc_803E626
  0803E6DE  0122              MOVS    R2, #1
  0803E6E0  3119              ADDS    R1, R6, R4
  0803E6E2  C9B2              UXTB    R1, R1
  0803E6E4  09EB0B00          ADD.W   R0, R9, R11
  0803E6E8  C0B2              UXTB    R0, R0
  0803E6EA  BDE8F84F          POP.W   {R3-R11,LR}
  0803E6EE  F0F7DDBB          B.W     sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
