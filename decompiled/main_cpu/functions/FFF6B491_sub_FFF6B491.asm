; ============================================================================
; Function: sub_FFF6B491
; Address:  0xFFF6B491 - 0xFFF6B4A0 (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2B85F (sub_FFF2B808) [Code_Near_Call]
; ============================================================================

sub_FFF6B491:
  ; XREF IN: 0xFFF2B85F(Code_Near_Call)
  FFF6B491  5F15              movu.w  r1, r5
  FFF6B493  FB3284220000      mov.l   #byte_2284, r3  ; XREF OUT: 0x00002284:byte_2284
  FFF6B499  6A25              shar    #2, r5
  FFF6B49B  903D              mov.w   r5, 2[r3]
  FFF6B49D  D331              mov.w   r1, [r3]
  FFF6B49F  02                rts
