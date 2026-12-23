; ============================================================================
; Function: sub_8001348
; Address:  0x08001348 - 0x0800151A (size=466 bytes, chunks=1)
; Callers (1):
;   <- 0x0800156A (sub_800151A) [Code_Near_Call]
; Callees (7):
;   -> 0x08001A40 (sub_8001A40) [Code_Near_Call]
;   -> 0x08001A38 (sub_8001A38) [Code_Near_Call]
;   -> 0x08001100 (sub_8001100) [Code_Near_Call]
;   -> 0x08001136 (sub_8001136) [Code_Near_Call]
;   -> 0x080012A6 (sub_80012A6) [Code_Near_Call]
;   -> 0x0800131C (sub_800131C) [Code_Near_Call]
;   -> 0x08001152 (sub_8001152) [Code_Near_Call]
; Strings referenced (1):
;   0x0806717C: '0.00-000'
; ============================================================================

sub_8001348:
  ; XREF IN: 0x0800156A(Code_Near_Call)
  08001348  2DE9F04F          PUSH.W  {R4-R11,LR}
  0800134C  83B0              SUB     SP, SP, #0xC
  0800134E  4FF43168          MOV.W   R8, #0xB10
  08001352  C146              MOV     R9, R8
  08001354  4FF0000A          MOV.W   R10, #0
  08001358  0120              MOVS    R0, #1
  0800135A  8DF80000          STRB.W  R0, [SP,#0x30+var_30]
  0800135E  0025              MOVS    R5, #0
  08001360  5446              MOV     R4, R10
  08001362  BA4F              LDR     R7, =dword_20000000  ; XREF OUT: 0x0800164C:off_800164C, 0x20000000:dword_20000000
loc_8001364:
  ; XREF IN: 0x08001390(Code_Near_Jump), 0x080013A2(Code_Near_Jump), 0x080013AC(Code_Near_Jump), 0x080013C0(Code_Near_Jump), 0x080013F6(Code_Near_Jump), 0x08001402(Code_Near_Jump), 0x08001436(Code_Near_Jump), 0x08001448(Code_Near_Jump), ... (+2)
  08001364  BA4E              LDR     R6, =0x30D40  ; XREF OUT: 0x08001650:dword_8001650
loc_8001366:
  ; XREF IN: 0x0800139A(Code_Near_Jump)
  08001366  761E              SUBS    R6, R6, #1
  08001368  2021              MOVS    R1, #0x20 ; ' '
  0800136A  B648              LDR     R0, =USART3_SR  ; XREF OUT: 0x08001644:off_8001644, 0x40004800:USART3_SR
  0800136C  00F068FB          BL      sub_8001A40  ; XREF OUT: 0x08001A40:sub_8001A40
  08001370  78B1              CBZ     R0, loc_8001392  ; XREF OUT: 0x08001392:loc_8001392
  08001372  B448              LDR     R0, =USART3_SR  ; XREF OUT: 0x08001644:off_8001644, 0x40004800:USART3_SR
  08001374  00F060FB          BL      sub_8001A38  ; XREF OUT: 0x08001A38:sub_8001A38
  08001378  0646              MOV     R6, R0
  0800137A  062C              CMP     R4, #6; switch 7 cases
  0800137C  05D8              BHI     def_800137E; jumptable 0800137E default case  ; XREF OUT: 0x0800138A:def_800137E
  0800137E  DFE804F0          TBB.W   [PC,R4]; switch jump  ; XREF OUT: 0x0800139E:loc_800139E, 0x080013AE:loc_80013AE, 0x080013C2:loc_80013C2, 0x080013F8:loc_80013F8
jpt_800137E:
  08001382  0E                DCB 0xE; jump table for switch statement
  08001383  16                DCB 0x16
  08001384  20                DCB 0x20
  08001385  3B                DCB 0x3B
  08001386  61                DCB 0x61
  08001387  64                DCB 0x64
  08001388  76                DCB 0x76
  08001389  00                ALIGN 2
def_800137E:
  ; XREF IN: 0x0800137C(Code_Near_Jump)
  0800138A  072C              CMP     R4, #7; jumptable 0800137E default case
  0800138C  80F0C080          BCS.W   loc_8001510  ; XREF OUT: 0x08001510:loc_8001510
  08001390  E8E7              B       loc_8001364  ; XREF OUT: 0x08001364:loc_8001364
loc_8001392:
  ; XREF IN: 0x08001370(Code_Near_Jump)
  08001392  0120              MOVS    R0, #1
  08001394  FFF7B4FE          BL      sub_8001100  ; XREF OUT: 0x08001100:sub_8001100
  08001398  002E              CMP     R6, #0
  0800139A  E4D1              BNE     loc_8001366  ; XREF OUT: 0x08001366:loc_8001366
  0800139C  B8E0              B       loc_8001510  ; XREF OUT: 0x08001510:loc_8001510
loc_800139E:
  ; XREF IN: 0x0800137E(Code_Near_Jump)
  0800139E  F0B2              UXTB    R0, R6; jumptable 0800137E case 0
  080013A0  0028              CMP     R0, #0
  080013A2  DFD1              BNE     loc_8001364  ; XREF OUT: 0x08001364:loc_8001364
  080013A4  0020              MOVS    R0, #0
  080013A6  FFF7C6FE          BL      sub_8001136  ; XREF OUT: 0x08001136:sub_8001136
  080013AA  0124              MOVS    R4, #1
  080013AC  DAE7              B       loc_8001364  ; XREF OUT: 0x08001364:loc_8001364
loc_80013AE:
  ; XREF IN: 0x0800137E(Code_Near_Jump)
  080013AE  3868              LDR     R0, [R7]; jumptable 0800137E case 1  ; XREF OUT: 0x20000000:dword_20000000
  080013B0  80F8016C          STRB.W  R6, [R0,#0xC01]
  080013B4  86F0FF00          EOR.W   R0, R6, #0xFF
  080013B8  C0B2              UXTB    R0, R0
  080013BA  FFF7BCFE          BL      sub_8001136  ; XREF OUT: 0x08001136:sub_8001136
  080013BE  0224              MOVS    R4, #2
  080013C0  D0E7              B       loc_8001364  ; XREF OUT: 0x08001364:loc_8001364
loc_80013C2:
  ; XREF IN: 0x0800137E(Code_Near_Jump)
  080013C2  3868              LDR     R0, [R7]; jumptable 0800137E case 2  ; XREF OUT: 0x20000000:dword_20000000
  080013C4  80F8006C          STRB.W  R6, [R0,#0xC00]
  080013C8  3868              LDR     R0, [R7]  ; XREF OUT: 0x20000000:dword_20000000
  080013CA  00F60041          ADDW    R1, R0, #0xC00
  080013CE  4A78              LDRB    R2, [R1,#1]
  080013D0  90F8000C          LDRB.W  R0, [R0,#0xC00]
  080013D4  5040              EORS    R0, R2
  080013D6  4870              STRB    R0, [R1,#1]
  080013D8  3868              LDR     R0, [R7]  ; XREF OUT: 0x20000000:dword_20000000
  080013DA  5D21              MOVS    R1, #0x5D ; ']'
  080013DC  80F8021C          STRB.W  R1, [R0,#0xC02]
  080013E0  3868              LDR     R0, [R7]  ; XREF OUT: 0x20000000:dword_20000000
  080013E2  00F54060          ADD.W   R0, R0, #0xC00
  080013E6  FFF75EFF          BL      sub_80012A6  ; XREF OUT: 0x080012A6:sub_80012A6
  080013EA  28BB              CBNZ    R0, loc_8001438  ; XREF OUT: 0x08001438:loc_8001438
  080013EC  AA20              MOVS    R0, #0xAA
  080013EE  FFF7A2FE          BL      sub_8001136  ; XREF OUT: 0x08001136:sub_8001136
  080013F2  0025              MOVS    R5, #0
  080013F4  0324              MOVS    R4, #3
  080013F6  B5E7              B       loc_8001364  ; XREF OUT: 0x08001364:loc_8001364
loc_80013F8:
  ; XREF IN: 0x0800137E(Code_Near_Jump)
  080013F8  01A8              ADD     R0, SP, #0x30+var_2C; jumptable 0800137E case 3
  080013FA  2E54              STRB    R6, [R5,R0]
  080013FC  681C              ADDS    R0, R5, #1
  080013FE  C5B2              UXTB    R5, R0
  08001400  082D              CMP     R5, #8
  08001402  AFD3              BCC     loc_8001364  ; XREF OUT: 0x08001364:loc_8001364
  08001404  9348              LDR     R0, =FwTrailer_SubVerPtr  ; XREF OUT: 0x08001654:off_8001654, 0x080BF7F4:FwTrailer_SubVerPtr
  08001406  0668              LDR     R6, [R0]; "0.00-000" ...  ; XREF OUT: 0x0806717C:FwSubVersionString, 0x080BF7F4:FwTrailer_SubVerPtr
  08001408  16F1010F          CMN.W   R6, #1
  0800140C  1EBF              ITTT NE
  0800140E  3868              LDRNE   R0, [R7]  ; XREF OUT: 0x20000000:dword_20000000
  08001410  90F8000C          LDRBNE.W R0, [R0,#0xC00]
  08001414  6328              CMPNE   R0, #0x63 ; 'c'
  08001416  0AD0              BEQ     loc_800142E  ; XREF OUT: 0x0800142E:loc_800142E
  08001418  0821              MOVS    R1, #8
  0800141A  01A8              ADD     R0, SP, #0x30+var_2C
  0800141C  FFF77EFF          BL      sub_800131C  ; XREF OUT: 0x0800131C:sub_800131C
  08001420  8346              MOV     R11, R0
  08001422  0821              MOVS    R1, #8
  08001424  3046              MOV     R0, R6
  08001426  FFF779FF          BL      sub_800131C  ; XREF OUT: 0x0800131C:sub_800131C
  0800142A  8345              CMP     R11, R0
  0800142C  04D3              BCC     loc_8001438  ; XREF OUT: 0x08001438:loc_8001438
loc_800142E:
  ; XREF IN: 0x08001416(Code_Near_Jump)
  0800142E  AA20              MOVS    R0, #0xAA
  08001430  FFF781FE          BL      sub_8001136  ; XREF OUT: 0x08001136:sub_8001136
  08001434  0424              MOVS    R4, #4
  08001436  95E7              B       loc_8001364  ; XREF OUT: 0x08001364:loc_8001364
loc_8001438:
  ; XREF IN: 0x080013EA(Code_Near_Jump), 0x0800142C(Code_Near_Jump)
  08001438  FF20              MOVS    R0, #0xFF
  0800143A  FFF77CFE          BL      sub_8001136  ; XREF OUT: 0x08001136:sub_8001136
  0800143E  FFF788FE          BL      sub_8001152  ; XREF OUT: 0x08001152:sub_8001152
loc_8001444:
  ; XREF IN: 0x0800137E(Code_Near_Jump)
  08001444  B246              MOV     R10, R6; jumptable 0800137E case 4
  08001446  0524              MOVS    R4, #5
  08001448  8CE7              B       loc_8001364  ; XREF OUT: 0x08001364:loc_8001364
loc_800144A:
  ; XREF IN: 0x0800137E(Code_Near_Jump)
  0800144A  D7F80080          LDR.W   R8, [R7]; jumptable 0800137E case 5  ; XREF OUT: 0x20000000:dword_20000000
  0800144E  F6B2              UXTB    R6, R6
  08001450  5FFA8AFA          UXTB.W  R10, R10
  08001454  08EB0A20          ADD.W   R0, R8, R10,LSL#8
  08001458  3018              ADDS    R0, R6, R0
  0800145A  A0F10109          SUB.W   R9, R0, #1
  0800145E  5046              MOV     R0, R10
  08001460  FFF769FE          BL      sub_8001136  ; XREF OUT: 0x08001136:sub_8001136
  08001464  3046              MOV     R0, R6
  08001466  FFF766FE          BL      sub_8001136  ; XREF OUT: 0x08001136:sub_8001136
  0800146A  0624              MOVS    R4, #6
  0800146C  7AE7              B       loc_8001364  ; XREF OUT: 0x08001364:loc_8001364
loc_800146E:
  ; XREF IN: 0x0800137E(Code_Near_Jump)
  0800146E  3968              LDR     R1, [R7]; jumptable 0800137E case 6  ; XREF OUT: 0x20000000:dword_20000000
  08001470  01F60240          ADDW    R0, R1, #0xC02
  08001474  01F60141          ADDW    R1, R1, #0xC01
  08001478  0A78              LDRB    R2, [R1]
  0800147A  0378              LDRB    R3, [R0]
  0800147C  9A18              ADDS    R2, R3, R2
  0800147E  7240              EORS    R2, R6
  08001480  0A70              STRB    R2, [R1]
  08001482  0178              LDRB    R1, [R0]
  08001484  491C              ADDS    R1, R1, #1
  08001486  0170              STRB    R1, [R0]
  08001488  88F80020          STRB.W  R2, [R8]
  0800148C  C845              CMP     R8, R9
  0800148E  34D3              BCC     loc_80014FA  ; XREF OUT: 0x080014FA:loc_80014FA
  08001490  0020              MOVS    R0, #0
  08001492  8DF80000          STRB.W  R0, [SP,#0x30+var_30]
  08001496  3868              LDR     R0, [R7]  ; XREF OUT: 0x20000000:dword_20000000
  08001498  00F60000          ADDW    R0, R0, #0x800
  0800149C  0FF22421          ADR.W   R1, sub_80016C4  ; XREF OUT: 0x080016C4:sub_80016C4
  080014A0  3A22              MOVS    R2, #0x3A ; ':'
loc_80014A2:
  ; XREF IN: 0x080014E4(Code_Near_Jump)
  080014A2  11F8013B          LDRB.W  R3, [R1],#1
  080014A6  00F8013B          STRB.W  R3, [R0],#1
  080014AA  11F8013B          LDRB.W  R3, [R1],#1
  080014AE  00F8013B          STRB.W  R3, [R0],#1
  080014B2  11F8013B          LDRB.W  R3, [R1],#1
  080014B6  00F8013B          STRB.W  R3, [R0],#1
  080014BA  11F8013B          LDRB.W  R3, [R1],#1
  080014BE  00F8013B          STRB.W  R3, [R0],#1
  080014C2  11F8013B          LDRB.W  R3, [R1],#1
  080014C6  00F8013B          STRB.W  R3, [R0],#1
  080014CA  11F8013B          LDRB.W  R3, [R1],#1
  080014CE  00F8013B          STRB.W  R3, [R0],#1
  080014D2  11F8013B          LDRB.W  R3, [R1],#1
  080014D6  00F8013B          STRB.W  R3, [R0],#1
  080014DA  11F8013B          LDRB.W  R3, [R1],#1
  080014DE  00F8013B          STRB.W  R3, [R0],#1
  080014E2  521E              SUBS    R2, R2, #1
  080014E4  DDD1              BNE     loc_80014A2  ; XREF OUT: 0x080014A2:loc_80014A2
  080014E6  3868              LDR     R0, [R7]  ; XREF OUT: 0x20000000:dword_20000000
  080014E8  00F50060          ADD.W   R0, R0, #0x800
  080014EC  4068              LDR     R0, [R0,#4]
  080014EE  8047              BLX     R0
  080014F0  30B9              CBNZ    R0, loc_8001500  ; XREF OUT: 0x08001500:loc_8001500
  080014F2  AA20              MOVS    R0, #0xAA
  080014F4  FFF71FFE          BL      sub_8001136  ; XREF OUT: 0x08001136:sub_8001136
  080014F8  0AE0              B       loc_8001510  ; XREF OUT: 0x08001510:loc_8001510
loc_80014FA:
  ; XREF IN: 0x0800148E(Code_Near_Jump)
  080014FA  08F10108          ADD.W   R8, R8, #1
  080014FE  31E7              B       loc_8001364  ; XREF OUT: 0x08001364:loc_8001364
loc_8001500:
  ; XREF IN: 0x080014F0(Code_Near_Jump)
  08001500  FF20              MOVS    R0, #0xFF
  08001502  FFF718FE          BL      sub_8001136  ; XREF OUT: 0x08001136:sub_8001136
  08001506  FFF724FE          BL      sub_8001152  ; XREF OUT: 0x08001152:sub_8001152
loc_8001510:
  ; XREF IN: 0x0800138C(Code_Near_Jump), 0x0800139C(Code_Near_Jump), 0x080014F8(Code_Near_Jump)
  08001510  9DF80000          LDRB.W  R0, [SP,#0x30+var_30]
  08001514  03B0              ADD     SP, SP, #0xC
  08001516  BDE8F08F          POP.W   {R4-R11,PC}
