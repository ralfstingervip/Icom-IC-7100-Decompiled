; ============================================================================
; Function: sub_FFF3F8B9
; Address:  0xFFF3F8B9 - 0xFFF3F8DC (size=35 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF3F91C (sub_FFF0D498) [Code_Near_Call]
;   <- 0xFFF3F948 (sub_FFF0D498) [Code_Near_Call]
;   <- 0xFFF3F977 (sub_FFF0D498) [Code_Near_Call]
;   <- 0xFFF3F9A3 (sub_FFF0D498) [Code_Near_Call]
;   <- 0xFFF3F9CF (sub_FFF0D498) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0E540 (sub_FFF0E540) [Code_Near_Call]
; ============================================================================

sub_FFF3F8B9:
  ; XREF IN: 0xFFF3F91C(Code_Near_Call), 0xFFF3F948(Code_Near_Call), 0xFFF3F977(Code_Near_Call), 0xFFF3F9A3(Code_Near_Call), 0xFFF3F9CF(Code_Near_Call)
  FFF3F8B9  6E69              pushm   r6-r9
  FFF3F8BB  EF38              mov.l   r3, r8
  FFF3F8BD  EF29              mov.l   r2, r9
  FFF3F8BF  6627              mov.l   #2, r7
  FFF3F8C1  711601            add     #1, r1, r6
loc_FFF3F8C4:
  ; XREF IN: 0xFFF3F8D7(Code_Near_Jump)
  FFF3F8C4  EC61              mov.l   [r6], r1
  FFF3F8C6  057AECFC          bsr.a   sub_FFF0E540  ; XREF OUT: 0xFFF0E540:sub_FFF0E540
  FFF3F8CA  7C71              btst    #7, r1
  FFF3F8CC  14                beq.s   loc_FFF3F8D0  ; XREF OUT: 0xFFF3F8D0:loc_FFF3F8D0
  FFF3F8CD  F88401            mov.b   #1, [r8]
loc_FFF3F8D0:
  ; XREF IN: 0xFFF3F8CC(Code_Near_Jump)
  FFF3F8D0  716624            add     #24h, r6, r6 ; '$'
  FFF3F8D3  5B91              movu.b  r9, r1
  FFF3F8D5  6017              sub     #1, r7
  FFF3F8D7  21ED              bne.b   loc_FFF3F8C4  ; XREF OUT: 0xFFF3F8C4:loc_FFF3F8C4
  FFF3F8D9  3F6904            rtsd    #10h, r6-r9
