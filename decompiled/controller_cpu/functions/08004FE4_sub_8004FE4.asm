; ============================================================================
; Function: sub_8004FE4
; Address:  0x08004FE4 - 0x080050A6 (size=194 bytes, chunks=1)
; Callers (1):
;   <- 0x0803A742 (sub_803A6F0) [Code_Near_Call]
; Callees (6):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x08030528 (sub_8030528) [Code_Near_Call]
;   -> 0x080050A6 (sub_80050A6) [Code_Near_Call]
;   -> 0x0802FD98 (sub_802FD98) [Code_Near_Call]
;   -> 0x08005540 (sub_8005540) [Code_Near_Call]
;   -> 0x0802FFCC (sub_802FD98) [Code_Near_Jump]
; ============================================================================

sub_8004FE4:
  ; XREF IN: 0x0803A742(Code_Near_Call)
  08004FE4  2DE9F04F          PUSH.W  {R4-R11,LR}
  08004FE8  87B0              SUB     SP, SP, #0x1C
  08004FEA  0746              MOV     R7, R0
  08004FEC  0D46              MOV     R5, R1
  08004FEE  9146              MOV     R9, R2
  08004FF0  9A46              MOV     R10, R3
  08004FF2  109C              LDR     R4, [SP,#0x40+arg_0]
  08004FF4  129E              LDR     R6, [SP,#0x40+arg_8]
  08004FF6  DDF84C80          LDR.W   R8, [SP,#0x40+arg_C]
  08004FFA  99F80000          LDRB.W  R0, [R9]
  08004FFE  8DF81400          STRB.W  R0, [SP,#0x40+var_2C]
  08005002  7979              LDRB    R1, [R7,#5]
  08005004  3868              LDR     R0, [R7]
  08005006  3A79              LDRB    R2, [R7,#4]
  08005008  062A              CMP     R2, #6
  0800500A  02D0              BEQ     loc_8005012  ; XREF OUT: 0x08005012:loc_8005012
  0800500C  2AF08CFE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08005010  01E0              B       loc_8005016  ; XREF OUT: 0x08005016:loc_8005016
loc_8005012:
  ; XREF IN: 0x0800500A(Code_Near_Jump)
  08005012  2BF089FA          BL      sub_8030528  ; XREF OUT: 0x08030528:sub_8030528
loc_8005016:
  ; XREF IN: 0x08005010(Code_Near_Jump)
  08005016  8346              MOV     R11, R0
  08005018  CDF81080          STR.W   R8, [SP,#0x40+var_30]
  0800501C  0396              STR     R6, [SP,#0x40+var_34]
  0800501E  9DF84400          LDRB.W  R0, [SP,#0x40+arg_4]
  08005022  0290              STR     R0, [SP,#0x40+var_38]
  08005024  0194              STR     R4, [SP,#0x40+var_3C]
  08005026  CDF800A0          STR.W   R10, [SP,#0x40+var_40]
  0800502A  4B46              MOV     R3, R9
  0800502C  5A46              MOV     R2, R11
  0800502E  3968              LDR     R1, [R7]
  08005030  3879              LDRB    R0, [R7,#4]
  08005032  00F038F8          BL      sub_80050A6  ; XREF OUT: 0x080050A6:sub_80050A6
  08005036  0020              MOVS    R0, #0
  08005038  0190              STR     R0, [SP,#0x40+var_3C]
  0800503A  0090              STR     R0, [SP,#0x40+var_40]
  0800503C  2346              MOV     R3, R4
  0800503E  5A46              MOV     R2, R11
  08005040  3968              LDR     R1, [R7]
  08005042  3879              LDRB    R0, [R7,#4]
  08005044  2AF0A8FE          BL      sub_802FD98  ; XREF OUT: 0x0802FD98:sub_802FD98
  08005048  99F80010          LDRB.W  R1, [R9]
  0800504C  9DF81420          LDRB.W  R2, [SP,#0x40+var_2C]
  08005050  891A              SUBS    R1, R1, R2
  08005052  8842              CMP     R0, R1
  08005054  25D1              BNE     loc_80050A2  ; XREF OUT: 0x080050A2:loc_80050A2
  08005056  361A              SUBS    R6, R6, R0
  08005058  3879              LDRB    R0, [R7,#4]
  0800505A  0428              CMP     R0, #4
  0800505C  02BF              ITTT EQ
  0800505E  2979              LDRBEQ  R1, [R5,#4]
  08005060  0729              CMPEQ   R1, #7
  08005062  0AF1030A          ADDEQ.W R10, R10, #3
  08005066  0123              MOVS    R3, #1
  08005068  5A46              MOV     R2, R11
  0800506A  3968              LDR     R1, [R7]
  0800506C  00F068FA          BL      sub_8005540  ; XREF OUT: 0x08005540:sub_8005540
  08005070  00B1              CBZ     R0, loc_8005074  ; XREF OUT: 0x08005074:loc_8005074
  08005072  401E              SUBS    R0, R0, #1
loc_8005074:
  ; XREF IN: 0x08005070(Code_Near_Jump)
  08005074  C0B2              UXTB    R0, R0
  08005076  A042              CMP     R0, R4
  08005078  34BF              ITE CC
  0800507A  241A              SUBCC   R4, R4, R0
  0800507C  0024              MOVCS   R4, #0
  0800507E  CDF81080          STR.W   R8, [SP,#0x40+var_30]
  08005082  F6B2              UXTB    R6, R6
  08005084  0396              STR     R6, [SP,#0x40+var_34]
  08005086  9DF84400          LDRB.W  R0, [SP,#0x40+arg_4]
  0800508A  0290              STR     R0, [SP,#0x40+var_38]
  0800508C  E4B2              UXTB    R4, R4
  0800508E  0194              STR     R4, [SP,#0x40+var_3C]
  08005090  4FFA8AF0          SXTB.W  R0, R10
  08005094  0090              STR     R0, [SP,#0x40+var_40]
  08005096  4B46              MOV     R3, R9
  08005098  6A79              LDRB    R2, [R5,#5]
  0800509A  2968              LDR     R1, [R5]
  0800509C  2879              LDRB    R0, [R5,#4]
  0800509E  00F002F8          BL      sub_80050A6  ; XREF OUT: 0x080050A6:sub_80050A6
loc_80050A2:
  ; XREF IN: 0x08005054(Code_Near_Jump)
  080050A2  2AF093BF          B.W     loc_802FFCC  ; XREF OUT: 0x0802FFCC:loc_802FFCC
