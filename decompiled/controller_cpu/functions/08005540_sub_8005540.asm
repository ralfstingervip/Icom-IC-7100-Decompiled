; ============================================================================
; Function: sub_8005540
; Address:  0x08005540 - 0x08005596 (size=86 bytes, chunks=1)
; Callers (6):
;   <- 0x0800506C (sub_8004FE4) [Code_Near_Call]
;   <- 0x08005438 (sub_8005416) [Code_Near_Call]
;   <- 0x080054BA (sub_8005496) [Code_Near_Call]
;   <- 0x080054EE (sub_8005496) [Code_Near_Call]
;   <- 0x080054FE (sub_8005496) [Code_Near_Call]
;   <- 0x08005512 (sub_8005496) [Code_Near_Call]
; Callees (4):
;   -> 0x080048B4 (sub_80048B4) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x08030528 (sub_8030528) [Code_Near_Call]
;   -> 0x0802FD98 (sub_802FD98) [Code_Near_Call]
; ============================================================================

sub_8005540:
  ; XREF IN: 0x0800506C(Code_Near_Call), 0x08005438(Code_Near_Call), 0x080054BA(Code_Near_Call), 0x080054EE(Code_Near_Call), 0x080054FE(Code_Near_Call), 0x08005512(Code_Near_Call)
  08005540  2DE9FC41          PUSH.W  {R2-R8,LR}
  08005544  0446              MOV     R4, R0
  08005546  8846              MOV     R8, R1
  08005548  1046              MOV     R0, R2
  0800554A  1E46              MOV     R6, R3
  0800554C  0027              MOVS    R7, #0
  0800554E  1249              LDR     R1, =unk_20001044  ; XREF OUT: 0x08005598:off_8005598, 0x20001044:unk_20001044
  08005550  497A              LDRB    R1, [R1,#(byte_2000104D - 0x20001044)]  ; XREF OUT: 0x2000104D:byte_2000104D
  08005552  0906              LSLS    R1, R1, #0x18
  08005554  05D4              BMI     loc_8005562  ; XREF OUT: 0x08005562:loc_8005562
  08005556  114D              LDR     R5, =unk_20001D90  ; XREF OUT: 0x0800559C:off_800559C, 0x20001D90:unk_20001D90
  08005558  2946              MOV     R1, R5
  0800555A  4046              MOV     R0, R8
  0800555C  FFF7AAF9          BL      sub_80048B4  ; XREF OUT: 0x080048B4:sub_80048B4
  08005560  A846              MOV     R8, R5
loc_8005562:
  ; XREF IN: 0x08005554(Code_Near_Jump)
  08005562  AEB1              CBZ     R6, loc_8005590  ; XREF OUT: 0x08005590:loc_8005590
  08005564  062C              CMP     R4, #6
  08005566  0146              MOV     R1, R0
  08005568  4046              MOV     R0, R8
  0800556A  02D0              BEQ     loc_8005572  ; XREF OUT: 0x08005572:loc_8005572
  0800556C  2AF0DCFB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08005570  01E0              B       loc_8005576  ; XREF OUT: 0x08005576:loc_8005576
loc_8005572:
  ; XREF IN: 0x0800556A(Code_Near_Jump)
  08005572  2AF0D9FF          BL      sub_8030528  ; XREF OUT: 0x08030528:sub_8030528
loc_8005576:
  ; XREF IN: 0x08005570(Code_Near_Jump)
  08005576  0546              MOV     R5, R0
  08005578  55B1              CBZ     R5, loc_8005590  ; XREF OUT: 0x08005590:loc_8005590
  0800557A  0197              STR     R7, [SP,#0x20+var_1C]
  0800557C  0097              STR     R7, [SP,#0x20+var_20]
  0800557E  0023              MOVS    R3, #0
  08005580  2A46              MOV     R2, R5
  08005582  4146              MOV     R1, R8
  08005584  2046              MOV     R0, R4
  08005586  2AF007FC          BL      sub_802FD98  ; XREF OUT: 0x0802FD98:sub_802FD98
  0800558A  8642              CMP     R6, R0
  0800558C  38BF              IT CC
  0800558E  6F1C              ADDCC   R7, R5, #1
loc_8005590:
  ; XREF IN: 0x08005562(Code_Near_Jump), 0x08005578(Code_Near_Jump)
  08005590  F8B2              UXTB    R0, R7
  08005592  BDE8F681          POP.W   {R1,R2,R4-R8,PC}
