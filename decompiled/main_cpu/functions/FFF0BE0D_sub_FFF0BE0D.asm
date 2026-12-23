; ============================================================================
; Function: sub_FFF0BE0D
; Address:  0xFFF0BE0D - 0xFFF0BE18 (size=11 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0BDA3 (sub_FFF0BD6A) [Code_Near_Call]
;   <- 0xFFF0BDEA (sub_FFF0BDC3) [Code_Near_Call]
;   <- 0xFFF0BE0A (sub_FFF0BDFB) [Code_Near_Jump]
; ============================================================================

sub_FFF0BE0D:
  ; XREF IN: 0xFFF0BDA3(Code_Near_Call), 0xFFF0BDEA(Code_Near_Call), 0xFFF0BE0A(Code_Near_Jump)
  FFF0BE0D  FB523B8A0000      mov.l   #byte_8A3B, r5  ; XREF OUT: 0x00008A3B:byte_8A3B
  FFF0BE13  F053              bset    #3, [r5].b
  FFF0BE15  F052              bset    #2, [r5].b
  FFF0BE17  02                rts
