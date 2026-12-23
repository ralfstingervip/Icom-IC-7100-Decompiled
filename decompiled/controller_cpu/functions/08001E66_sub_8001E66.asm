; ============================================================================
; Function: sub_8001E66
; Address:  0x08001E66 - 0x08001E8A (size=36 bytes, chunks=1)
; Callers (2):
;   <- 0x080321A0 (sub_803217C) [Code_Near_Call]
;   <- 0x080321E0 (sub_803217C) [Code_Near_Call]
; ============================================================================

sub_8001E66:
  ; XREF IN: 0x080321A0(Code_Near_Call), 0x080321E0(Code_Near_Call)
  08001E66  30B4              PUSH    {R4,R5}
  08001E68  01F00302          AND.W   R2, R1, #3
  08001E6C  9200              LSLS    R2, R2, #2
  08001E6E  21F00301          BIC.W   R1, R1, #3
  08001E72  064B              LDR     R3, =unk_40010008  ; XREF OUT: 0x08001E8C:off_8001E8C, 0x40010008:unk_40010008
  08001E74  CC58              LDR     R4, [R1,R3]
  08001E76  0F25              MOVS    R5, #0xF
  08001E78  9540              LSLS    R5, R2
  08001E7A  AC43              BICS    R4, R5
  08001E7C  CC50              STR     R4, [R1,R3]
  08001E7E  CC58              LDR     R4, [R1,R3]
  08001E80  9040              LSLS    R0, R2
  08001E82  2043              ORRS    R0, R4
  08001E84  C850              STR     R0, [R1,R3]
  08001E86  30BC              POP     {R4,R5}
  08001E88  7047              BX      LR
