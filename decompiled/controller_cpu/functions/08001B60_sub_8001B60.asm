; ============================================================================
; Function: sub_8001B60
; Address:  0x08001B60 - 0x08001B68 (size=12 bytes, chunks=2)
; Callers (3):
;   <- 0x08001212 (sub_8001174) [Code_Near_Call]
;   <- 0x08031162 (sub_8031154) [Code_Near_Call]
;   <- 0x08031192 (sub_8031182) [Code_Near_Call]
; ============================================================================

; --- Chunk 0x08001B60..0x08001B68 ---
sub_8001B60:
  ; XREF IN: 0x08001212(Code_Near_Call), 0x08031162(Code_Near_Call), 0x08031192(Code_Near_Call)
  08001B60  4100              LSLS    R1, R0, #1
  08001B62  0148              LDR     R0, =TIM4_CR1  ; XREF OUT: 0x08001B68:off_8001B68, 0x40000800:TIM4_CR1
  08001B64  00F0F3BB          B.W     loc_800234E  ; XREF OUT: 0x0800234E:loc_800234E
; --- Chunk 0x0800234E..0x08002352 ---
loc_800234E:
  ; XREF IN: 0x08001B64(Code_Near_Jump)
  0800234E  8187              STRH    R1, [R0,#(word_4000083C - 0x40000800)]  ; XREF OUT: 0x4000083C:word_4000083C
  08002350  7047              BX      LR
