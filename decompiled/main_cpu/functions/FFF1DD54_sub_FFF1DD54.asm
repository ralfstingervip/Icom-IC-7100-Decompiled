; ============================================================================
; Function: sub_FFF1DD54
; Address:  0xFFF1DD54 - 0xFFF1DD75 (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1DE52 (sub_FFF1DE4F) [Code_Near_Call]
; ============================================================================

sub_FFF1DD54:
  ; XREF IN: 0xFFF1DE52(Code_Near_Call)
  FFF1DD54  FB42FDAA0000      mov.l   #byte_AAFD, r4  ; XREF OUT: 0x0000AAFD:byte_AAFD
  FFF1DD5A  5845              movu.b  [r4], r5
  FFF1DD5C  FB42FEAA0000      mov.l   #byte_AAFE, r4  ; XREF OUT: 0x0000AAFE:byte_AAFE
  FFF1DD62  C345              mov.b   r5, [r4]
  FFF1DD64  FB42FFAA0000      mov.l   #byte_AAFF, r4  ; XREF OUT: 0x0000AAFF:byte_AAFF
  FFF1DD6A  5845              movu.b  [r4], r5
  FFF1DD6C  FB4200AB0000      mov.l   #byte_AB00, r4  ; XREF OUT: 0x0000AB00:byte_AB00
  FFF1DD72  C345              mov.b   r5, [r4]
  FFF1DD74  02                rts
