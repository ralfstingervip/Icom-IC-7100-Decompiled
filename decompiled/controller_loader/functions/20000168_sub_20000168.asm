; ============================================================================
; Function: sub_20000168
; Address:  0x20000168 - 0x2000023A (size=210 bytes, chunks=1)
; Callers (1):
;   <- 0x20000282 (Loader_Main) [Code_Near_Call]
; Callees (5):
;   -> 0x2000007E (sub_2000007E) [Code_Near_Call]
;   -> 0x20000026 (sub_20000026) [Code_Near_Call]
;   -> 0x20000042 (sub_20000042) [Code_Near_Jump]
;   -> 0x200000C8 (sub_200000C8) [Code_Near_Call]
;   -> 0x20000026 (sub_20000026) [Code_Near_Jump]
; ============================================================================

sub_20000168:
  ; XREF IN: 0x20000282(Code_Near_Call)
  20000168  10B5              PUSH    {R4,LR}
  2000016A  0C78              LDRB    R4, [R1]
  2000016C  44B9              CBNZ    R4, loc_20000180  ; XREF OUT: 0x20000180:loc_20000180
  2000016E  852A              CMP     R2, #0x85
  20000170  5FD1              BNE     locret_20000232  ; XREF OUT: 0x20000232:locret_20000232
  20000172  0846              MOV     R0, R1
  20000174  FFF783FF          BL      sub_2000007E  ; XREF OUT: 0x2000007E:sub_2000007E
  20000178  0428              CMP     R0, #4
  2000017A  17D1              BNE     loc_200001AC  ; XREF OUT: 0x200001AC:loc_200001AC
  2000017C  FB20              MOVS    R0, #0xFB
  2000017E  59E0              B       loc_20000234  ; XREF OUT: 0x20000234:loc_20000234
loc_20000180:
  ; XREF IN: 0x2000016C(Code_Near_Jump)
  20000180  012C              CMP     R4, #1
  20000182  19D1              BNE     loc_200001B8  ; XREF OUT: 0x200001B8:loc_200001B8
  20000184  042A              CMP     R2, #4
  20000186  54D1              BNE     locret_20000232  ; XREF OUT: 0x20000232:locret_20000232
  20000188  0020              MOVS    R0, #0
  2000018A  4FF00062          MOV.W   R2, #0x8000000
  2000018E  4C4B              LDR     R3, =unk_80BF800  ; XREF OUT: 0x080BF800:unk_80BF800, 0x200002C0:off_200002C0
loc_20000190:
  ; XREF IN: 0x2000019A(Code_Near_Jump)
  20000190  12F8014B          LDRB.W  R4, [R2],#1
  20000194  2018              ADDS    R0, R4, R0
  20000196  80B2              UXTH    R0, R0
  20000198  9A42              CMP     R2, R3
  2000019A  F9D3              BCC     loc_20000190  ; XREF OUT: 0x20000190:loc_20000190
  2000019C  4A78              LDRB    R2, [R1,#1]
  2000019E  8978              LDRB    R1, [R1,#2]
  200001A0  01EB0221          ADD.W   R1, R1, R2,LSL#8
  200001A4  8142              CMP     R1, R0
  200001A6  08BF              IT EQ
  200001A8  FB20              MOVEQ   R0, #0xFB
  200001AA  41D0              BEQ     loc_20000230  ; XREF OUT: 0x20000230:loc_20000230
loc_200001AC:
  ; XREF IN: 0x2000017A(Code_Near_Jump)
  200001AC  FA20              MOVS    R0, #0xFA
  200001AE  FFF73AFF          BL      sub_20000026  ; XREF OUT: 0x20000026:sub_20000026
  200001B2  BDE81040          POP.W   {R4,LR}
  200001B6  44E7              B       sub_20000042  ; XREF OUT: 0x20000042:sub_20000042
loc_200001B8:
  ; XREF IN: 0x20000182(Code_Near_Jump)
  200001B8  082C              CMP     R4, #8
  200001BA  09D1              BNE     loc_200001D0  ; XREF OUT: 0x200001D0:loc_200001D0
  200001BC  852A              CMP     R2, #0x85
  200001BE  38D1              BNE     locret_20000232  ; XREF OUT: 0x20000232:locret_20000232
  200001C0  1A46              MOV     R2, R3
  200001C2  FFF781FF          BL      sub_200000C8  ; XREF OUT: 0x200000C8:sub_200000C8
  200001C6  0028              CMP     R0, #0
  200001C8  14BF              ITE NE
  200001CA  FA20              MOVNE   R0, #0xFA
  200001CC  FB20              MOVEQ   R0, #0xFB
  200001CE  31E0              B       loc_20000234  ; XREF OUT: 0x20000234:loc_20000234
loc_200001D0:
  ; XREF IN: 0x200001BA(Code_Near_Jump)
  200001D0  0F2C              CMP     R4, #0xF
  200001D2  08BF              IT EQ
  200001D4  032A              CMPEQ   R2, #3
  200001D6  2CD1              BNE     locret_20000232  ; XREF OUT: 0x20000232:locret_20000232
  200001D8  4878              LDRB    R0, [R1,#1]
  200001DA  0128              CMP     R0, #1
  200001DC  1AD1              BNE     loc_20000214  ; XREF OUT: 0x20000214:loc_20000214
  200001DE  4520              MOVS    R0, #0x45 ; 'E'
  200001E0  FFF721FF          BL      sub_20000026  ; XREF OUT: 0x20000026:sub_20000026
  200001E4  5820              MOVS    R0, #0x58 ; 'X'
  200001E6  FFF71EFF          BL      sub_20000026  ; XREF OUT: 0x20000026:sub_20000026
  200001EA  4920              MOVS    R0, #0x49 ; 'I'
  200001EC  FFF71BFF          BL      sub_20000026  ; XREF OUT: 0x20000026:sub_20000026
  200001F0  5420              MOVS    R0, #0x54 ; 'T'
  200001F2  FFF718FF          BL      sub_20000026  ; XREF OUT: 0x20000026:sub_20000026
  200001F6  2020              MOVS    R0, #0x20 ; ' '
  200001F8  FFF715FF          BL      sub_20000026  ; XREF OUT: 0x20000026:sub_20000026
  200001FC  BFF34F8F          DSB.W   SY
  20000200  3048              LDR     R0, =SCB_AIRCR  ; XREF OUT: 0x200002C4:off_200002C4, 0xE000ED0C:SCB_AIRCR
  20000202  0168              LDR     R1, [R0]  ; XREF OUT: 0xE000ED0C:SCB_AIRCR
  20000204  01F4E061          AND.W   R1, R1, #0x700
  20000208  2F4A              LDR     R2, =0x5FA0004  ; XREF OUT: 0x200002C8:dword_200002C8
  2000020A  1143              ORRS    R1, R2
  2000020C  0160              STR     R1, [R0]  ; XREF OUT: 0xE000ED0C:SCB_AIRCR
  2000020E  BFF34F8F          DSB.W   SY
loc_20000212:
  ; XREF IN: 0x20000212(Code_Near_Jump)
  20000212  FEE7              B       loc_20000212  ; XREF OUT: 0x20000212:loc_20000212
loc_20000214:
  ; XREF IN: 0x200001DC(Code_Near_Jump)
  20000214  68B9              CBNZ    R0, locret_20000232  ; XREF OUT: 0x20000232:locret_20000232
  20000216  5220              MOVS    R0, #0x52 ; 'R'
  20000218  FFF705FF          BL      sub_20000026  ; XREF OUT: 0x20000026:sub_20000026
  2000021C  4520              MOVS    R0, #0x45 ; 'E'
  2000021E  FFF702FF          BL      sub_20000026  ; XREF OUT: 0x20000026:sub_20000026
  20000222  5320              MOVS    R0, #0x53 ; 'S'
  20000224  FFF7FFFE          BL      sub_20000026  ; XREF OUT: 0x20000026:sub_20000026
  20000228  4520              MOVS    R0, #0x45 ; 'E'
  2000022A  FFF7FCFE          BL      sub_20000026  ; XREF OUT: 0x20000026:sub_20000026
  2000022E  5420              MOVS    R0, #0x54 ; 'T'
loc_20000230:
  ; XREF IN: 0x200001AA(Code_Near_Jump)
  20000230  00E0              B       loc_20000234  ; XREF OUT: 0x20000234:loc_20000234
locret_20000232:
  ; XREF IN: 0x20000170(Code_Near_Jump), 0x20000186(Code_Near_Jump), 0x200001BE(Code_Near_Jump), 0x200001D6(Code_Near_Jump), 0x20000214(Code_Near_Jump)
  20000232  10BD              POP     {R4,PC}
loc_20000234:
  ; XREF IN: 0x2000017E(Code_Near_Jump), 0x200001CE(Code_Near_Jump), 0x20000230(Code_Near_Jump)
  20000234  BDE81040          POP.W   {R4,LR}
  20000238  F5E6              B       sub_20000026  ; XREF OUT: 0x20000026:sub_20000026
