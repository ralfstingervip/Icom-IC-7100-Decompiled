; ============================================================================
; Function: sub_FFF502BD
; Address:  0xFFF502BD - 0xFFF502C1 (size=4 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF501A9 (sub_FFF50063) [Code_Near_Call]
;   <- 0xFFF501D7 (sub_FFF50063) [Code_Near_Call]
;   <- 0xFFF5022B (sub_FFF50063) [Code_Near_Call]
;   <- 0xFFF5024E (sub_FFF50063) [Code_Near_Call]
;   <- 0xFFF50290 (sub_FFF50063) [Code_Near_Call]
;   <- 0xFFF50326 (sub_FFF50320) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4AFCF (sub_FFF4AFE6) [Code_Near_Jump]
; ============================================================================

sub_FFF502BD:
  ; XREF IN: 0xFFF501A9(Code_Near_Call), 0xFFF501D7(Code_Near_Call), 0xFFF5022B(Code_Near_Call), 0xFFF5024E(Code_Near_Call), 0xFFF50290(Code_Near_Call), 0xFFF50326(Code_Near_Call)
  FFF502BD  0412ADFF          bra.a   loc_FFF4AFCF  ; XREF OUT: 0xFFF4AFCF:loc_FFF4AFCF
