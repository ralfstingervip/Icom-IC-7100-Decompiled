; ============================================================================
; Function: sub_FFF4F869
; Address:  0xFFF4F869 - 0xFFF4F883 (size=26 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF4F70F (sub_FFF4F617) [Code_Near_Call]
;   <- 0xFFF4FB0C (sub_FFF4FAE6) [Code_Near_Call]
;   <- 0xFFF50B97 (sub_FFF50B97) [Code_Near_Call]
;   <- 0xFFF53954 (sub_FFF5394C) [Code_Near_Jump]
; ============================================================================

sub_FFF4F869:
  ; XREF IN: 0xFFF4F70F(Code_Near_Call), 0xFFF4FB0C(Code_Near_Call), 0xFFF50B97(Code_Near_Call), 0xFFF53954(Code_Near_Jump)
  FFF4F869  FB52323E0000      mov.l   #byte_3E32, r5  ; XREF OUT: 0x00003E32:byte_3E32
  FFF4F86F  F055              bset    #5, [r5].b
  FFF4F871  FB523A3E0000      mov.l   #byte_3E3A, r5  ; XREF OUT: 0x00003E3A:byte_3E3A
  FFF4F877  F055              bset    #5, [r5].b
  FFF4F879  FB523C3F0000      mov.l   #byte_3F3C, r5  ; XREF OUT: 0x00003F3C:byte_3F3C
  FFF4F87F  F85400            mov.b   #0, [r5]
  FFF4F882  02                rts
