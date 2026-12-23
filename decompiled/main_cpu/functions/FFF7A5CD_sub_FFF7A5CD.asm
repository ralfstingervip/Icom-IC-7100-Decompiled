; ============================================================================
; Function: sub_FFF7A5CD
; Address:  0xFFF7A5CD - 0xFFF7A5F4 (size=39 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7A604 (sub_FFF7A5F7) [Code_Near_Call]
; ============================================================================

sub_FFF7A5CD:
  ; XREF IN: 0xFFF7A604(Code_Near_Call)
  FFF7A5CD  6E67              pushm   r6-r7
  FFF7A5CF  EF17              mov.l   r1, r7
  FFF7A5D1  FB62587FF8FF      mov.l   #byte_FFF87F58, r6; BE32 data -> 0xFFF9FA28  ; XREF OUT: 0xFFF87F58:byte_FFF87F58
  FFF7A5D7  2E0D              bra.b   loc_FFF7A5E4  ; XREF OUT: 0xFFF7A5E4:loc_FFF7A5E4
loc_FFF7A5D9:
  ; XREF IN: 0xFFF7A5E8(Code_Near_Jump)
  FFF7A5D9  FB36FF            mov.l   #-1, r3
  FFF7A5DC  EF72              mov.l   r7, r2
  FFF7A5DE  7F83              scmpu
  FFF7A5E0  200F              beq.b   loc_FFF7A5EF  ; XREF OUT: 0xFFF7A5EF:loc_FFF7A5EF
  FFF7A5E2  62C6              add     #0Ch, r6
loc_FFF7A5E4:
  ; XREF IN: 0xFFF7A5D7(Code_Near_Jump)
  FFF7A5E4  EC61              mov.l   [r6], r1
  FFF7A5E6  6101              cmp     #0, r1
  FFF7A5E8  21F1              bne.b   loc_FFF7A5D9  ; XREF OUT: 0xFFF7A5D9:loc_FFF7A5D9
  FFF7A5EA  6601              mov.l   #0, r1
  FFF7A5EC  3F6702            rtsd    #8, r6-r7
loc_FFF7A5EF:
  ; XREF IN: 0xFFF7A5E0(Code_Near_Jump)
  FFF7A5EF  EF61              mov.l   r6, r1
  FFF7A5F1  3F6702            rtsd    #8, r6-r7
