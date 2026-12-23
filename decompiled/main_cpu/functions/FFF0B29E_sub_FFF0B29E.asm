; ============================================================================
; Function: sub_FFF0B29E
; Address:  0xFFF0B29E - 0xFFF0B2CD (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0B596 (sub_FFF0B55D) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF0ABCD (sub_FFF0ABCD) [Code_Near_Call]
;   -> 0xFFF0ABDF (sub_FFF0ABDF) [Code_Near_Call]
; ============================================================================

sub_FFF0B29E:
  ; XREF IN: 0xFFF0B596(Code_Near_Call)
  FFF0B29E  5F33              movu.w  r3, r3
  FFF0B2A0  FB428072F8FF      mov.l   #unk_FFF87280, r4  ; XREF OUT: 0xFFF87280:unk_FFF87280
  FFF0B2A6  6C53              shll    #5, r3
  FFF0B2A8  EF1F              mov.l   r1, r15
  FFF0B2AA  4B34              add     r3, r4
  FFF0B2AC  5B21              movu.b  r2, r1
  FFF0B2AE  EC45              mov.l   [r4], r5
  FFF0B2B0  6101              cmp     #0, r1
  FFF0B2B2  17                beq.s   loc_FFF0B2B9  ; XREF OUT: 0xFFF0B2B9:loc_FFF0B2B9
  FFF0B2B3  6111              cmp     #1, r1
  FFF0B2B5  200C              beq.b   loc_FFF0B2C1  ; XREF OUT: 0xFFF0B2C1:loc_FFF0B2C1
  FFF0B2B7  2E13              bra.b   loc_FFF0B2CA  ; XREF OUT: 0xFFF0B2CA:loc_FFF0B2CA
loc_FFF0B2B9:
  ; XREF IN: 0xFFF0B2B2(Code_Near_Jump)
  FFF0B2B9  5852              movu.b  [r5], r2
  FFF0B2BB  EFF1              mov.l   r15, r1
  FFF0B2BD  3910F9            bsr.w   sub_FFF0ABCD  ; XREF OUT: 0xFFF0ABCD:sub_FFF0ABCD
  FFF0B2C0  08                bra.s   loc_FFF0B2C8  ; XREF OUT: 0xFFF0B2C8:loc_FFF0B2C8
loc_FFF0B2C1:
  ; XREF IN: 0xFFF0B2B5(Code_Near_Jump)
  FFF0B2C1  5852              movu.b  [r5], r2
  FFF0B2C3  EFF1              mov.l   r15, r1
  FFF0B2C5  391AF9            bsr.w   sub_FFF0ABDF  ; XREF OUT: 0xFFF0ABDF:sub_FFF0ABDF
loc_FFF0B2C8:
  ; XREF IN: 0xFFF0B2C0(Code_Near_Jump)
  FFF0B2C8  EF1F              mov.l   r1, r15
loc_FFF0B2CA:
  ; XREF IN: 0xFFF0B2B7(Code_Near_Jump)
  FFF0B2CA  EFF1              mov.l   r15, r1
  FFF0B2CC  02                rts
