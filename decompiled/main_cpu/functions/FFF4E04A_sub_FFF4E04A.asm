; ============================================================================
; Function: sub_FFF4E04A
; Address:  0xFFF4E04A - 0xFFF4E05E (size=20 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF4ED2A (sub_FFF4ED2A) [Code_Near_Call]
;   <- 0xFFF4ED66 (sub_FFF4ED2A) [Code_Near_Call]
;   <- 0xFFF4FAE8 (sub_FFF4FAE6) [Code_Near_Call]
;   <- 0xFFF4FB00 (sub_FFF4FAE6) [Code_Near_Call]
; ============================================================================

sub_FFF4E04A:
  ; XREF IN: 0xFFF4ED2A(Code_Near_Call), 0xFFF4ED66(Code_Near_Call), 0xFFF4FAE8(Code_Near_Call), 0xFFF4FB00(Code_Near_Call)
  FFF4E04A  FB52ADD50000      mov.l   #byte_D5AD, r5  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF4E050  5855              movu.b  [r5], r5
  FFF4E052  FB12CED30000      mov.l   #byte_D3CE, r1  ; XREF OUT: 0x0000D3CE:byte_D3CE
  FFF4E058  751524            mul     #24h, r5 ; '$'
  FFF4E05B  4B51              add     r5, r1
  FFF4E05D  02                rts
