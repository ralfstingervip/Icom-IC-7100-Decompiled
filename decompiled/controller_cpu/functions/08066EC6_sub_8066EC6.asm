; ============================================================================
; Function: sub_8066EC6
; Address:  0x08066EC6 - 0x08066EE2 (size=28 bytes, chunks=1)
; Callers (1):
;   <- 0x08066E3C (sub_8066D40) [Code_Near_Call]
; ============================================================================

sub_8066EC6:
  ; XREF IN: 0x08066E3C(Code_Near_Call)
  08066EC6  0A48              LDR     R0, =unk_20001044  ; XREF OUT: 0x08066EF0:off_8066EF0, 0x20001044:unk_20001044
  08066EC8  407A              LDRB    R0, [R0,#(byte_2000104D - 0x20001044)]  ; XREF OUT: 0x2000104D:byte_2000104D
  08066ECA  4106              LSLS    R1, R0, #0x19
  08066ECC  03D5              BPL     loc_8066ED6  ; XREF OUT: 0x08066ED6:loc_8066ED6
  08066ECE  0006              LSLS    R0, R0, #0x18
  08066ED0  03D5              BPL     loc_8066EDA  ; XREF OUT: 0x08066EDA:loc_8066EDA
  08066ED2  0720              MOVS    R0, #7
  08066ED4  7047              BX      LR
loc_8066ED6:
  ; XREF IN: 0x08066ECC(Code_Near_Jump)
  08066ED6  0006              LSLS    R0, R0, #0x18
  08066ED8  01D4              BMI     loc_8066EDE  ; XREF OUT: 0x08066EDE:loc_8066EDE
loc_8066EDA:
  ; XREF IN: 0x08066ED0(Code_Near_Jump)
  08066EDA  0420              MOVS    R0, #4
  08066EDC  7047              BX      LR
loc_8066EDE:
  ; XREF IN: 0x08066ED8(Code_Near_Jump)
  08066EDE  0720              MOVS    R0, #7
  08066EE0  7047              BX      LR
