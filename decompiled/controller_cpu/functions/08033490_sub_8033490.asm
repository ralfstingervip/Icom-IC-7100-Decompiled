; ============================================================================
; Function: sub_8033490
; Address:  0x08033490 - 0x080334FA (size=106 bytes, chunks=1)
; Callers (3):
;   <- 0x080331DC (sub_8033114) [Code_Near_Call]
;   <- 0x080335E2 (sub_8033536) [Code_Near_Call]
;   <- 0x08066D0E (sub_8066C8C) [Code_Near_Call]
; Callees (2):
;   -> 0x080334FA (sub_80334FA) [Code_Near_Call]
;   -> 0x0803346C (sub_803346C) [Code_Near_Jump]
; ============================================================================

sub_8033490:
  ; XREF IN: 0x080331DC(Code_Near_Call), 0x080335E2(Code_Near_Call), 0x08066D0E(Code_Near_Call)
  08033490  F8B5              PUSH    {R3-R7,LR}
  08033492  5468              LDR     R4, [R2,#4]
  08033494  1B19              ADDS    R3, R3, R4
  08033496  1568              LDR     R5, [R2]
  08033498  A342              CMP     R3, R4
  0803349A  38BF              IT CC
  0803349C  6D1C              ADDCC   R5, R5, #1
  0803349E  EC07              LSLS    R4, R5, #0x1F
  080334A0  4CBF              ITE MI
  080334A2  0826              MOVMI   R6, #8
  080334A4  0026              MOVPL   R6, #0
  080334A6  0B60              STR     R3, [R1]
  080334A8  8C79              LDRB    R4, [R1,#6]
  080334AA  3443              ORRS    R4, R6
  080334AC  8C71              STRB    R4, [R1,#6]
  080334AE  6E4F              LDR     R7, =off_8066FA4  ; XREF OUT: 0x08033668:off_8033668, 0x08066FA4:off_8066FA4
  080334B0  3C69              LDR     R4, [R7,#(off_8066FB4 - 0x8066FA4)]; byte_20013464  ; XREF OUT: 0x08066FB4:off_8066FB4, 0x20013464:byte_20013464
  080334B2  2478              LDRB    R4, [R4]  ; XREF OUT: 0x20013464:byte_20013464
  080334B4  1268              LDR     R2, [R2]
  080334B6  9542              CMP     R5, R2
  080334B8  12D1              BNE     loc_80334E0  ; XREF OUT: 0x080334E0:loc_80334E0
  080334BA  0025              MOVS    R5, #0
  080334BC  01E0              B       loc_80334C2  ; XREF OUT: 0x080334C2:loc_80334C2
loc_80334BE:
  ; XREF IN: 0x080334D0(Code_Near_Jump)
  080334BE  2546              MOV     R5, R4
  080334C0  1479              LDRB    R4, [R2,#4]
loc_80334C2:
  ; XREF IN: 0x080334BC(Code_Near_Jump)
  080334C2  34B1              CBZ     R4, loc_80334D2  ; XREF OUT: 0x080334D2:loc_80334D2
  080334C4  00F019F8          BL      sub_80334FA  ; XREF OUT: 0x080334FA:sub_80334FA
  080334C8  03D1              BNE     loc_80334D2  ; XREF OUT: 0x080334D2:loc_80334D2
  080334CA  D2F800C0          LDR.W   R12, [R2]
  080334CE  6345              CMP     R3, R12
  080334D0  F5D2              BCS     loc_80334BE  ; XREF OUT: 0x080334BE:loc_80334BE
loc_80334D2:
  ; XREF IN: 0x080334C2(Code_Near_Jump), 0x080334C8(Code_Near_Jump), 0x080334E4(Code_Near_Jump), 0x080334F2(Code_Near_Jump)
  080334D2  0B46              MOV     R3, R1
  080334D4  2246              MOV     R2, R4
  080334D6  2946              MOV     R1, R5
  080334D8  01B0              ADD     SP, SP, #4
  080334DA  BDE8F040          POP.W   {R4-R7,LR}
  080334DE  C5E7              B       sub_803346C  ; XREF OUT: 0x0803346C:sub_803346C
loc_80334E0:
  ; XREF IN: 0x080334B8(Code_Near_Jump)
  080334E0  0025              MOVS    R5, #0
loc_80334E2:
  ; XREF IN: 0x080334F8(Code_Near_Jump)
  080334E2  002C              CMP     R4, #0
  080334E4  F5D0              BEQ     loc_80334D2  ; XREF OUT: 0x080334D2:loc_80334D2
  080334E6  00F008F8          BL      sub_80334FA  ; XREF OUT: 0x080334FA:sub_80334FA
  080334EA  03D1              BNE     loc_80334F4  ; XREF OUT: 0x080334F4:loc_80334F4
  080334EC  D2F800C0          LDR.W   R12, [R2]
  080334F0  6345              CMP     R3, R12
  080334F2  EED3              BCC     loc_80334D2  ; XREF OUT: 0x080334D2:loc_80334D2
loc_80334F4:
  ; XREF IN: 0x080334EA(Code_Near_Jump)
  080334F4  2546              MOV     R5, R4
  080334F6  1479              LDRB    R4, [R2,#4]
  080334F8  F3E7              B       loc_80334E2  ; XREF OUT: 0x080334E2:loc_80334E2
