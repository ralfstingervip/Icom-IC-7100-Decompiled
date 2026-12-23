; ============================================================================
; Function: sub_8005416
; Address:  0x08005416 - 0x08005496 (size=128 bytes, chunks=1)
; Callers (2):
;   <- 0x0803E53E (sub_803E4F4) [Code_Near_Call]
;   <- 0x0803E568 (sub_803E4F4) [Code_Near_Call]
; Callees (5):
;   -> 0x08005540 (sub_8005540) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x08030528 (sub_8030528) [Code_Near_Call]
;   -> 0x0802FD98 (sub_802FD98) [Code_Near_Call]
;   -> 0x0800553A (sub_8005496) [Code_Near_Jump]
; ============================================================================

sub_8005416:
  ; XREF IN: 0x0803E53E(Code_Near_Call), 0x0803E568(Code_Near_Call)
  08005416  2DE9FE4F          PUSH.W  {R1-R11,LR}
  0800541A  8046              MOV     R8, R0
  0800541C  8946              MOV     R9, R1
  0800541E  1546              MOV     R5, R2
  08005420  0C9C              LDR     R4, [SP,#0x30+arg_0]
  08005422  DDF834A0          LDR.W   R10, [SP,#0x30+arg_4]
  08005426  0E9E              LDR     R6, [SP,#0x30+arg_8]
  08005428  0F9F              LDR     R7, [SP,#0x30+arg_C]
  0800542A  DFF874B1          LDR.W   R11, =unk_20001DDC  ; XREF OUT: 0x080055A0:off_80055A0, 0x20001DDC:unk_20001DDC
  0800542E  1BF81A00          LDRB.W  R0, [R11,R10,LSL#1]
  08005432  FF28              CMP     R0, #0xFF
  08005434  04D1              BNE     loc_8005440  ; XREF OUT: 0x08005440:loc_8005440
  08005436  4046              MOV     R0, R8
  08005438  00F082F8          BL      sub_8005540  ; XREF OUT: 0x08005540:sub_8005540
  0800543C  0BF81A00          STRB.W  R0, [R11,R10,LSL#1]
loc_8005440:
  ; XREF IN: 0x08005434(Code_Near_Jump)
  08005440  B8F1060F          CMP.W   R8, #6
  08005444  2946              MOV     R1, R5
  08005446  4846              MOV     R0, R9
  08005448  02D0              BEQ     loc_8005450  ; XREF OUT: 0x08005450:loc_8005450
  0800544A  2AF06DFC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0800544E  01E0              B       loc_8005454  ; XREF OUT: 0x08005454:loc_8005454
loc_8005450:
  ; XREF IN: 0x08005448(Code_Near_Jump)
  08005450  2BF06AF8          BL      sub_8030528  ; XREF OUT: 0x08030528:sub_8030528
loc_8005454:
  ; XREF IN: 0x0800544E(Code_Near_Jump)
  08005454  002C              CMP     R4, #0
  08005456  14BF              ITE NE
  08005458  631E              SUBNE   R3, R4, #1
  0800545A  0023              MOVEQ   R3, #0
  0800545C  0BEB4A05          ADD.W   R5, R11, R10,LSL#1
  08005460  6978              LDRB    R1, [R5,#1]
  08005462  71B1              CBZ     R1, loc_8005482  ; XREF OUT: 0x08005482:loc_8005482
  08005464  0021              MOVS    R1, #0
  08005466  0191              STR     R1, [SP,#0x30+var_2C]
  08005468  0091              STR     R1, [SP,#0x30+var_30]
  0800546A  DBB2              UXTB    R3, R3
  0800546C  0246              MOV     R2, R0
  0800546E  4946              MOV     R1, R9
  08005470  4046              MOV     R0, R8
  08005472  2AF091FC          BL      sub_802FD98  ; XREF OUT: 0x0802FD98:sub_802FD98
  08005476  9DF80810          LDRB.W  R1, [SP,#0x30+var_28]
  0800547A  8142              CMP     R1, R0
  0800547C  24BF              ITT CS
  0800547E  0020              MOVCS   R0, #0
  08005480  6870              STRBCS  R0, [R5,#1]
loc_8005482:
  ; XREF IN: 0x08005462(Code_Near_Jump)
  08005482  1BF81A00          LDRB.W  R0, [R11,R10,LSL#1]
  08005486  8442              CMP     R4, R0
  08005488  32BF              ITEE CC
  0800548A  0120              MOVCC   R0, #1
  0800548C  0024              MOVCS   R4, #0
  0800548E  0020              MOVCS   R0, #0
  08005490  3470              STRB    R4, [R6]
  08005492  3870              STRB    R0, [R7]
  08005494  51E0              B       loc_800553A  ; XREF OUT: 0x0800553A:loc_800553A
