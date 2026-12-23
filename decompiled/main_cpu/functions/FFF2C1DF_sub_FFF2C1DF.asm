; ============================================================================
; Function: sub_FFF2C1DF
; Address:  0xFFF2C1DF - 0xFFF2C1F5 (size=22 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1F8A5 (sub_FFF239AC) [Code_Near_Call]
;   <- 0xFFF2C2CF (sub_FFF2C2CD) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF2B808 (sub_FFF2B808) [Code_Near_Jump]
; ============================================================================

sub_FFF2C1DF:
  ; XREF IN: 0xFFF1F8A5(Code_Near_Call), 0xFFF2C2CF(Code_Near_Jump)
  FFF2C1DF  5B11              movu.b  r1, r1
  FFF2C1E1  FB5222340000      mov.l   #byte_3422, r5  ; XREF OUT: 0x00003422:byte_3422
  FFF2C1E7  06C851            add     [r5].uw, r1
  FFF2C1EA  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF2C1F0  D341              mov.w   r1, [r4]
  FFF2C1F2  3816F6            bra.w   sub_FFF2B808  ; XREF OUT: 0xFFF2B808:sub_FFF2B808
