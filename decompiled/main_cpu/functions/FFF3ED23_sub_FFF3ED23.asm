; ============================================================================
; Function: sub_FFF3ED23
; Address:  0xFFF3ED23 - 0xFFF3ED2C (size=9 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF07A86 (sub_FFF07938) [Code_Near_Call]
;   <- 0xFFF07B27 (sub_FFF07938) [Code_Near_Call]
;   <- 0xFFF3682D (sub_FFF367FC) [Code_Near_Call]
;   <- 0xFFF36839 (sub_FFF367FC) [Code_Near_Jump]
;   <- 0xFFF36D7A (sub_FFF36D5D) [Code_Near_Call]
;   <- 0xFFF36DB2 (sub_FFF36D8F) [Code_Near_Call]
; ============================================================================

sub_FFF3ED23:
  ; XREF IN: 0xFFF07A86(Code_Near_Call), 0xFFF07B27(Code_Near_Call), 0xFFF3682D(Code_Near_Call), 0xFFF36839(Code_Near_Jump), 0xFFF36D7A(Code_Near_Call), 0xFFF36DB2(Code_Near_Call)
  FFF3ED23  FB52FBD90000      mov.l   #byte_D9FB, r5  ; XREF OUT: 0x0000D9FB:byte_D9FB
  FFF3ED29  C351              mov.b   r1, [r5]
  FFF3ED2B  02                rts
