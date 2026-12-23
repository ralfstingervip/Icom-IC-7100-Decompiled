; ============================================================================
; Function: sub_8045044
; Address:  0x08045044 - 0x08045052 (size=14 bytes, chunks=1)
; Callers (2):
;   <- 0x0803E550 (sub_803E4F4) [Code_Near_Call]
;   <- 0x0803E5E8 (sub_803E570) [Code_Near_Call]
; ============================================================================

sub_8045044:
  ; XREF IN: 0x0803E550(Code_Near_Call), 0x0803E5E8(Code_Near_Call)
  08045044  0021              MOVS    R1, #0
  08045046  1428              CMP     R0, #0x14
  08045048  3CBF              ITT CC
  0804504A  0249              LDRCC   R1, =unk_20001EC8  ; XREF OUT: 0x08045054:off_8045054, 0x20001EC8:unk_20001EC8
  0804504C  415C              LDRBCC  R1, [R0,R1]
  0804504E  0846              MOV     R0, R1
  08045050  7047              BX      LR
