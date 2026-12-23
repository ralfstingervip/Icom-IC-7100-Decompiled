; ============================================================================
; Function: sub_FFF4F883
; Address:  0xFFF4F883 - 0xFFF4F89D (size=26 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4F712 (sub_FFF4F617) [Code_Near_Call]
;   <- 0xFFF4FB30 (sub_FFF4FAE6) [Code_Near_Call]
;   <- 0xFFF50B9B (sub_FFF50B97) [Code_Near_Call]
; ============================================================================

sub_FFF4F883:
  ; XREF IN: 0xFFF4F712(Code_Near_Call), 0xFFF4FB30(Code_Near_Call), 0xFFF50B9B(Code_Near_Call)
  FFF4F883  FB52323E0000      mov.l   #byte_3E32, r5  ; XREF OUT: 0x00003E32:byte_3E32
  FFF4F889  F054              bset    #4, [r5].b
  FFF4F88B  FB523A3E0000      mov.l   #byte_3E3A, r5  ; XREF OUT: 0x00003E3A:byte_3E3A
  FFF4F891  F055              bset    #5, [r5].b
  FFF4F893  FB52403F0000      mov.l   #byte_3F40, r5  ; XREF OUT: 0x00003F40:byte_3F40
  FFF4F899  F85400            mov.b   #0, [r5]
  FFF4F89C  02                rts
