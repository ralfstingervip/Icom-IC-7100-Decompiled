; ============================================================================
; Function: sub_803350C
; Address:  0x0803350C - 0x08033536 (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0x080315B6 (sub_8031584) [Code_Near_Call]
; ============================================================================

sub_803350C:
  ; XREF IN: 0x080315B6(Code_Near_Call)
  0803350C  10B5              PUSH    {R4,LR}
  0803350E  5649              LDR     R1, =off_8066FA4  ; XREF OUT: 0x08033668:off_8033668, 0x08066FA4:off_8066FA4
  08033510  4A69              LDR     R2, [R1,#(off_8066FB8 - 0x8066FA4)]; off_8066F70  ; XREF OUT: 0x08066F70:off_8066F70, 0x08066FB8:off_8066FB8
  08033512  52F82000          LDR.W   R0, [R2,R0,LSL#2]
  08033516  0379              LDRB    R3, [R0,#4]
  08033518  4479              LDRB    R4, [R0,#5]
  0803351A  002C              CMP     R4, #0
  0803351C  07BF              ITTEE EQ
  0803351E  0969              LDREQ   R1, [R1,#(off_8066FB4 - 0x8066FA4)]; byte_20013464  ; XREF OUT: 0x08066FB4:off_8066FB4, 0x20013464:byte_20013464
  08033520  0B70              STRBEQ  R3, [R1]  ; XREF OUT: 0x20013464:byte_20013464
  08033522  52F82410          LDRNE.W R1, [R2,R4,LSL#2]
  08033526  0B71              STRBNE  R3, [R1,#4]
  08033528  0179              LDRB    R1, [R0,#4]
  0803352A  19B1              CBZ     R1, locret_8033534  ; XREF OUT: 0x08033534:locret_8033534
  0803352C  52F82110          LDR.W   R1, [R2,R1,LSL#2]
  08033530  4079              LDRB    R0, [R0,#5]
  08033532  4871              STRB    R0, [R1,#5]
locret_8033534:
  ; XREF IN: 0x0803352A(Code_Near_Jump)
  08033534  10BD              POP     {R4,PC}
