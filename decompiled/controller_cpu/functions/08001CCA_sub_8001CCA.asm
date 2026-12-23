; ============================================================================
; Function: sub_8001CCA
; Address:  0x08001CCA - 0x08001CDC (size=18 bytes, chunks=1)
; Callers (1):
;   <- 0x08031894 (sub_8031886) [Code_Near_Call]
; ============================================================================

sub_8001CCA:
  ; XREF IN: 0x08031894(Code_Near_Call)
  08001CCA  194A              LDR     R2, =RCC_AHBENR  ; XREF OUT: 0x08001D30:off_8001D30, 0x40021014:RCC_AHBENR
  08001CCC  0029              CMP     R1, #0
  08001CCE  1168              LDR     R1, [R2]  ; XREF OUT: 0x40021014:RCC_AHBENR
  08001CD0  14BF              ITE NE
  08001CD2  0843              ORRNE   R0, R1
  08001CD4  21EA0000          BICEQ.W R0, R1, R0
  08001CD8  1060              STR     R0, [R2]  ; XREF OUT: 0x40021014:RCC_AHBENR
  08001CDA  7047              BX      LR
