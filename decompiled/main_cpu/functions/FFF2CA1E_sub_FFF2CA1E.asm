; ============================================================================
; Function: sub_FFF2CA1E
; Address:  0xFFF2CA1E - 0xFFF2CA39 (size=27 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1FBE5 (sub_FFF1FBD2) [Code_Near_Call]
;   <- 0xFFF1FC12 (sub_FFF1FC03) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF2CA1E:
  ; XREF IN: 0xFFF1FBE5(Code_Near_Call), 0xFFF1FC12(Code_Near_Call)
  FFF2CA1E  FB5252B10000      mov.l   #byte_B152, r5  ; XREF OUT: 0x0000B152:byte_B152
  FFF2CA24  5854              movu.b  [r5], r4
  FFF2CA26  7245A800          add     #0A8h, r4, r5
  FFF2CA2A  FB421E340000      mov.l   #byte_341E, r4  ; XREF OUT: 0x0000341E:byte_341E
  FFF2CA30  D345              mov.w   r5, [r4]
  FFF2CA32  053DF500          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF2CA36  6641              mov.l   #4, r1
  FFF2CA38  02                rts
