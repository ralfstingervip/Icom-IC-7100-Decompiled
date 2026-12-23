; ============================================================================
; Function: sub_8002332
; Address:  0x08002332 - 0x08002346 (size=20 bytes, chunks=1)
; Callers (2):
;   <- 0x080022EC (sub_80022E4) [Code_Near_Jump]
;   <- 0x0803261C (sub_80325A0) [Code_Near_Call]
; ============================================================================

sub_8002332:
  ; XREF IN: 0x0803261C(Code_Near_Call)
  08002332  0289              LDRH    R2, [R0,#8]
  08002334  4FF6F873          MOVW    R3, #0xFFF8
  08002338  FFE7              B       loc_800233A  ; XREF OUT: 0x0800233A:loc_800233A
loc_800233A:
  ; XREF IN: 0x08002338(Code_Near_Jump)
  0800233A  1A40              ANDS    R2, R3
  0800233C  0281              STRH    R2, [R0,#8]
  0800233E  0289              LDRH    R2, [R0,#8]
loc_8002340:
  ; XREF IN: 0x080022EC(Code_Near_Jump)
  08002340  1143              ORRS    R1, R2
  08002342  0181              STRH    R1, [R0,#8]
  08002344  7047              BX      LR
