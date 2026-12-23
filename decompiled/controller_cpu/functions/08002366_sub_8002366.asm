; ============================================================================
; Function: sub_8002366
; Address:  0x08002366 - 0x08002374 (size=22 bytes, chunks=2)
; Callers (1):
;   <- 0x080022AC (sub_8002192) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0x08002366..0x08002374 ---
sub_8002366:
  ; XREF IN: 0x080022AC(Code_Near_Jump)
  08002366  028B              LDRH    R2, [R0,#0x18]
  08002368  4FF2FF33          MOVW    R3, #0xF3FF
  0800236C  1A40              ANDS    R2, R3
  0800236E  0283              STRH    R2, [R0,#0x18]
  08002370  028B              LDRH    R2, [R0,#0x18]
  08002372  C1E7              B       loc_80022F8  ; XREF OUT: 0x080022F8:loc_80022F8
; --- Chunk 0x080022F8..0x08002300 ---
loc_80022F8:
  ; XREF IN: 0x08002372(Code_Near_Jump)
  080022F8  42EA0121          ORR.W   R1, R2, R1,LSL#8
  080022FC  0183              STRH    R1, [R0,#0x18]
  080022FE  7047              BX      LR
