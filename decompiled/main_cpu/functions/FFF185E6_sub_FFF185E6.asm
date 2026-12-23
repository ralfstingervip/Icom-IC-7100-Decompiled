; ============================================================================
; Function: sub_FFF185E6
; Address:  0xFFF185E6 - 0xFFF18603 (size=29 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1BC80 (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF434C0 (sub_FFF434B6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AB9A (sub_FFF1AB9A) [Code_Near_Call]
; ============================================================================

sub_FFF185E6:
  ; XREF IN: 0xFFF1BC80(Code_Near_Call), 0xFFF434C0(Code_Near_Call)
  FFF185E6  FB321A8BF8FF      mov.l   #unk_FFF88B1A, r3  ; XREF OUT: 0xFFF88B1A:unk_FFF88B1A
  FFF185EC  FB22148BF8FF      mov.l   #unk_FFF88B14, r2  ; XREF OUT: 0xFFF88B14:unk_FFF88B14
  FFF185F2  5B11              movu.b  r1, r1
  FFF185F4  6634              mov.l   #3, r4
  FFF185F6  05A42500          bsr.a   sub_FFF1AB9A  ; XREF OUT: 0xFFF1AB9A:sub_FFF1AB9A
  FFF185FA  FB5239AA0000      mov.l   #byte_AA39, r5  ; XREF OUT: 0x0000AA39:byte_AA39
  FFF18600  C351              mov.b   r1, [r5]
  FFF18602  02                rts
