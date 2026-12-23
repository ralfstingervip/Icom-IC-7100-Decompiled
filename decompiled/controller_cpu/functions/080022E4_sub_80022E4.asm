; ============================================================================
; Function: sub_80022E4
; Address:  0x080022E4 - 0x080022EE (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0x08032614 (sub_80325A0) [Code_Near_Call]
; Callees (1):
;   -> 0x08002340 (sub_8002332) [Code_Near_Jump]
; ============================================================================

sub_80022E4:
  ; XREF IN: 0x08032614(Code_Near_Call)
  080022E4  0289              LDRH    R2, [R0,#8]
  080022E6  4FF68F73          MOVW    R3, #0xFF8F
  080022EA  1A40              ANDS    R2, R3
  080022EC  28E0              B       loc_8002340  ; XREF OUT: 0x08002340:loc_8002340
