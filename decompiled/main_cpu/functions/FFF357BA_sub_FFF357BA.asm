; ============================================================================
; Function: sub_FFF357BA
; Address:  0xFFF357BA - 0xFFF357DF (size=37 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3ADAF (sub_FFF3AD60) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AB13 (sub_FFF1AB13) [Code_Near_Call]
; ============================================================================

sub_FFF357BA:
  ; XREF IN: 0xFFF3ADAF(Code_Near_Call)
  FFF357BA  6615              mov.l   #1, r5
  FFF357BC  7EA5              push.l  r5
  FFF357BE  7EA5              push.l  r5
  FFF357C0  FB5236340000      mov.l   #byte_3436, r5  ; XREF OUT: 0x00003436:byte_3436
  FFF357C6  5C51              movu.w  [r5], r1
  FFF357C8  FB3238CCF8FF      mov.l   #unk_FFF8CC38, r3  ; XREF OUT: 0xFFF8CC38:unk_FFF8CC38
  FFF357CE  FB2234CCF8FF      mov.l   #unk_FFF8CC34, r2  ; XREF OUT: 0xFFF8CC34:unk_FFF8CC34
  FFF357D4  6624              mov.l   #2, r4
  FFF357D6  053D53FE          bsr.a   sub_FFF1AB13  ; XREF OUT: 0xFFF1AB13:sub_FFF1AB13
  FFF357DA  6280              add     #8, sp
  FFF357DC  5B11              movu.b  r1, r1
  FFF357DE  02                rts
