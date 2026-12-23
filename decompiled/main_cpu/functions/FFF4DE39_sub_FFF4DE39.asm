; ============================================================================
; Function: sub_FFF4DE39
; Address:  0xFFF4DE39 - 0xFFF4DE55 (size=28 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF18D19 (sub_FFF18CB1) [Code_Near_Call]
;   <- 0xFFF4E8A8 (sub_FFF4E85D) [Code_Near_Call]
;   <- 0xFFF4EAFC (sub_FFF4EAF2) [Code_Near_Call]
;   <- 0xFFF4EB04 (sub_FFF4EAF2) [Code_Near_Call]
; ============================================================================

sub_FFF4DE39:
  ; XREF IN: 0xFFF18D19(Code_Near_Call), 0xFFF4E8A8(Code_Near_Call), 0xFFF4EAFC(Code_Near_Call), 0xFFF4EB04(Code_Near_Call)
  FFF4DE39  FB52ADD50000      mov.l   #byte_D5AD, r5  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF4DE3F  5855              movu.b  [r5], r5
  FFF4DE41  FB42BFD30000      mov.l   #byte_D3BF, r4  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF4DE47  751524            mul     #24h, r5 ; '$'
  FFF4DE4A  4B54              add     r5, r4
  FFF4DE4C  B14D              movu.b  5[r4], r5
  FFF4DE4E  6DB5              shll    #1Bh, r5
  FFF4DE50  69E5              shlr    #1Eh, r5
  FFF4DE52  5B51              movu.b  r5, r1
  FFF4DE54  02                rts
