; ============================================================================
; Function: sub_FFF3F253
; Address:  0xFFF3F253 - 0xFFF3F28A (size=55 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BD87 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3F4A2 (sub_FFF3F4A2) [Code_Near_Call]
;   -> 0xFFF36631 (sub_FFF36631) [Code_Near_Jump]
; ============================================================================

sub_FFF3F253:
  ; XREF IN: 0xFFF1BD87(Code_Near_Call)
  FFF3F253  FB520ACBF9FF      mov.l   #unk_FFF9CB0A, r5  ; XREF OUT: 0xFFF9CB0A:unk_FFF9CB0A
  FFF3F259  EC51              mov.l   [r5], r1
  FFF3F25B  394702            bsr.w   sub_FFF3F4A2  ; XREF OUT: 0xFFF3F4A2:sub_FFF3F4A2
  FFF3F25E  FB42E5D50000      mov.l   #byte_D5E5, r4  ; XREF OUT: 0x0000D5E5:byte_D5E5
  FFF3F264  C341              mov.b   r1, [r4]
  FFF3F266  FB42E6D50000      mov.l   #byte_D5E6, r4  ; XREF OUT: 0x0000D5E6:byte_D5E6
  FFF3F26C  C341              mov.b   r1, [r4]
  FFF3F26E  FB42E7D50000      mov.l   #byte_D5E7, r4  ; XREF OUT: 0x0000D5E7:byte_D5E7
  FFF3F274  C341              mov.b   r1, [r4]
  FFF3F276  FB42E8D50000      mov.l   #byte_D5E8, r4  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF3F27C  FB52E9D50000      mov.l   #byte_D5E9, r5  ; XREF OUT: 0x0000D5E9:byte_D5E9
  FFF3F282  C341              mov.b   r1, [r4]
  FFF3F284  C351              mov.b   r1, [r5]
  FFF3F286  04AB73FF          bra.a   sub_FFF36631  ; XREF OUT: 0xFFF36631:sub_FFF36631
