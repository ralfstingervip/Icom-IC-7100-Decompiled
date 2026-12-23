; ============================================================================
; Function: sub_FFF56EFB
; Address:  0xFFF56EFB - 0xFFF56F0B (size=16 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF4FC4E (sub_FFF4FE07) [Code_Near_Call]
;   <- 0xFFF4FC6C (sub_FFF4FE07) [Code_Near_Call]
;   <- 0xFFF5689E (sub_FFF5683D) [Code_Near_Call]
;   <- 0xFFF569E6 (sub_FFF569C3) [Code_Near_Call]
;   <- 0xFFF56A83 (sub_FFF56A9E) [Code_Near_Call]
;   <- 0xFFF56ACE (sub_FFF56AAE) [Code_Near_Call]
;   <- 0xFFF56AEA (sub_FFF56AAE) [Code_Near_Call]
;   <- 0xFFF56BBA (sub_FFF56BA0) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Jump]
; ============================================================================

sub_FFF56EFB:
  ; XREF IN: 0xFFF4FC4E(Code_Near_Call), 0xFFF4FC6C(Code_Near_Call), 0xFFF5689E(Code_Near_Call), 0xFFF569E6(Code_Near_Call), 0xFFF56A83(Code_Near_Call), 0xFFF56ACE(Code_Near_Call), 0xFFF56AEA(Code_Near_Call), 0xFFF56BBA(Code_Near_Call)
  FFF56EFB  5B25              movu.b  r2, r5
  FFF56EFD  6375              mul     #7, r5
  FFF56EFF  FB22FFF30000      mov.l   #byte_F3FF, r2  ; XREF OUT: 0x0000F3FF:byte_F3FF
  FFF56F05  4B52              add     r5, r2
  FFF56F07  04660C00          bra.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
