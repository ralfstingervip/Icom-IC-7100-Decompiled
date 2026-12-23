; ============================================================================
; Function: sub_FFF50A3E
; Address:  0xFFF50A3E - 0xFFF50A48 (size=10 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF3C088 (sub_FFF3BF6F) [Code_Near_Call]
;   <- 0xFFF50D9A (sub_FFF50D34) [Code_Near_Call]
;   <- 0xFFF50DBA (sub_FFF50D34) [Code_Near_Call]
;   <- 0xFFF50DF6 (sub_FFF50D34) [Code_Near_Call]
;   <- 0xFFF50DFB (sub_FFF50D34) [Code_Near_Call]
; ============================================================================

sub_FFF50A3E:
  ; XREF IN: 0xFFF3C088(Code_Near_Call), 0xFFF50D9A(Code_Near_Call), 0xFFF50DBA(Code_Near_Call), 0xFFF50DF6(Code_Near_Call), 0xFFF50DFB(Code_Near_Call)
  FFF50A3E  FB42ECEA0000      mov.l   #byte_EAEC, r4  ; XREF OUT: 0x0000EAEC:byte_EAEC
  FFF50A44  F84400            mov.b   #0, [r4]
  FFF50A47  02                rts
