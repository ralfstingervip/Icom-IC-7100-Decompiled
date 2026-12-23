; ============================================================================
; Function: sub_FFF3563C
; Address:  0xFFF3563C - 0xFFF35651 (size=21 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3582D (sub_FFF357DF) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF356D7 (sub_FFF356D7) [Code_Near_Call]
;   -> 0xFFF1AB9A (sub_FFF1AB9A) [Code_Near_Jump]
; ============================================================================

sub_FFF3563C:
  ; XREF IN: 0xFFF3582D(Code_Near_Call), 0xFFF85E5C(Data_Offset)
  FFF3563C  399B00            bsr.w   sub_FFF356D7  ; XREF OUT: 0xFFF356D7:sub_FFF356D7
  FFF3563F  FB328CCAF8FF      mov.l   #unk_FFF8CA8C, r3  ; XREF OUT: 0xFFF8CA8C:unk_FFF8CA8C
  FFF35645  FB2280CAF8FF      mov.l   #unk_FFF8CA80, r2  ; XREF OUT: 0xFFF8CA80:unk_FFF8CA80
  FFF3564B  6664              mov.l   #6, r4
  FFF3564D  044D55FE          bra.a   sub_FFF1AB9A  ; XREF OUT: 0xFFF1AB9A:sub_FFF1AB9A
