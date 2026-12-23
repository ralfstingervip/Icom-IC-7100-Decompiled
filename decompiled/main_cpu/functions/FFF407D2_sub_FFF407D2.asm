; ============================================================================
; Function: sub_FFF407D2
; Address:  0xFFF407D2 - 0xFFF407D6 (size=4 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF18E1E (sub_FFF18D60) [Code_Near_Call]
;   <- 0xFFF36AED (sub_FFF3698E) [Code_Near_Call]
;   <- 0xFFF36B9E (sub_FFF3698E) [Code_Near_Call]
;   <- 0xFFF3A3EC (sub_FFF3A24B) [Code_Near_Call]
;   <- 0xFFF3A4D6 (sub_FFF3A24B) [Code_Near_Call]
;   <- 0xFFF4247D (sub_FFF423C3) [Code_Near_Call]
;   <- 0xFFF424DC (sub_FFF423C3) [Code_Near_Call]
;   <- 0xFFF4397D (sub_FFF4394F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF40A13 (sub_FFF40A13) [Code_Near_Jump]
; ============================================================================

sub_FFF407D2:
  ; XREF IN: 0xFFF18E1E(Code_Near_Call), 0xFFF36AED(Code_Near_Call), 0xFFF36B9E(Code_Near_Call), 0xFFF3A3EC(Code_Near_Call), 0xFFF3A4D6(Code_Near_Call), 0xFFF4247D(Code_Near_Call), 0xFFF424DC(Code_Near_Call), 0xFFF4397D(Code_Near_Call)
  FFF407D2  04410200          bra.a   sub_FFF40A13  ; XREF OUT: 0xFFF40A13:sub_FFF40A13
