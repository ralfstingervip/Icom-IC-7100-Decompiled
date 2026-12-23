; ============================================================================
; Function: sub_FFF2E657
; Address:  0xFFF2E657 - 0xFFF2E667 (size=16 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2E64C (sub_FFF2E648) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF2C73D (sub_FFF2C73D) [Code_Near_Jump]
; ============================================================================

sub_FFF2E657:
  ; XREF IN: 0xFFF2E64C(Code_Near_Call)
  FFF2E657  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2E65D  B94D              movu.w  0Ah[r4], r5
  FFF2E65F  7555AB            cmp     #-55h, r5
  FFF2E662  1C                bne.s   loc_FFF2E666  ; XREF OUT: 0xFFF2E666:loc_FFF2E666
  FFF2E663  38DAE0            bra.w   sub_FFF2C73D  ; XREF OUT: 0xFFF2C73D:sub_FFF2C73D
loc_FFF2E666:
  ; XREF IN: 0xFFF2E662(Code_Near_Jump)
  FFF2E666  02                rts
