; ============================================================================
; Function: sub_FFF03CEC
; Address:  0xFFF03CEC - 0xFFF03CF4 (size=8 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF03D05 (sub_FFF03CF4) [Code_Near_Call]
;   <- 0xFFF03DA0 (sub_FFF03D18) [Code_Near_Call]
; ============================================================================

sub_FFF03CEC:
  ; XREF IN: 0xFFF03D05(Code_Near_Call), 0xFFF03DA0(Code_Near_Call)
  FFF03CEC  FB5E408008        mov.l   #byte_88040, r5  ; XREF OUT: 0x00088040:byte_88040
  FFF03CF1  B859              movu.w  2[r5], r1
  FFF03CF3  02                rts
