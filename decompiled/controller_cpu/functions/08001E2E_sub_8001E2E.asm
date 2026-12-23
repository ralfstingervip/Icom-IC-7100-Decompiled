; ============================================================================
; Function: sub_8001E2E
; Address:  0x08001E2E - 0x08001E3E (size=16 bytes, chunks=1)
; Callers (8):
;   <- 0x08030AD2 (sub_8030ABA) [Code_Near_Call]
;   <- 0x08030B0E (sub_8030ABA) [Code_Near_Call]
;   <- 0x08032544 (sub_8032526) [Code_Near_Call]
;   <- 0x08064F10 (sub_8064E9C) [Code_Near_Call]
;   <- 0x08064F22 (sub_8064E9C) [Code_Near_Call]
;   <- 0x08064F36 (sub_8064E9C) [Code_Near_Call]
;   <- 0x080650B0 (sub_8064F6A) [Code_Near_Call]
;   <- 0x0806523E (sub_8064F6A) [Code_Near_Call]
; ============================================================================

sub_8001E2E:
  ; XREF IN: 0x08030AD2(Code_Near_Call), 0x08030B0E(Code_Near_Call), 0x08032544(Code_Near_Call), 0x08064F10(Code_Near_Call), 0x08064F22(Code_Near_Call), 0x08064F36(Code_Near_Call), 0x080650B0(Code_Near_Call), 0x0806523E(Code_Near_Call)
  08001E2E  0022              MOVS    R2, #0
  08001E30  8068              LDR     R0, [R0,#8]
  08001E32  80B2              UXTH    R0, R0
  08001E34  0842              TST     R0, R1
  08001E36  18BF              IT NE
  08001E38  0122              MOVNE   R2, #1
  08001E3A  1046              MOV     R0, R2
  08001E3C  7047              BX      LR
