; ============================================================================
; Function: sub_FFF50546
; Address:  0xFFF50546 - 0xFFF5054D (size=7 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF52BD2 (sub_FFF52B4F) [Code_Near_Call]
;   <- 0xFFF54EBF (sub_FFF54EA6) [Code_Near_Call]
; ============================================================================

sub_FFF50546:
  ; XREF IN: 0xFFF52BD2(Code_Near_Call), 0xFFF54EBF(Code_Near_Call)
  FFF50546  FB127CE90000      mov.l   #byte_E97C, r1  ; XREF OUT: 0x0000E97C:byte_E97C
  FFF5054C  02                rts
