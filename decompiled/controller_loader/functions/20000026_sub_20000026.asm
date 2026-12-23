; ============================================================================
; Function: sub_20000026
; Address:  0x20000026 - 0x20000042 (size=28 bytes, chunks=1)
; Callers (16):
;   <- 0x20000046 (sub_20000042) [Code_Near_Call]
;   <- 0x2000004C (sub_20000042) [Code_Near_Call]
;   <- 0x20000052 (sub_20000042) [Code_Near_Call]
;   <- 0x20000058 (sub_20000042) [Code_Near_Call]
;   <- 0x2000005E (sub_20000042) [Code_Near_Call]
;   <- 0x200001AE (sub_20000168) [Code_Near_Call]
;   <- 0x200001E0 (sub_20000168) [Code_Near_Call]
;   <- 0x200001E6 (sub_20000168) [Code_Near_Call]
;   <- 0x200001EC (sub_20000168) [Code_Near_Call]
;   <- 0x200001F2 (sub_20000168) [Code_Near_Call]
;   <- 0x200001F8 (sub_20000168) [Code_Near_Call]
;   <- 0x20000218 (sub_20000168) [Code_Near_Call]
;   <- 0x2000021E (sub_20000168) [Code_Near_Call]
;   <- 0x20000224 (sub_20000168) [Code_Near_Call]
;   <- 0x2000022A (sub_20000168) [Code_Near_Call]
;   <- 0x20000238 (sub_20000168) [Code_Near_Jump]
; Callees (1):
;   -> 0x2000000C (sub_2000000C) [Code_Near_Call]
; ============================================================================

sub_20000026:
  ; XREF IN: 0x20000046(Code_Near_Call), 0x2000004C(Code_Near_Call), 0x20000052(Code_Near_Call), 0x20000058(Code_Near_Call), 0x2000005E(Code_Near_Call), 0x200001AE(Code_Near_Call), 0x200001E0(Code_Near_Call), 0x200001E6(Code_Near_Call), ... (+8)
  20000026  10B5              PUSH    {R4,LR}
  20000028  A34C              LDR     R4, =USART3_CR1  ; XREF OUT: 0x200002B8:off_200002B8, 0x4000480C:USART3_CR1
  2000002A  2188              LDRH    R1, [R4]  ; XREF OUT: 0x4000480C:USART3_CR1
  2000002C  4FF6FB72          MOVW    R2, #0xFFFB
  20000030  1140              ANDS    R1, R2
  20000032  2180              STRH    R1, [R4]  ; XREF OUT: 0x4000480C:USART3_CR1
  20000034  FFF7EAFF          BL      sub_2000000C  ; XREF OUT: 0x2000000C:sub_2000000C
  20000038  2088              LDRH    R0, [R4]  ; XREF OUT: 0x4000480C:USART3_CR1
  2000003A  40F00400          ORR.W   R0, R0, #4
  2000003E  2080              STRH    R0, [R4]  ; XREF OUT: 0x4000480C:USART3_CR1
  20000040  10BD              POP     {R4,PC}
