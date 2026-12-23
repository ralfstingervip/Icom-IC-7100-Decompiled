; ============================================================================
; Function: sub_FFF6215A
; Address:  0xFFF6215A - 0xFFF621A7 (size=77 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF621BD (sub_FFF621B1) [Code_Near_Jump]
;   <- 0xFFF622CD (sub_FFF62277) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF57A78 (sub_FFF57A78) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9CEB8: '--------'
;   0xFFF9CEC1: '--------'
; ============================================================================

sub_FFF6215A:
  ; XREF IN: 0xFFF621BD(Code_Near_Jump), 0xFFF622CD(Code_Near_Call)
  FFF6215A  6E69              pushm   r6-r9
  FFF6215C  EF17              mov.l   r1, r7
  FFF6215E  EF31              mov.l   r3, r1
  FFF62160  EF48              mov.l   r4, r8
  FFF62162  EF36              mov.l   r3, r6
  FFF62164  EF29              mov.l   r2, r9
  FFF62166  051259FF          bsr.a   sub_FFF57A78  ; XREF OUT: 0xFFF57A78:sub_FFF57A78
  FFF6216A  6101              cmp     #0, r1
  FFF6216C  200F              beq.b   loc_FFF6217B  ; XREF OUT: 0xFFF6217B:loc_FFF6217B
  FFF6216E  FB22B8CEF9FF      mov.l   #asc_FFF9CEB8, r2; "--------"  ; XREF OUT: 0xFFF9CEB8:asc_FFF9CEB8
  FFF62174  6683              mov.l   #8, r3
  FFF62176  EF71              mov.l   r7, r1
  FFF62178  7F8F              smovf
  FFF6217A  09                bra.s   loc_FFF62183  ; XREF OUT: 0xFFF62183:loc_FFF62183
loc_FFF6217B:
  ; XREF IN: 0xFFF6216C(Code_Near_Jump)
  FFF6217B  6683              mov.l   #8, r3
  FFF6217D  EF71              mov.l   r7, r1
  FFF6217F  EF62              mov.l   r6, r2
  FFF62181  7F8F              smovf
loc_FFF62183:
  ; XREF IN: 0xFFF6217A(Code_Near_Jump)
  FFF62183  EF81              mov.l   r8, r1
  FFF62185  05F358FF          bsr.a   sub_FFF57A78  ; XREF OUT: 0xFFF57A78:sub_FFF57A78
  FFF62189  6101              cmp     #0, r1
  FFF6218B  210D              bne.b   loc_FFF62198  ; XREF OUT: 0xFFF62198:loc_FFF62198
  FFF6218D  6683              mov.l   #8, r3
  FFF6218F  EF91              mov.l   r9, r1
  FFF62191  EF82              mov.l   r8, r2
  FFF62193  7F8F              smovf
  FFF62195  3F6904            rtsd    #10h, r6-r9
loc_FFF62198:
  ; XREF IN: 0xFFF6218B(Code_Near_Jump)
  FFF62198  FB22C1CEF9FF      mov.l   #asc_FFF9CEC1, r2; "--------"  ; XREF OUT: 0xFFF9CEC1:asc_FFF9CEC1
  FFF6219E  6683              mov.l   #8, r3
  FFF621A0  EF91              mov.l   r9, r1
  FFF621A2  7F8F              smovf
  FFF621A4  3F6904            rtsd    #10h, r6-r9
