; ============================================================================
; Function: sub_FFF3CA36
; Address:  0xFFF3CA36 - 0xFFF3CA6A (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3CC06 (sub_FFF3CC12) [Code_Near_Call]
; ============================================================================

sub_FFF3CA36:
  ; XREF IN: 0xFFF3CC06(Code_Near_Call)
  FFF3CA36  5B11              movu.b  r1, r1
  FFF3CA38  FB42F5C20000      mov.l   #byte_C2F5, r4  ; XREF OUT: 0x0000C2F5:byte_C2F5
  FFF3CA3E  FEC145            movu.b  [r1, r4], r5
  FFF3CA41  6155              cmp     #5, r5
  FFF3CA43  210F              bne.b   loc_FFF3CA52  ; XREF OUT: 0xFFF3CA52:loc_FFF3CA52
  FFF3CA45  FB42FAC20000      mov.l   #byte_C2FA, r4  ; XREF OUT: 0x0000C2FA:byte_C2FA
  FFF3CA4B  FEC145            movu.b  [r1, r4], r5
  FFF3CA4E  6155              cmp     #5, r5
  FFF3CA50  2019              beq.b   loc_FFF3CA69  ; XREF OUT: 0xFFF3CA69:loc_FFF3CA69
loc_FFF3CA52:
  ; XREF IN: 0xFFF3CA43(Code_Near_Jump)
  FFF3CA52  FB52E7C20000      mov.l   #byte_C2E7, r5  ; XREF OUT: 0x0000C2E7:byte_C2E7
  FFF3CA58  6604              mov.l   #0, r4
  FFF3CA5A  FE0154            mov.b   r4, [r1, r5]
  FFF3CA5D  FB52EEC20000      mov.l   #byte_C2EE, r5  ; XREF OUT: 0x0000C2EE:byte_C2EE
  FFF3CA63  754419            mov.l   #19h, r4
  FFF3CA66  FE0154            mov.b   r4, [r1, r5]
loc_FFF3CA69:
  ; XREF IN: 0xFFF3CA50(Code_Near_Jump)
  FFF3CA69  02                rts
