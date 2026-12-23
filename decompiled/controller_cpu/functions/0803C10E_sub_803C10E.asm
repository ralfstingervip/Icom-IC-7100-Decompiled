; ============================================================================
; Function: sub_803C10E
; Address:  0x0803C10E - 0x0803C1B4 (size=166 bytes, chunks=1)
; Callers (7):
;   <- 0x08057A72 (sub_8057A24) [Code_Near_Call]
;   <- 0x08058B38 (sub_80587A8) [Code_Near_Call]
;   <- 0x08058ECA (sub_8058B68) [Code_Near_Call]
;   <- 0x08058FC8 (sub_8058ED2) [Code_Near_Call]
;   <- 0x0805994E (sub_80592D0) [Code_Near_Call]
;   <- 0x08059DCE (sub_8059BFC) [Code_Near_Call]
;   <- 0x0805A2E0 (sub_805A084) [Code_Near_Call]
; Callees (3):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803AA9A (sub_803AA9A) [Code_Near_Call]
;   -> 0x0803DEDE (sub_803DDD0) [Code_Near_Jump]
; Strings referenced (1):
;   0x0803C1EC: '34567'
; ============================================================================

sub_803C10E:
  ; XREF IN: 0x08057A72(Code_Near_Call), 0x08058B38(Code_Near_Call), 0x08058ECA(Code_Near_Call), 0x08058FC8(Code_Near_Call), 0x0805994E(Code_Near_Call), 0x08059DCE(Code_Near_Call), 0x0805A2E0(Code_Near_Call)
  0803C10E  2DE9F043          PUSH.W  {R4-R9,LR}
  0803C112  89B0              SUB     SP, SP, #0x24
  0803C114  06A8              ADD     R0, SP, #0x40+var_28
  0803C116  0FF2D401          ADR.W   R1, a34567; "34567"  ; XREF OUT: 0x0803C1EC:a34567
  0803C11A  0CC9              LDM     R1!, {R2,R3}; "34567"  ; XREF OUT: 0x0803C1EC:a34567
  0803C11C  0CC0              STM     R0!, {R2,R3}
  0803C11E  06AC              ADD     R4, SP, #0x40+var_28
  0803C120  DFF82887          LDR.W   R8, =unk_20001044  ; XREF OUT: 0x0803C84C:off_803C84C, 0x20001044:unk_20001044
  0803C124  C146              MOV     R9, R8
  0803C126  0127              MOVS    R7, #1
  0803C128  0525              MOVS    R5, #5
loc_803C12A:
  ; XREF IN: 0x0803C1AE(Code_Near_Jump)
  0803C12A  98F89700          LDRB.W  R0, [R8,#(byte_200010DB - 0x20001044)]  ; XREF OUT: 0x200010DB:byte_200010DB
  0803C12E  2178              LDRB    R1, [R4]
  0803C130  98F89820          LDRB.W  R2, [R8,#(byte_200010DC - 0x20001044)]  ; XREF OUT: 0x200010DC:byte_200010DC
  0803C134  122A              CMP     R2, #0x12
  0803C136  03D0              BEQ     loc_803C140  ; XREF OUT: 0x0803C140:loc_803C140
  0803C138  8142              CMP     R1, R0
  0803C13A  0BD1              BNE     loc_803C154  ; XREF OUT: 0x0803C154:loc_803C154
  0803C13C  2926              MOVS    R6, #0x29 ; ')'
  0803C13E  0AE0              B       loc_803C156  ; XREF OUT: 0x0803C156:loc_803C156
loc_803C140:
  ; XREF IN: 0x0803C136(Code_Near_Jump)
  0803C140  8142              CMP     R1, R0
  0803C142  1EBF              ITTT NE
  0803C144  A1F13200          SUBNE.W R0, R1, #0x32 ; '2'
  0803C148  98F8CA10          LDRBNE.W R1, [R8,#(byte_2000110E - 0x20001044)]  ; XREF OUT: 0x2000110E:byte_2000110E
  0803C14C  8842              CMPNE   R0, R1
  0803C14E  01D1              BNE     loc_803C154  ; XREF OUT: 0x0803C154:loc_803C154
  0803C150  2926              MOVS    R6, #0x29 ; ')'
  0803C152  00E0              B       loc_803C156  ; XREF OUT: 0x0803C156:loc_803C156
loc_803C154:
  ; XREF IN: 0x0803C13A(Code_Near_Jump), 0x0803C14E(Code_Near_Jump)
  0803C154  2A26              MOVS    R6, #0x2A ; '*'
loc_803C156:
  ; XREF IN: 0x0803C13E(Code_Near_Jump), 0x0803C152(Code_Near_Jump)
  0803C156  8DF80870          STRB.W  R7, [SP,#0x40+var_38]
  0803C15A  7120              MOVS    R0, #0x71 ; 'q'
  0803C15C  8DF80900          STRB.W  R0, [SP,#0x40+var_37]
  0803C160  2620              MOVS    R0, #0x26 ; '&'
  0803C162  8DF80A00          STRB.W  R0, [SP,#0x40+var_36]
  0803C166  0F20              MOVS    R0, #0xF
  0803C168  8DF80B00          STRB.W  R0, [SP,#0x40+var_35]
  0803C16C  0220              MOVS    R0, #2
  0803C16E  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  0803C172  0120              MOVS    R0, #1
  0803C174  8DF81500          STRB.W  R0, [SP,#0x40+var_2B]
  0803C178  0020              MOVS    R0, #0
  0803C17A  8DF81600          STRB.W  R0, [SP,#0x40+var_2A]
  0803C17E  0521              MOVS    R1, #5
  0803C180  09F17E00          ADD.W   R0, R9, #0x7E ; '~'
  0803C184  F3F7D0FD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803C188  8DF81400          STRB.W  R0, [SP,#0x40+var_2C]
  0803C18C  09F27E00          ADDW    R0, R9, #0x7E ; '~'
  0803C190  0490              STR     R0, [SP,#0x40+var_30]
  0803C192  0020              MOVS    R0, #0
  0803C194  0190              STR     R0, [SP,#0x40+var_3C]
  0803C196  0090              STR     R0, [SP,#0x40+var_40]
  0803C198  0023              MOVS    R3, #0
  0803C19A  03AA              ADD     R2, SP, #0x40+var_34
  0803C19C  3146              MOV     R1, R6
  0803C19E  02A8              ADD     R0, SP, #0x40+var_38
  0803C1A0  FEF77BFC          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
  0803C1A4  2837              ADDS    R7, #0x28 ; '('
  0803C1A6  09F20509          ADDW    R9, R9, #5
  0803C1AA  641C              ADDS    R4, R4, #1
  0803C1AC  6D1E              SUBS    R5, R5, #1
  0803C1AE  BCD1              BNE     loc_803C12A  ; XREF OUT: 0x0803C12A:loc_803C12A
  0803C1B0  01F095BE          B.W     loc_803DEDE  ; XREF OUT: 0x0803DEDE:loc_803DEDE
