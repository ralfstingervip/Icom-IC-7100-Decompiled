; ============================================================================
; Function: sub_FFF197DE
; Address:  0xFFF197DE - 0xFFF197E9 (size=34 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF18576 (sub_FFF18461) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AB9A (sub_FFF1AB9A) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF197DE..0xFFF197E9 ---
sub_FFF197DE:
  ; XREF IN: 0xFFF18576(Code_Near_Call)
  FFF197DE  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF197E4  595166            movu.b  66h[r5], r1
  FFF197E7  2EE0              bra.b   loc_FFF197C7  ; XREF OUT: 0xFFF197C7:loc_FFF197C7
; --- Chunk 0xFFF197C7..0xFFF197DE ---
loc_FFF197C7:
  ; XREF IN: 0xFFF197E7(Code_Near_Jump)
  FFF197C7  FB326A8BF8FF      mov.l   #unk_FFF88B6A, r3  ; XREF OUT: 0xFFF88B6A:unk_FFF88B6A
  FFF197CD  FB22648BF8FF      mov.l   #unk_FFF88B64, r2  ; XREF OUT: 0xFFF88B64:unk_FFF88B64
  FFF197D3  5B11              movu.b  r1, r1
  FFF197D5  6634              mov.l   #3, r4
  FFF197D7  05C31300          bsr.a   sub_FFF1AB9A  ; XREF OUT: 0xFFF1AB9A:sub_FFF1AB9A
  FFF197DB  5B11              movu.b  r1, r1
  FFF197DD  02                rts
