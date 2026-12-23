; ============================================================================
; Function: sub_FFF6BA60
; Address:  0xFFF6BA60 - 0xFFF6BA98 (size=56 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6BAA0 (sub_FFF6BA98) [Code_Near_Jump]
;   <- 0xFFF6BAEF (sub_FFF6BAA2) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AF4C (sub_FFF1AF4C) [Code_Near_Call]
; ============================================================================

sub_FFF6BA60:
  ; XREF IN: 0xFFF6BAA0(Code_Near_Jump), 0xFFF6BAEF(Code_Near_Call)
  FFF6BA60  6E6A              pushm   r6-r10
  FFF6BA62  661A              mov.l   #1, r10
  FFF6BA64  754914            mov.l   #14h, r9
  FFF6BA67  EF28              mov.l   r2, r8
  FFF6BA69  EF17              mov.l   r1, r7
loc_FFF6BA6B:
  ; XREF IN: 0xFFF6BA91(Code_Near_Jump)
  FFF6BA6B  5871              movu.b  [r7], r1
  FFF6BA6D  05DFF4FA          bsr.a   sub_FFF1AF4C  ; XREF OUT: 0xFFF1AF4C:sub_FFF1AF4C
  FFF6BA71  EF16              mov.l   r1, r6
  FFF6BA73  5881              movu.b  [r8], r1
  FFF6BA75  05D7F4FA          bsr.a   sub_FFF1AF4C  ; XREF OUT: 0xFFF1AF4C:sub_FFF1AF4C
  FFF6BA79  4716              cmp     r1, r6
  FFF6BA7B  15                beq.s   loc_FFF6BA80  ; XREF OUT: 0xFFF6BA80:loc_FFF6BA80
  FFF6BA7C  660A              mov.l   #0, r10
  FFF6BA7E  2E15              bra.b   loc_FFF6BA93  ; XREF OUT: 0xFFF6BA93:loc_FFF6BA93
loc_FFF6BA80:
  ; XREF IN: 0xFFF6BA7B(Code_Near_Jump)
  FFF6BA80  5875              movu.b  [r7], r5
  FFF6BA82  6105              cmp     #0, r5
  FFF6BA84  200F              beq.b   loc_FFF6BA93  ; XREF OUT: 0xFFF6BA93:loc_FFF6BA93
  FFF6BA86  5885              movu.b  [r8], r5
  FFF6BA88  6105              cmp     #0, r5
  FFF6BA8A  11                beq.s   loc_FFF6BA93  ; XREF OUT: 0xFFF6BA93:loc_FFF6BA93
  FFF6BA8B  6217              add     #1, r7
  FFF6BA8D  6218              add     #1, r8
  FFF6BA8F  6019              sub     #1, r9
  FFF6BA91  21DA              bne.b   loc_FFF6BA6B  ; XREF OUT: 0xFFF6BA6B:loc_FFF6BA6B
loc_FFF6BA93:
  ; XREF IN: 0xFFF6BA7E(Code_Near_Jump), 0xFFF6BA84(Code_Near_Jump), 0xFFF6BA8A(Code_Near_Jump)
  FFF6BA93  EFA1              mov.l   r10, r1
  FFF6BA95  3F6A05            rtsd    #14h, r6-r10
