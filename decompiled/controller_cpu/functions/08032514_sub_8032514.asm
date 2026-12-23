; ============================================================================
; Function: sub_8032514
; Address:  0x08032514 - 0x08032526 (size=18 bytes, chunks=1)
; Callers (1):
;   <- 0x080643EA (sub_80643B8) [Code_Near_Call]
; ============================================================================

sub_8032514:
  ; XREF IN: 0x080643EA(Code_Near_Call)
  08032514  1D48              LDR     R0, =byte_20001F90  ; XREF OUT: 0x0803258C:off_803258C, 0x20001F90:byte_20001F90
  08032516  0178              LDRB    R1, [R0]  ; XREF OUT: 0x20001F90:byte_20001F90
  08032518  01F0FB01          AND.W   R1, R1, #0xFB
  0803251C  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001F90:byte_20001F90
  0803251E  1C48              LDR     R0, =word_20001F10  ; XREF OUT: 0x08032590:off_8032590, 0x20001F10:word_20001F10
  08032520  0021              MOVS    R1, #0
  08032522  0172              STRB    R1, [R0,#(word_20001F18 - 0x20001F10)]  ; XREF OUT: 0x20001F18:word_20001F18
  08032524  7047              BX      LR
