; ============================================================================
; Function: sub_FFF5054D
; Address:  0xFFF5054D - 0xFFF5055F (size=18 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4DC72 (sub_FFF4DC4D) [Code_Near_Call]
; ============================================================================

sub_FFF5054D:
  ; XREF IN: 0xFFF4DC72(Code_Near_Call)
  FFF5054D  FB52E6E90000      mov.l   #byte_E9E6, r5  ; XREF OUT: 0x0000E9E6:byte_E9E6
  FFF50553  FB42C8E90000      mov.l   #byte_E9C8, r4  ; XREF OUT: 0x0000E9C8:byte_E9C8
  FFF50559  F05F              bclr    #7, [r5].b
  FFF5055B  F84400            mov.b   #0, [r4]
  FFF5055E  02                rts
