; ============================================================================
; Function: sub_FFF4C767
; Address:  0xFFF4C767 - 0xFFF4C771 (size=10 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2B6CB (sub_FFF2B535) [Code_Near_Call]
;   <- 0xFFF2B92A (sub_FFF2B8AD) [Code_Near_Call]
;   <- 0xFFF3B849 (sub_FFF3B80F) [Code_Near_Call]
; ============================================================================

sub_FFF4C767:
  ; XREF IN: 0xFFF2B6CB(Code_Near_Call), 0xFFF2B92A(Code_Near_Call), 0xFFF3B849(Code_Near_Call)
  FFF4C767  FB42B83A0000      mov.l   #byte_3AB8, r4  ; XREF OUT: 0x00003AB8:byte_3AB8
  FFF4C76D  5D4137            movu.w  6Eh[r4], r1
  FFF4C770  02                rts
