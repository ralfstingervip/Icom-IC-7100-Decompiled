; ============================================================================
; Function: sub_8057A24
; Address:  0x08057A24 - 0x08057A7A (size=86 bytes, chunks=1)
; Callees (3):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A8E2 (sub_803A8E2) [Code_Near_Call]
;   -> 0x0803C10E (sub_803C10E) [Code_Near_Call]
; ============================================================================

sub_8057A24:
  ; XREF IN: 0x0804084C(Data_Offset)
  08057A24  10B5              PUSH    {R4,LR}
  08057A26  84B0              SUB     SP, SP, #0x10
  08057A28  0020              MOVS    R0, #0
  08057A2A  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  08057A2E  6720              MOVS    R0, #0x67 ; 'g'
  08057A30  8DF80100          STRB.W  R0, [SP,#0x18+var_17]
  08057A34  C820              MOVS    R0, #0xC8
  08057A36  8DF80200          STRB.W  R0, [SP,#0x18+var_16]
  08057A3A  0820              MOVS    R0, #8
  08057A3C  8DF80300          STRB.W  R0, [SP,#0x18+var_15]
  08057A40  0220              MOVS    R0, #2
  08057A42  8DF80400          STRB.W  R0, [SP,#0x18+var_14]
  08057A46  DFF8404D          LDR.W   R4, =unk_200010E2  ; XREF OUT: 0x08058788:off_8058788, 0x200010E2:unk_200010E2
  08057A4A  1421              MOVS    R1, #0x14
  08057A4C  2046              MOV     R0, R4
  08057A4E  D8F76BF9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08057A52  8DF80C00          STRB.W  R0, [SP,#0x18+var_C]
  08057A56  0294              STR     R4, [SP,#0x18+var_10]
  08057A58  0120              MOVS    R0, #1
  08057A5A  8DF80D00          STRB.W  R0, [SP,#0x18+var_B]
  08057A5E  0020              MOVS    R0, #0
  08057A60  8DF80E00          STRB.W  R0, [SP,#0x18+var_A]
  08057A64  2CB1              CBZ     R4, loc_8057A72  ; XREF OUT: 0x08057A72:loc_8057A72
  08057A66  0023              MOVS    R3, #0
  08057A68  0322              MOVS    R2, #3
  08057A6A  01A9              ADD     R1, SP, #0x18+var_14
  08057A6C  00A8              ADD     R0, SP, #0x18+var_18
  08057A6E  E2F738FF          BL      sub_803A8E2  ; XREF OUT: 0x0803A8E2:sub_803A8E2
loc_8057A72:
  ; XREF IN: 0x08057A64(Code_Near_Jump)
  08057A72  E4F74CFB          BL      sub_803C10E  ; XREF OUT: 0x0803C10E:sub_803C10E
  08057A76  04B0              ADD     SP, SP, #0x10
  08057A78  10BD              POP     {R4,PC}
