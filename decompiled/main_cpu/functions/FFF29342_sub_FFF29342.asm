; ============================================================================
; Function: sub_FFF29342
; Address:  0xFFF29342 - 0xFFF2935B (size=25 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B844 (sub_FFF1B771) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3DC6A (sub_FFF3DC6A) [Code_Near_Call]
;   -> 0xFFF29306 (sub_FFF29306) [Code_Near_Jump]
; ============================================================================

sub_FFF29342:
  ; XREF IN: 0xFFF1B844(Code_Near_Call)
  FFF29342  05284901          bsr.a   sub_FFF3DC6A  ; XREF OUT: 0xFFF3DC6A:sub_FFF3DC6A
  FFF29346  6101              cmp     #0, r1
  FFF29348  2112              bne.b   loc_FFF2935A  ; XREF OUT: 0xFFF2935A:loc_FFF2935A
  FFF2934A  FB42C4C0F9FF      mov.l   #unk_FFF9C0C4, r4  ; XREF OUT: 0xFFF9C0C4:unk_FFF9C0C4
  FFF29350  FB521AAF0000      mov.l   #byte_AF1A, r5  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF29356  E045              mov.l   [r4], [r5]
  FFF29358  2EAE              bra.b   sub_FFF29306  ; XREF OUT: 0xFFF29306:sub_FFF29306
loc_FFF2935A:
  ; XREF IN: 0xFFF29348(Code_Near_Jump)
  FFF2935A  02                rts
