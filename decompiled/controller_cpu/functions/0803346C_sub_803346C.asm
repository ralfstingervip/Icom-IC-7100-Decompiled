; ============================================================================
; Function: sub_803346C
; Address:  0x0803346C - 0x08033490 (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0x080334DE (sub_8033490) [Code_Near_Jump]
; ============================================================================

sub_803346C:
  ; XREF IN: 0x080334DE(Code_Near_Jump)
  0803346C  30B5              PUSH    {R4,R5,LR}
  0803346E  7E4C              LDR     R4, =off_8066FA4  ; XREF OUT: 0x08033668:off_8033668, 0x08066FA4:off_8066FA4
  08033470  11B9              CBNZ    R1, loc_8033478  ; XREF OUT: 0x08033478:loc_8033478
  08033472  2569              LDR     R5, [R4,#(off_8066FB4 - 0x8066FA4)]; byte_20013464  ; XREF OUT: 0x08066FB4:off_8066FB4, 0x20013464:byte_20013464
  08033474  2870              STRB    R0, [R5]  ; XREF OUT: 0x20013464:byte_20013464
  08033476  03E0              B       loc_8033480  ; XREF OUT: 0x08033480:loc_8033480
loc_8033478:
  ; XREF IN: 0x08033470(Code_Near_Jump)
  08033478  6569              LDR     R5, [R4,#(off_8066FB8 - 0x8066FA4)]; off_8066F70  ; XREF OUT: 0x08066F70:off_8066F70, 0x08066FB8:off_8066FB8
  0803347A  55F82150          LDR.W   R5, [R5,R1,LSL#2]
  0803347E  2871              STRB    R0, [R5,#4]
loc_8033480:
  ; XREF IN: 0x08033476(Code_Near_Jump)
  08033480  5971              STRB    R1, [R3,#5]
  08033482  1A71              STRB    R2, [R3,#4]
  08033484  1AB1              CBZ     R2, locret_803348E  ; XREF OUT: 0x0803348E:locret_803348E
  08033486  6169              LDR     R1, [R4,#(off_8066FB8 - 0x8066FA4)]; off_8066F70  ; XREF OUT: 0x08066F70:off_8066F70, 0x08066FB8:off_8066FB8
  08033488  51F82210          LDR.W   R1, [R1,R2,LSL#2]
  0803348C  4871              STRB    R0, [R1,#5]
locret_803348E:
  ; XREF IN: 0x08033484(Code_Near_Jump)
  0803348E  30BD              POP     {R4,R5,PC}
