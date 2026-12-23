; ============================================================================
; Function: sub_8002192
; Address:  0x08002192 - 0x080022AE (size=284 bytes, chunks=1)
; Callers (2):
;   <- 0x080325E2 (sub_80325A0) [Code_Near_Call]
;   <- 0x08032604 (sub_80325A0) [Code_Near_Call]
; Callees (6):
;   -> 0x08002374 (sub_8002374) [Code_Near_Jump]
;   -> 0x08002382 (sub_8002382) [Code_Near_Jump]
;   -> 0x080023B0 (sub_80023B0) [Code_Near_Call]
;   -> 0x08002358 (sub_8002358) [Code_Near_Jump]
;   -> 0x08002454 (sub_8002454) [Code_Near_Call]
;   -> 0x08002366 (sub_8002366) [Code_Near_Jump]
; ============================================================================

sub_8002192:
  ; XREF IN: 0x080325E2(Code_Near_Call), 0x08032604(Code_Near_Call)
  08002192  F8B5              PUSH    {R3-R7,LR}
  08002194  0446              MOV     R4, R0
  08002196  0D46              MOV     R5, R1
  08002198  6988              LDRH    R1, [R5,#2]
  0800219A  AA88              LDRH    R2, [R5,#4]
  0800219C  2B89              LDRH    R3, [R5,#8]
  0800219E  2E88              LDRH    R6, [R5]
  080021A0  06B9              CBNZ    R6, loc_80021A4  ; XREF OUT: 0x080021A4:loc_80021A4
  080021A2  76E0              B       loc_8002292  ; XREF OUT: 0x08002292:loc_8002292
loc_80021A4:
  ; XREF IN: 0x080021A0(Code_Near_Jump)
  080021A4  042E              CMP     R6, #4
  080021A6  00D1              BNE     loc_80021AA  ; XREF OUT: 0x080021AA:loc_80021AA
  080021A8  7AE0              B       loc_80022A0  ; XREF OUT: 0x080022A0:loc_80022A0
loc_80021AA:
  ; XREF IN: 0x080021A6(Code_Near_Jump)
  080021AA  DFF86802          LDR.W   R0, =unk_40012C00  ; XREF OUT: 0x08002414:off_8002414, 0x40012C00:unk_40012C00
  080021AE  082E              CMP     R6, #8
  080021B0  268C              LDRH    R6, [R4,#0x20]
  080021B2  37D1              BNE     loc_8002224  ; XREF OUT: 0x08002224:loc_8002224
  080021B4  4FF6FF67          MOVW    R7, #0xFEFF
  080021B8  3E40              ANDS    R6, R7
  080021BA  2684              STRH    R6, [R4,#0x20]
  080021BC  B4F81CC0          LDRH.W  R12, [R4,#0x1C]
  080021C0  268C              LDRH    R6, [R4,#0x20]
  080021C2  4FF60C7E          MOVW    LR, #0xFF0C
  080021C6  0EEA0C0C          AND.W   R12, LR, R12
  080021CA  42EA0C02          ORR.W   R2, R2, R12
  080021CE  42EA0312          ORR.W   R2, R2, R3,LSL#4
  080021D2  8442              CMP     R4, R0
  080021D4  1CBF              ITT NE
  080021D6  DFF85402          LDRNE.W R0, =unk_40013400  ; XREF OUT: 0x0800242C:off_800242C, 0x40013400:unk_40013400
  080021DA  8442              CMPNE   R4, R0
  080021DC  13D0              BEQ     loc_8002206  ; XREF OUT: 0x08002206:loc_8002206
  080021DE  B4F1804F          CMP.W   R4, #0x40000000
  080021E2  1CBF              ITT NE
  080021E4  DFF83002          LDRNE.W R0, =TIM3_CR1  ; XREF OUT: 0x08002418:off_8002418, 0x40000400:TIM3_CR1
  080021E8  8442              CMPNE   R4, R0
  080021EA  0CD0              BEQ     loc_8002206  ; XREF OUT: 0x08002206:loc_8002206
  080021EC  DFF82C02          LDR.W   R0, =TIM4_CR1  ; XREF OUT: 0x0800241C:off_800241C, 0x40000800:TIM4_CR1
  080021F0  8442              CMP     R4, R0
  080021F2  1CBF              ITT NE
  080021F4  DFF82802          LDRNE.W R0, =TIM5_CR1  ; XREF OUT: 0x08002420:off_8002420, 0x40000C00:TIM5_CR1
  080021F8  8442              CMPNE   R4, R0
  080021FA  1EBF              ITTT NE
  080021FC  4FF2FF50          MOVWNE  R0, #0xF5FF
  08002200  3040              ANDNE   R0, R6
  08002202  0843              ORRNE   R0, R1
  08002204  04D1              BNE     loc_8002210  ; XREF OUT: 0x08002210:loc_8002210
loc_8002206:
  ; XREF IN: 0x080021DC(Code_Near_Jump), 0x080021EA(Code_Near_Jump)
  08002206  4FF6FF50          MOVW    R0, #0xFDFF
  0800220A  3040              ANDS    R0, R6
  0800220C  50EA0120          ORRS.W  R0, R0, R1,LSL#8
loc_8002210:
  ; XREF IN: 0x08002204(Code_Near_Jump)
  08002210  4FF48071          MOV.W   R1, #0x100
  08002214  0843              ORRS    R0, R1
  08002216  A283              STRH    R2, [R4,#0x1C]
  08002218  2084              STRH    R0, [R4,#0x20]
  0800221A  E988              LDRH    R1, [R5,#6]
  0800221C  2046              MOV     R0, R4
  0800221E  BDE8F440          POP.W   {R2,R4-R7,LR}
  08002222  A7E0              B       sub_8002374  ; XREF OUT: 0x08002374:sub_8002374
loc_8002224:
  ; XREF IN: 0x080021B2(Code_Near_Jump)
  08002224  4EF6FF77          MOVW    R7, #0xEFFF
  08002228  3E40              ANDS    R6, R7
  0800222A  2684              STRH    R6, [R4,#0x20]
  0800222C  B4F81CC0          LDRH.W  R12, [R4,#0x1C]
  08002230  268C              LDRH    R6, [R4,#0x20]
  08002232  40F6FF4E          MOVW    LR, #0xCFF
  08002236  0EEA0C0C          AND.W   R12, LR, R12
  0800223A  4CEA0222          ORR.W   R2, R12, R2,LSL#8
  0800223E  42EA0332          ORR.W   R2, R2, R3,LSL#12
  08002242  8442              CMP     R4, R0
  08002244  1CBF              ITT NE
  08002246  DFF8E401          LDRNE.W R0, =unk_40013400  ; XREF OUT: 0x0800242C:off_800242C, 0x40013400:unk_40013400
  0800224A  8442              CMPNE   R4, R0
  0800224C  13D0              BEQ     loc_8002276  ; XREF OUT: 0x08002276:loc_8002276
  0800224E  B4F1804F          CMP.W   R4, #0x40000000
  08002252  1CBF              ITT NE
  08002254  DFF8C001          LDRNE.W R0, =TIM3_CR1  ; XREF OUT: 0x08002418:off_8002418, 0x40000400:TIM3_CR1
  08002258  8442              CMPNE   R4, R0
  0800225A  0CD0              BEQ     loc_8002276  ; XREF OUT: 0x08002276:loc_8002276
  0800225C  DFF8BC01          LDR.W   R0, =TIM4_CR1  ; XREF OUT: 0x0800241C:off_800241C, 0x40000800:TIM4_CR1
  08002260  8442              CMP     R4, R0
  08002262  1CBF              ITT NE
  08002264  DFF8B801          LDRNE.W R0, =TIM5_CR1  ; XREF OUT: 0x08002420:off_8002420, 0x40000C00:TIM5_CR1
  08002268  8442              CMPNE   R4, R0
  0800226A  1EBF              ITTT NE
  0800226C  47F6FF50          MOVWNE  R0, #0x7DFF
  08002270  3040              ANDNE   R0, R6
  08002272  0843              ORRNE   R0, R1
  08002274  04D1              BNE     loc_8002280  ; XREF OUT: 0x08002280:loc_8002280
loc_8002276:
  ; XREF IN: 0x0800224C(Code_Near_Jump), 0x0800225A(Code_Near_Jump)
  08002276  4DF6FF70          MOVW    R0, #0xDFFF
  0800227A  3040              ANDS    R0, R6
  0800227C  50EA0130          ORRS.W  R0, R0, R1,LSL#12
loc_8002280:
  ; XREF IN: 0x08002274(Code_Near_Jump)
  08002280  40F48050          ORR.W   R0, R0, #0x1000
  08002284  A283              STRH    R2, [R4,#0x1C]
  08002286  2084              STRH    R0, [R4,#0x20]
  08002288  E988              LDRH    R1, [R5,#6]
  0800228A  2046              MOV     R0, R4
  0800228C  BDE8F440          POP.W   {R2,R4-R7,LR}
  08002290  77E0              B       sub_8002382  ; XREF OUT: 0x08002382:sub_8002382
loc_8002292:
  ; XREF IN: 0x080021A2(Code_Near_Jump)
  08002292  00F08DF8          BL      sub_80023B0  ; XREF OUT: 0x080023B0:sub_80023B0
  08002296  E988              LDRH    R1, [R5,#6]
  08002298  2046              MOV     R0, R4
  0800229A  BDE8F440          POP.W   {R2,R4-R7,LR}
  0800229E  5BE0              B       sub_8002358  ; XREF OUT: 0x08002358:sub_8002358
loc_80022A0:
  ; XREF IN: 0x080021A8(Code_Near_Jump)
  080022A0  00F0D8F8          BL      sub_8002454  ; XREF OUT: 0x08002454:sub_8002454
  080022A4  E988              LDRH    R1, [R5,#6]
  080022A6  2046              MOV     R0, R4
  080022A8  BDE8F440          POP.W   {R2,R4-R7,LR}
  080022AC  5BE0              B       sub_8002366  ; XREF OUT: 0x08002366:sub_8002366
