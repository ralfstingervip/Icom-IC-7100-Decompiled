; ============================================================================
; Function: sub_FFF24EA9
; Address:  0xFFF24EA9 - 0xFFF24ECC (size=35 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BEAC (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF24EA9:
  ; XREF IN: 0xFFF1BEAC(Code_Near_Call)
  FFF24EA9  6605              mov.l   #0, r5
  FFF24EAB  FB42FFAE0000      mov.l   #byte_AEFF, r4  ; XREF OUT: 0x0000AEFF:byte_AEFF
  FFF24EB1  C345              mov.b   r5, [r4]
  FFF24EB3  FB4201AF0000      mov.l   #byte_AF01, r4  ; XREF OUT: 0x0000AF01:byte_AF01
  FFF24EB9  C345              mov.b   r5, [r4]
  FFF24EBB  FB4203AF0000      mov.l   #byte_AF03, r4  ; XREF OUT: 0x0000AF03:byte_AF03
  FFF24EC1  C345              mov.b   r5, [r4]
  FFF24EC3  FB4204AF0000      mov.l   #byte_AF04, r4  ; XREF OUT: 0x0000AF04:byte_AF04
  FFF24EC9  C345              mov.b   r5, [r4]
  FFF24ECB  02                rts
