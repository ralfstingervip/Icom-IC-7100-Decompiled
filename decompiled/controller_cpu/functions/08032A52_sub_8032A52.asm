; ============================================================================
; Function: sub_8032A52
; Address:  0x08032A52 - 0x08032A94 (size=66 bytes, chunks=1)
; Callers (1):
;   <- 0x08032A2A (sub_8032960) [Code_Near_Call]
; ============================================================================

sub_8032A52:
  ; XREF IN: 0x08032A2A(Code_Near_Call)
  08032A52  4921              MOVS    R1, #0x49 ; 'I'
  08032A54  00F8011B          STRB.W  R1, [R0],#1
  08032A58  0FF21931          ADR.W   R1, unk_8032D75  ; XREF OUT: 0x08032D75:unk_8032D75
  08032A5C  0422              MOVS    R2, #4
loc_8032A5E:
  ; XREF IN: 0x08032A90(Code_Near_Jump)
  08032A5E  11F8013B          LDRB.W  R3, [R1],#1
  08032A62  83F05503          EOR.W   R3, R3, #0x55 ; 'U'
  08032A66  00F8013B          STRB.W  R3, [R0],#1
  08032A6A  11F8013B          LDRB.W  R3, [R1],#1
  08032A6E  83F05503          EOR.W   R3, R3, #0x55 ; 'U'
  08032A72  00F8013B          STRB.W  R3, [R0],#1
  08032A76  11F8013B          LDRB.W  R3, [R1],#1
  08032A7A  83F05503          EOR.W   R3, R3, #0x55 ; 'U'
  08032A7E  00F8013B          STRB.W  R3, [R0],#1
  08032A82  11F8013B          LDRB.W  R3, [R1],#1
  08032A86  83F05503          EOR.W   R3, R3, #0x55 ; 'U'
  08032A8A  00F8013B          STRB.W  R3, [R0],#1
  08032A8E  521E              SUBS    R2, R2, #1
  08032A90  E5D1              BNE     loc_8032A5E  ; XREF OUT: 0x08032A5E:loc_8032A5E
  08032A92  7047              BX      LR
