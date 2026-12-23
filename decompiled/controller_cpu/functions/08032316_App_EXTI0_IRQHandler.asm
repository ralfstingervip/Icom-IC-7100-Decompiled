; ============================================================================
; Function: App_EXTI0_IRQHandler
; Address:  0x08032316 - 0x080323AC (size=150 bytes, chunks=1)
; Callees (2):
;   -> 0x08040B16 (sub_8040B16) [Code_Near_Call]
;   -> 0x08001E3E (sub_8001E3E) [Code_Near_Call]
; ============================================================================

App_EXTI0_IRQHandler:
  ; XREF IN: 0x08004058(Data_Offset)
  08032316  00B5              PUSH    {LR}
  08032318  83B0              SUB     SP, SP, #0xC
  0803231A  0120              MOVS    R0, #1
  0803231C  0EF0FBFB          BL      sub_8040B16  ; XREF OUT: 0x08040B16:sub_8040B16
  08032320  7748              LDR     R0, =GPIOD_CRL  ; XREF OUT: 0x08032500:off_8032500, 0x40011400:GPIOD_CRL
  08032322  CFF78CFD          BL      sub_8001E3E  ; XREF OUT: 0x08001E3E:sub_8001E3E
  08032326  8DF80400          STRB.W  R0, [SP,#0x10+var_C]
  0803232A  7648              LDR     R0, =byte_20001E24  ; XREF OUT: 0x08032504:off_8032504, 0x20001E24:byte_20001E24
  0803232C  C17D              LDRB    R1, [R0,#(byte_20001E3B - 0x20001E24)]  ; XREF OUT: 0x20001E3B:byte_20001E3B
  0803232E  8DF80110          STRB.W  R1, [SP,#0x10+var_10+1]
  08032332  017E              LDRB    R1, [R0,#(byte_20001E3C - 0x20001E24)]  ; XREF OUT: 0x20001E3C:byte_20001E3C
  08032334  8DF80010          STRB.W  R1, [SP,#0x10+var_10]
  08032338  9DF80410          LDRB.W  R1, [SP,#0x10+var_C]
  0803233C  01F00101          AND.W   R1, R1, #1
  08032340  9DF80420          LDRB.W  R2, [SP,#0x10+var_C]
  08032344  5208              LSRS    R2, R2, #1
  08032346  02F00102          AND.W   R2, R2, #1
  0803234A  9142              CMP     R1, R2
  0803234C  BDF80010          LDRH.W  R1, [SP,#0x10+var_10]
  08032350  14BF              ITE NE
  08032352  491C              ADDNE   R1, R1, #1
  08032354  491E              SUBEQ   R1, R1, #1
  08032356  1FE0              B       loc_8032398  ; XREF OUT: 0x08032398:loc_8032398
App_EXTI1_IRQHandler:
  ; XREF IN: 0x0800405C(Data_Offset)
  08032358  00B5              PUSH    {LR}
  0803235A  83B0              SUB     SP, SP, #0xC
  0803235C  0220              MOVS    R0, #2
  0803235E  0EF0DAFB          BL      sub_8040B16  ; XREF OUT: 0x08040B16:sub_8040B16
  08032362  6748              LDR     R0, =GPIOD_CRL  ; XREF OUT: 0x08032500:off_8032500, 0x40011400:GPIOD_CRL
  08032364  CFF76BFD          BL      sub_8001E3E  ; XREF OUT: 0x08001E3E:sub_8001E3E
  08032368  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  0803236C  6548              LDR     R0, =byte_20001E24  ; XREF OUT: 0x08032504:off_8032504, 0x20001E24:byte_20001E24
  0803236E  C17D              LDRB    R1, [R0,#(byte_20001E3B - 0x20001E24)]  ; XREF OUT: 0x20001E3B:byte_20001E3B
  08032370  8DF80110          STRB.W  R1, [SP,#0x20+var_20+1]
  08032374  017E              LDRB    R1, [R0,#(byte_20001E3C - 0x20001E24)]  ; XREF OUT: 0x20001E3C:byte_20001E3C
  08032376  8DF80010          STRB.W  R1, [SP,#0x20+var_20]
  0803237A  9DF80410          LDRB.W  R1, [SP,#0x20+var_1C]
  0803237E  4908              LSRS    R1, R1, #1
  08032380  01F00101          AND.W   R1, R1, #1
  08032384  9DF80420          LDRB.W  R2, [SP,#0x20+var_1C]
  08032388  02F00102          AND.W   R2, R2, #1
  0803238C  9142              CMP     R1, R2
  0803238E  BDF80010          LDRH.W  R1, [SP,#0x20+var_20]
  08032392  0CBF              ITE EQ
  08032394  491C              ADDEQ   R1, R1, #1
  08032396  491E              SUBNE   R1, R1, #1
loc_8032398:
  ; XREF IN: 0x08032356(Code_Near_Jump)
  08032398  ADF80010          STRH.W  R1, [SP,#0x10+var_10]
  0803239C  9DF80110          LDRB.W  R1, [SP,#0x10+var_10+1]
  080323A0  C175              STRB    R1, [R0,#(byte_20001E3B - 0x20001E24)]  ; XREF OUT: 0x20001E3B:byte_20001E3B
  080323A2  9DF80010          LDRB.W  R1, [SP,#0x10+var_10]
  080323A6  0176              STRB    R1, [R0,#(byte_20001E3C - 0x20001E24)]  ; XREF OUT: 0x20001E3C:byte_20001E3C
  080323A8  03B0              ADD     SP, SP, #0xC
  080323AA  00BD              POP     {PC}
