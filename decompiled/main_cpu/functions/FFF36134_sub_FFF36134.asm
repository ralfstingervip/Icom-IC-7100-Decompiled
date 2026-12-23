; ============================================================================
; Function: sub_FFF36134
; Address:  0xFFF36134 - 0xFFF36159 (size=37 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF35FF2 (sub_FFF35FF2) [Code_Near_Call]
; ============================================================================

sub_FFF36134:
  ; XREF IN: 0xFFF35FF2(Code_Near_Call)
  FFF36134  FB425E340000      mov.l   #byte_345E, r4  ; XREF OUT: 0x0000345E:byte_345E
  FFF3613A  F849FFFF          mov.w   #-1, [r4]
  FFF3613E  6605              mov.l   #0, r5
  FFF36140  FB4260340000      mov.l   #byte_3460, r4  ; XREF OUT: 0x00003460:byte_3460
  FFF36146  D345              mov.w   r5, [r4]
  FFF36148  FB42F5880000      mov.l   #byte_88F5, r4  ; XREF OUT: 0x000088F5:byte_88F5
  FFF3614E  C345              mov.b   r5, [r4]
  FFF36150  FB42CDB10000      mov.l   #byte_B1CD, r4  ; XREF OUT: 0x0000B1CD:byte_B1CD
  FFF36156  C345              mov.b   r5, [r4]
  FFF36158  02                rts
