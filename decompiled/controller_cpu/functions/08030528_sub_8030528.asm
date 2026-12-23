; ============================================================================
; Function: sub_8030528
; Address:  0x08030528 - 0x08030588 (size=96 bytes, chunks=1)
; Callers (5):
;   <- 0x08005012 (sub_8004FE4) [Code_Near_Call]
;   <- 0x08005450 (sub_8005416) [Code_Near_Call]
;   <- 0x08005572 (sub_8005540) [Code_Near_Call]
;   <- 0x0802FD80 (sub_802FD28) [Code_Near_Jump]
;   <- 0x0803E3E4 (sub_803E360) [Code_Near_Call]
; Callees (2):
;   -> 0x08030664 (sub_8030664) [Code_Near_Call]
;   -> 0x080310E4 (sub_80310E4) [Code_Near_Call]
; ============================================================================

sub_8030528:
  ; XREF IN: 0x08005012(Code_Near_Call), 0x08005450(Code_Near_Call), 0x08005572(Code_Near_Call), 0x0803E3E4(Code_Near_Call)
  08030528  2DE9F04E          PUSH.W  {R4-R7,R9-R11,LR}
  0803052C  0446              MOV     R4, R0
  0803052E  0D46              MOV     R5, R1
  08030530  0026              MOVS    R6, #0
  08030532  0027              MOVS    R7, #0
  08030534  0FF2BC09          ADR.W   R9, unk_80305F4  ; XREF OUT: 0x080305F4:unk_80305F4
  08030538  DFF8C0A0          LDR.W   R10, =unk_20001044  ; XREF OUT: 0x080305FC:off_80305FC, 0x20001044:unk_20001044
  0803053C  012D              CMP     R5, #1
  0803053E  1CDB              BLT     loc_803057A  ; XREF OUT: 0x0803057A:loc_803057A
loc_8030540:
  ; XREF IN: 0x08030578(Code_Near_Jump)
  08030540  07EB040B          ADD.W   R11, R7, R4
  08030544  5846              MOV     R0, R11
  08030546  00F08DF8          BL      sub_8030664  ; XREF OUT: 0x08030664:sub_8030664
  0803054A  0128              CMP     R0, #1
  0803054C  04D0              BEQ     loc_8030558  ; XREF OUT: 0x08030558:loc_8030558
  0803054E  385D              LDRB    R0, [R7,R4]
  08030550  2028              CMP     R0, #0x20 ; ' '
  08030552  0ED0              BEQ     loc_8030572  ; XREF OUT: 0x08030572:loc_8030572
  08030554  7E1C              ADDS    R6, R7, #1
  08030556  0CE0              B       loc_8030572  ; XREF OUT: 0x08030572:loc_8030572
loc_8030558:
  ; XREF IN: 0x0803054C(Code_Near_Jump)
  08030558  9AF80900          LDRB.W  R0, [R10,#(byte_2000104D - 0x20001044)]  ; XREF OUT: 0x2000104D:byte_2000104D
  0803055C  0006              LSLS    R0, R0, #0x18
  0803055E  08D5              BPL     loc_8030572  ; XREF OUT: 0x08030572:loc_8030572
  08030560  0222              MOVS    R2, #2
  08030562  4946              MOV     R1, R9
  08030564  5846              MOV     R0, R11
  08030566  00F0BDFD          BL      sub_80310E4  ; XREF OUT: 0x080310E4:sub_80310E4
  0803056A  00B1              CBZ     R0, loc_803056E  ; XREF OUT: 0x0803056E:loc_803056E
  0803056C  BE1C              ADDS    R6, R7, #2
loc_803056E:
  ; XREF IN: 0x0803056A(Code_Near_Jump)
  0803056E  7F1C              ADDS    R7, R7, #1
  08030570  FFB2              UXTB    R7, R7
loc_8030572:
  ; XREF IN: 0x08030552(Code_Near_Jump), 0x08030556(Code_Near_Jump), 0x0803055E(Code_Near_Jump)
  08030572  7F1C              ADDS    R7, R7, #1
  08030574  FFB2              UXTB    R7, R7
  08030576  AF42              CMP     R7, R5
  08030578  E2DB              BLT     loc_8030540  ; XREF OUT: 0x08030540:loc_8030540
loc_803057A:
  ; XREF IN: 0x0803053E(Code_Near_Jump)
  0803057A  F6B2              UXTB    R6, R6
  0803057C  B542              CMP     R5, R6
  0803057E  88BF              IT HI
  08030580  3546              MOVHI   R5, R6
loc_8030582:
  ; XREF IN: 0x0802FD80(Code_Near_Jump)
  08030582  2846              MOV     R0, R5
  08030584  BDE8F08E          POP.W   {R4-R7,R9-R11,PC}
