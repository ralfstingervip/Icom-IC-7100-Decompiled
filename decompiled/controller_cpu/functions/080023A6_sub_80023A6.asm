; ============================================================================
; Function: sub_80023A6
; Address:  0x080023A6 - 0x080023A8 (size=2 bytes, chunks=1)
; Callers (1):
;   <- 0x080327DA (App_TIM3_IRQHandler) [Code_Near_Call]
; Callees (1):
;   -> 0x080023AA (sub_80023A8) [Code_Near_Jump]
; ============================================================================

sub_80023A6:
  ; XREF IN: 0x080327DA(Code_Near_Call)
  080023A6  00E0              B       loc_80023AA  ; XREF OUT: 0x080023AA:loc_80023AA
