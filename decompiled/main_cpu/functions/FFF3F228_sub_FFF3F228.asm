; ============================================================================
; Function: sub_FFF3F228
; Address:  0xFFF3F228 - 0xFFF3F253 (size=43 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BB6E (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF3F228:
  ; XREF IN: 0xFFF1BB6E(Code_Near_Call)
  FFF3F228  6605              mov.l   #0, r5
  FFF3F22A  FB42E7D50000      mov.l   #byte_D5E7, r4  ; XREF OUT: 0x0000D5E7:byte_D5E7
  FFF3F230  C345              mov.b   r5, [r4]
  FFF3F232  FB42E8D50000      mov.l   #byte_D5E8, r4  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF3F238  C345              mov.b   r5, [r4]
  FFF3F23A  FB42E9D50000      mov.l   #byte_D5E9, r4  ; XREF OUT: 0x0000D5E9:byte_D5E9
  FFF3F240  C345              mov.b   r5, [r4]
  FFF3F242  FB424C080000      mov.l   #byte_84C, r4  ; XREF OUT: 0x0000084C:byte_84C
  FFF3F248  E345              mov.l   r5, [r4]
  FFF3F24A  FB4248080000      mov.l   #byte_848, r4  ; XREF OUT: 0x00000848:byte_848
  FFF3F250  E345              mov.l   r5, [r4]
  FFF3F252  02                rts
