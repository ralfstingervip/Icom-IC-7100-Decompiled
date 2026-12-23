; ============================================================================
; Function: sub_FFF6BF5C
; Address:  0xFFF6BF5C - 0xFFF6BF73 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1FDE8 (sub_FFF1FDE8) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF661B5 (sub_FFF661B5) [Code_Near_Call]
; ============================================================================

sub_FFF6BF5C:
  ; XREF IN: 0xFFF1FDE8(Code_Near_Call)
  FFF6BF5C  0559A2FF          bsr.a   sub_FFF661B5  ; XREF OUT: 0xFFF661B5:sub_FFF661B5
  FFF6BF60  6615              mov.l   #1, r5
  FFF6BF62  FB42B61C0100      mov.l   #byte_11CB6, r4  ; XREF OUT: 0x00011CB6:byte_11CB6
  FFF6BF68  C345              mov.b   r5, [r4]
  FFF6BF6A  FB42B71C0100      mov.l   #byte_11CB7, r4  ; XREF OUT: 0x00011CB7:byte_11CB7
  FFF6BF70  C345              mov.b   r5, [r4]
  FFF6BF72  02                rts
