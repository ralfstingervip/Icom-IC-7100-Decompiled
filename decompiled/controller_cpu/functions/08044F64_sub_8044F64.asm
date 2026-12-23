; ============================================================================
; Function: sub_8044F64
; Address:  0x08044F64 - 0x08045006 (size=162 bytes, chunks=1)
; Callers (1):
;   <- 0x08066B60 (sub_8066AB6) [Code_Near_Call]
; ============================================================================

sub_8044F64:
  ; XREF IN: 0x08066B60(Code_Near_Call)
  08044F64  F0B5              PUSH    {R4-R7,LR}
  08044F66  3E48              LDR     R0, =byte_20001FB2  ; XREF OUT: 0x08045060:off_8045060, 0x20001FB2:byte_20001FB2
  08044F68  0078              LDRB    R0, [R0]  ; XREF OUT: 0x20001FB2:byte_20001FB2
  08044F6A  0028              CMP     R0, #0
  08044F6C  14BF              ITE NE
  08044F6E  7D26              MOVNE   R6, #0x7D ; '}'
  08044F70  3E26              MOVEQ   R6, #0x3E ; '>'
  08044F72  0027              MOVS    R7, #0
  08044F74  3B48              LDR     R0, =byte_20001FB3  ; XREF OUT: 0x08045064:off_8045064, 0x20001FB3:byte_20001FB3
  08044F76  0178              LDRB    R1, [R0]  ; XREF OUT: 0x20001FB3:byte_20001FB3
  08044F78  3E4A              LDR     R2, =unk_20001EB4  ; XREF OUT: 0x08045074:off_8045074, 0x20001EB4:unk_20001EB4
  08044F7A  374B              LDR     R3, =unk_20001EDC  ; XREF OUT: 0x08045058:off_8045058, 0x20001EDC:unk_20001EDC
  08044F7C  354C              LDR     R4, =unk_20001EC8  ; XREF OUT: 0x08045054:off_8045054, 0x20001EC8:unk_20001EC8
  08044F7E  374D              LDR     R5, =unk_20001EF0  ; XREF OUT: 0x0804505C:off_804505C, 0x20001EF0:unk_20001EF0
loc_8044F80:
  ; XREF IN: 0x08045000(Code_Near_Jump)
  08044F80  92F800C0          LDRB.W  R12, [R2]
  08044F84  B445              CMP     R12, R6
  08044F86  17D3              BCC     loc_8044FB8  ; XREF OUT: 0x08044FB8:loc_8044FB8
  08044F88  4FF0000C          MOV.W   R12, #0
  08044F8C  82F800C0          STRB.W  R12, [R2]
  08044F90  93F800C0          LDRB.W  R12, [R3]
  08044F94  BCF1000F          CMP.W   R12, #0
  08044F98  1CBF              ITT NE
  08044F9A  ACF1010C          SUBNE.W R12, R12, #1
  08044F9E  83F800C0          STRBNE.W R12, [R3]
  08044FA2  09D1              BNE     loc_8044FB8  ; XREF OUT: 0x08044FB8:loc_8044FB8
  08044FA4  94F800C0          LDRB.W  R12, [R4]
  08044FA8  95F800E0          LDRB.W  LR, [R5]
  08044FAC  F445              CMP     R12, LR
  08044FAE  03D2              BCS     loc_8044FB8  ; XREF OUT: 0x08044FB8:loc_8044FB8
  08044FB0  0CF10101          ADD.W   R1, R12, #1
  08044FB4  2170              STRB    R1, [R4]
  08044FB6  0121              MOVS    R1, #1
loc_8044FB8:
  ; XREF IN: 0x08044F86(Code_Near_Jump), 0x08044FA2(Code_Near_Jump), 0x08044FAE(Code_Near_Jump)
  08044FB8  7F1C              ADDS    R7, R7, #1
  08044FBA  92F801C0          LDRB.W  R12, [R2,#1]
  08044FBE  B646              MOV     LR, R6
  08044FC0  F445              CMP     R12, LR
  08044FC2  17D3              BCC     loc_8044FF4  ; XREF OUT: 0x08044FF4:loc_8044FF4
  08044FC4  4FF0000C          MOV.W   R12, #0
  08044FC8  82F801C0          STRB.W  R12, [R2,#1]
  08044FCC  93F801C0          LDRB.W  R12, [R3,#1]
  08044FD0  BCF1000F          CMP.W   R12, #0
  08044FD4  1CBF              ITT NE
  08044FD6  ACF1010C          SUBNE.W R12, R12, #1
  08044FDA  83F801C0          STRBNE.W R12, [R3,#1]
  08044FDE  09D1              BNE     loc_8044FF4  ; XREF OUT: 0x08044FF4:loc_8044FF4
  08044FE0  94F801C0          LDRB.W  R12, [R4,#1]
  08044FE4  95F801E0          LDRB.W  LR, [R5,#1]
  08044FE8  F445              CMP     R12, LR
  08044FEA  03D2              BCS     loc_8044FF4  ; XREF OUT: 0x08044FF4:loc_8044FF4
  08044FEC  0CF10101          ADD.W   R1, R12, #1
  08044FF0  6170              STRB    R1, [R4,#1]
  08044FF2  0121              MOVS    R1, #1
loc_8044FF4:
  ; XREF IN: 0x08044FC2(Code_Near_Jump), 0x08044FDE(Code_Near_Jump), 0x08044FEA(Code_Near_Jump)
  08044FF4  7F1C              ADDS    R7, R7, #1
  08044FF6  AD1C              ADDS    R5, R5, #2
  08044FF8  A41C              ADDS    R4, R4, #2
  08044FFA  9B1C              ADDS    R3, R3, #2
  08044FFC  921C              ADDS    R2, R2, #2
  08044FFE  142F              CMP     R7, #0x14
  08045000  BEDB              BLT     loc_8044F80  ; XREF OUT: 0x08044F80:loc_8044F80
  08045002  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001FB3:byte_20001FB3
  08045004  F0BD              POP     {R4-R7,PC}
