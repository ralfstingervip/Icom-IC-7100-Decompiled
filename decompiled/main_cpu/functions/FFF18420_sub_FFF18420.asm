; ============================================================================
; Function: sub_FFF18420
; Address:  0xFFF18420 - 0xFFF18437 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF18453 (sub_FFF18437) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AB9A (sub_FFF1AB9A) [Code_Near_Call]
; ============================================================================

sub_FFF18420:
  ; XREF IN: 0xFFF18453(Code_Near_Call)
  FFF18420  FB320E8BF8FF      mov.l   #unk_FFF88B0E, r3  ; XREF OUT: 0xFFF88B0E:unk_FFF88B0E
  FFF18426  FB22088BF8FF      mov.l   #unk_FFF88B08, r2  ; XREF OUT: 0xFFF88B08:unk_FFF88B08
  FFF1842C  5B11              movu.b  r1, r1
  FFF1842E  6634              mov.l   #3, r4
  FFF18430  056A2700          bsr.a   sub_FFF1AB9A  ; XREF OUT: 0xFFF1AB9A:sub_FFF1AB9A
  FFF18434  5B11              movu.b  r1, r1
  FFF18436  02                rts
