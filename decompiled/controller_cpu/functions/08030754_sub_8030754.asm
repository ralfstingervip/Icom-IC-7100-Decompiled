; ============================================================================
; Function: sub_8030754
; Address:  0x08030754 - 0x080307C8 (size=116 bytes, chunks=1)
; Callers (14):
;   <- 0x0802EFDE (sub_802EF6C) [Code_Near_Call]
;   <- 0x08030B8A (sub_8030ABA) [Code_Near_Call]
;   <- 0x08030BB0 (sub_8030ABA) [Code_Near_Call]
;   <- 0x08030BC8 (sub_8030ABA) [Code_Near_Call]
;   <- 0x08030BF6 (sub_8030ABA) [Code_Near_Call]
;   <- 0x08030C18 (sub_8030ABA) [Code_Near_Call]
;   <- 0x08030C30 (sub_8030ABA) [Code_Near_Call]
;   <- 0x08030CBC (sub_8030ABA) [Code_Near_Call]
;   <- 0x08030CE4 (sub_8030ABA) [Code_Near_Call]
;   <- 0x08030CFC (sub_8030ABA) [Code_Near_Call]
;   <- 0x08030D58 (sub_8030ABA) [Code_Near_Call]
;   <- 0x08030D7C (sub_8030ABA) [Code_Near_Call]
;   <- 0x08030D94 (sub_8030ABA) [Code_Near_Call]
;   <- 0x08031500 (sub_80314EE) [Code_Near_Call]
; ============================================================================

sub_8030754:
  ; XREF IN: 0x0802EFDE(Code_Near_Call), 0x08030B8A(Code_Near_Call), 0x08030BB0(Code_Near_Call), 0x08030BC8(Code_Near_Call), 0x08030BF6(Code_Near_Call), 0x08030C18(Code_Near_Call), 0x08030C30(Code_Near_Call), 0x08030CBC(Code_Near_Call), ... (+6)
  08030754  F0B4              PUSH    {R4-R7}
  08030756  049C              LDR     R4, [SP,#0x10+arg_0]
  08030758  059D              LDR     R5, [SP,#0x10+arg_4]
  0803075A  1E46              MOV     R6, R3
loc_803075C:
  ; XREF IN: 0x08030768(Code_Near_Jump)
  0803075C  0F88              LDRH    R7, [R1]
  0803075E  B842              CMP     R0, R7
  08030760  04D3              BCC     loc_803076C  ; XREF OUT: 0x0803076C:loc_803076C
  08030762  891C              ADDS    R1, R1, #2
  08030764  921C              ADDS    R2, R2, #2
  08030766  761E              SUBS    R6, R6, #1
  08030768  F8D1              BNE     loc_803075C  ; XREF OUT: 0x0803075C:loc_803075C
  0803076A  00E0              B       loc_803076E  ; XREF OUT: 0x0803076E:loc_803076E
loc_803076C:
  ; XREF IN: 0x08030760(Code_Near_Jump)
  0803076C  16B9              CBNZ    R6, loc_8030774  ; XREF OUT: 0x08030774:loc_8030774
loc_803076E:
  ; XREF IN: 0x0803076A(Code_Near_Jump)
  0803076E  891E              SUBS    R1, R1, #2
  08030770  921E              SUBS    R2, R2, #2
  08030772  15B9              CBNZ    R5, loc_803077A  ; XREF OUT: 0x0803077A:loc_803077A
loc_8030774:
  ; XREF IN: 0x0803076C(Code_Near_Jump)
  08030774  9E42              CMP     R6, R3
  08030776  04D1              BNE     loc_8030782  ; XREF OUT: 0x08030782:loc_8030782
  08030778  0CB1              CBZ     R4, loc_803077E  ; XREF OUT: 0x0803077E:loc_803077E
loc_803077A:
  ; XREF IN: 0x08030772(Code_Near_Jump)
  0803077A  1088              LDRH    R0, [R2]
  0803077C  22E0              B       loc_80307C4  ; XREF OUT: 0x080307C4:loc_80307C4
loc_803077E:
  ; XREF IN: 0x08030778(Code_Near_Jump)
  0803077E  891C              ADDS    R1, R1, #2
  08030780  921C              ADDS    R2, R2, #2
loc_8030782:
  ; XREF IN: 0x08030776(Code_Near_Jump)
  08030782  31F8023C          LDRH.W  R3, [R1,#-2]
  08030786  0988              LDRH    R1, [R1]
  08030788  C91A              SUBS    R1, R1, R3
  0803078A  89B2              UXTH    R1, R1
  0803078C  32F8024C          LDRH.W  R4, [R2,#-2]
  08030790  1288              LDRH    R2, [R2]
  08030792  121B              SUBS    R2, R2, R4
  08030794  9842              CMP     R0, R3
  08030796  03DA              BGE     loc_80307A0  ; XREF OUT: 0x080307A0:loc_80307A0
loc_8030798:
  ; XREF IN: 0x0803079E(Code_Near_Jump)
  08030798  5B1A              SUBS    R3, R3, R1
  0803079A  A41A              SUBS    R4, R4, R2
  0803079C  9842              CMP     R0, R3
  0803079E  FBDB              BLT     loc_8030798  ; XREF OUT: 0x08030798:loc_8030798
loc_80307A0:
  ; XREF IN: 0x08030796(Code_Near_Jump)
  080307A0  C01A              SUBS    R0, R0, R3
  080307A2  80B2              UXTH    R0, R0
  080307A4  002A              CMP     R2, #0
  080307A6  05D4              BMI     loc_80307B4  ; XREF OUT: 0x080307B4:loc_80307B4
  080307A8  92B2              UXTH    R2, R2
  080307AA  5043              MULS    R0, R2
  080307AC  B0FBF1F0          UDIV.W  R0, R0, R1
  080307B0  0019              ADDS    R0, R0, R4
  080307B2  05E0              B       loc_80307C0  ; XREF OUT: 0x080307C0:loc_80307C0
loc_80307B4:
  ; XREF IN: 0x080307A6(Code_Near_Jump)
  080307B4  5242              NEGS    R2, R2
  080307B6  92B2              UXTH    R2, R2
  080307B8  5043              MULS    R0, R2
  080307BA  B0FBF1F0          UDIV.W  R0, R0, R1
  080307BE  201A              SUBS    R0, R4, R0
loc_80307C0:
  ; XREF IN: 0x080307B2(Code_Near_Jump)
  080307C0  80F31000          USAT.W  R0, #0x10, R0
loc_80307C4:
  ; XREF IN: 0x0803077C(Code_Near_Jump)
  080307C4  F0BC              POP     {R4-R7}
  080307C6  7047              BX      LR
