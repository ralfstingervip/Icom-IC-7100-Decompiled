; ============================================================================
; Function: sub_FFF29BF3
; Address:  0xFFF29BF3 - 0xFFF29C00 (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0FB0A (sub_FFF0FB06) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF29B69 (sub_FFF29B69) [Code_Near_Call]
; ============================================================================

sub_FFF29BF3:
  ; XREF IN: 0xFFF0FB0A(Code_Near_Call)
  FFF29BF3  3976FF            bsr.w   sub_FFF29B69  ; XREF OUT: 0xFFF29B69:sub_FFF29B69
  FFF29BF6  FB4260C2F9FF      mov.l   #unk_FFF9C260, r4  ; XREF OUT: 0xFFF9C260:unk_FFF9C260
  FFF29BFC  FEC141            movu.b  [r1, r4], r1
  FFF29BFF  02                rts
