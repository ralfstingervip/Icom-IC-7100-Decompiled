; ============================================================================
; Function: sub_FFF2C0D2
; Address:  0xFFF2C0D2 - 0xFFF2C0EB (size=25 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1F94C (sub_FFF1F93E) [Code_Near_Call]
;   <- 0xFFF1F9D6 (sub_FFF1F9CC) [Code_Near_Call]
;   <- 0xFFF1FA9D (sub_FFF1FA91) [Code_Near_Call]
; ============================================================================

sub_FFF2C0D2:
  ; XREF IN: 0xFFF1F94C(Code_Near_Call), 0xFFF1F9D6(Code_Near_Call), 0xFFF1FA9D(Code_Near_Call)
  FFF2C0D2  FB4222340000      mov.l   #byte_3422, r4  ; XREF OUT: 0x00003422:byte_3422
  FFF2C0D8  5C45              movu.w  [r4], r5
  FFF2C0DA  5B11              movu.b  r1, r1
  FFF2C0DC  4B15              add     r1, r5
  FFF2C0DE  FB3224340000      mov.l   #byte_3424, r3  ; XREF OUT: 0x00003424:byte_3424
  FFF2C0E4  06C435            cmp     [r3].uw, r5
  FFF2C0E7  FCDB1B            scle.l  r1
  FFF2C0EA  02                rts
