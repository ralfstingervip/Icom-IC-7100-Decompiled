; ============================================================================
; Function: sub_8001C32
; Address:  0x08001C32 - 0x08001C3C (size=16 bytes, chunks=2)
; Callers (1):
;   <- 0x0803188C (sub_8031886) [Code_Near_Call]
; ============================================================================

; --- Chunk 0x08001C32..0x08001C3C ---
sub_8001C32:
  ; XREF IN: 0x0803188C(Code_Near_Call)
  08001C32  3C49              LDR     R1, =RCC_CFGR  ; XREF OUT: 0x08001D24:off_8001D24, 0x40021004:RCC_CFGR
  08001C34  0A68              LDR     R2, [R1]  ; XREF OUT: 0x40021004:RCC_CFGR
  08001C36  22F44042          BIC.W   R2, R2, #0xC000
  08001C3A  F7E7              B       loc_8001C2C  ; XREF OUT: 0x08001C2C:loc_8001C2C
; --- Chunk 0x08001C2C..0x08001C32 ---
loc_8001C2C:
  ; XREF IN: 0x08001C3A(Code_Near_Jump)
  08001C2C  1043              ORRS    R0, R2
  08001C2E  0860              STR     R0, [R1]  ; XREF OUT: 0x40021004:RCC_CFGR
  08001C30  7047              BX      LR
