; ============================================================================
; Function: sub_8033646
; Address:  0x08033646 - 0x08033668 (size=34 bytes, chunks=1)
; Callers (1):
;   <- 0x08045082 (sub_8045078) [Code_Near_Call]
; ============================================================================

sub_8033646:
  ; XREF IN: 0x08045082(Code_Near_Call)
  08033646  0948              LDR     R0, =dword_20013440  ; XREF OUT: 0x0803366C:off_803366C, 0x20013440:dword_20013440
  08033648  4179              LDRB    R1, [R0,#(word_20013444+1 - 0x20013440)]  ; XREF OUT: 0x20013445
  0803364A  0029              CMP     R1, #0
  0803364C  02D1              BNE     loc_8033654  ; XREF OUT: 0x08033654:loc_8033654
  0803364E  6FF01800          MOV     R0, #0xFFFFFFE7
  08033652  7047              BX      LR
loc_8033654:
  ; XREF IN: 0x0803364C(Code_Near_Jump)
  08033654  017A              LDRB    R1, [R0,#(byte_20013448 - 0x20013440)]  ; XREF OUT: 0x20013448:byte_20013448
  08033656  FF29              CMP     R1, #0xFF
  08033658  03D0              BEQ     loc_8033662  ; XREF OUT: 0x08033662:loc_8033662
  0803365A  491C              ADDS    R1, R1, #1
  0803365C  0172              STRB    R1, [R0,#(byte_20013448 - 0x20013440)]  ; XREF OUT: 0x20013448:byte_20013448
  0803365E  0020              MOVS    R0, #0
  08033660  7047              BX      LR
loc_8033662:
  ; XREF IN: 0x08033658(Code_Near_Jump)
  08033662  6FF02A00          MOV     R0, #0xFFFFFFD5
  08033666  7047              BX      LR
