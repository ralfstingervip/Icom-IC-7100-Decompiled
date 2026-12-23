; ============================================================================
; Function: sub_FFF197B1
; Address:  0xFFF197B1 - 0xFFF197BC (size=34 bytes, chunks=2)
; Callers (2):
;   <- 0xFFF1855C (sub_FFF18461) [Code_Near_Call]
;   <- 0xFFF197C5 (sub_FFF197BC) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF1AB9A (sub_FFF1AB9A) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF197B1..0xFFF197BC ---
sub_FFF197B1:
  ; XREF IN: 0xFFF1855C(Code_Near_Call)
  FFF197B1  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF197B7  595164            movu.b  64h[r5], r1
  FFF197BA  2EE0              bra.b   loc_FFF1979A  ; XREF OUT: 0xFFF1979A:loc_FFF1979A
; --- Chunk 0xFFF1979A..0xFFF197B1 ---
loc_FFF1979A:
  ; XREF IN: 0xFFF197BA(Code_Near_Jump), 0xFFF197C5(Code_Near_Jump)
  FFF1979A  FB325E8BF8FF      mov.l   #unk_FFF88B5E, r3  ; XREF OUT: 0xFFF88B5E:unk_FFF88B5E
  FFF197A0  FB22588BF8FF      mov.l   #unk_FFF88B58, r2  ; XREF OUT: 0xFFF88B58:unk_FFF88B58
  FFF197A6  5B11              movu.b  r1, r1
  FFF197A8  6634              mov.l   #3, r4
  FFF197AA  05F01300          bsr.a   sub_FFF1AB9A  ; XREF OUT: 0xFFF1AB9A:sub_FFF1AB9A
  FFF197AE  5B11              movu.b  r1, r1
  FFF197B0  02                rts
