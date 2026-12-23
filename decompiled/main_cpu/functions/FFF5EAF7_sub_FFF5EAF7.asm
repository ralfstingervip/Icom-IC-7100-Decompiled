; ============================================================================
; Function: sub_FFF5EAF7
; Address:  0xFFF5EAF7 - 0xFFF5EB11 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5E41D (sub_FFF5E2CC) [Code_Near_Call]
; ============================================================================

sub_FFF5EAF7:
  ; XREF IN: 0xFFF5E41D(Code_Near_Call)
  FFF5EAF7  FB5228140000      mov.l   #byte_1428, r5  ; XREF OUT: 0x00001428:byte_1428
  FFF5EAFD  E351              mov.l   r1, [r5]
  FFF5EAFF  FB523A690000      mov.l   #byte_693A, r5  ; XREF OUT: 0x0000693A:byte_693A
  FFF5EB05  FB4208160100      mov.l   #byte_11608, r4  ; XREF OUT: 0x00011608:byte_11608
  FFF5EB0B  D352              mov.w   r2, [r5]
  FFF5EB0D  F84400            mov.b   #0, [r4]
  FFF5EB10  02                rts
