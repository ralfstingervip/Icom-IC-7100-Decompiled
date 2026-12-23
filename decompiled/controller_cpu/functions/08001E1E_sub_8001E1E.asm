; ============================================================================
; Function: sub_8001E1E
; Address:  0x08001E1E - 0x08001E2E (size=16 bytes, chunks=1)
; Callers (1):
;   <- 0x0803120C (sub_80311C4) [Code_Near_Call]
; ============================================================================

sub_8001E1E:
  ; XREF IN: 0x0803120C(Code_Near_Call)
  08001E1E  4FF6FF71          MOVW    R1, #0xFFFF
  08001E22  0180              STRH    R1, [R0]
  08001E24  0221              MOVS    R1, #2
  08001E26  8170              STRB    R1, [R0,#2]
  08001E28  0421              MOVS    R1, #4
  08001E2A  C170              STRB    R1, [R0,#3]
  08001E2C  7047              BX      LR
