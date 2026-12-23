; ============================================================================
; Function: sub_FFF55D37
; Address:  0xFFF55D37 - 0xFFF55D71 (size=58 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2BDEB (sub_FFF2BC7E) [Code_Near_Call]
;   <- 0xFFF2BEFA (sub_FFF2BEC1) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF5BBBF (sub_FFF5BBBF) [Code_Near_Call]
; ============================================================================

sub_FFF55D37:
  ; XREF IN: 0xFFF2BDEB(Code_Near_Call), 0xFFF2BEFA(Code_Near_Jump)
  FFF55D37  6E69              pushm   r6-r9
  FFF55D39  5B18              movu.b  r1, r8
  FFF55D3B  718504            add     #4, r8, r5
  FFF55D3E  6646              mov.l   #4, r6
  FFF55D40  75551B            cmp     #1Bh, r5
  FFF55D43  2307              bltu.b  loc_FFF55D4A  ; XREF OUT: 0xFFF55D4A:loc_FFF55D4A
  FFF55D45  75461B            mov.l   #1Bh, r6
  FFF55D48  4386              sub     r8, r6
loc_FFF55D4A:
  ; XREF IN: 0xFFF55D43(Code_Near_Jump)
  FFF55D4A  6609              mov.l   #0, r9
  FFF55D4C  5B66              movu.b  r6, r6
  FFF55D4E  FB7220F20000      mov.l   #byte_F220, r7  ; XREF OUT: 0x0000F220:byte_F220
  FFF55D54  2E16              bra.b   loc_FFF55D6A  ; XREF OUT: 0xFFF55D6A:loc_FFF55D6A
loc_FFF55D56:
  ; XREF IN: 0xFFF55D6C(Code_Near_Jump)
  FFF55D56  5B88              movu.b  r8, r8
  FFF55D58  6108              cmp     #0, r8
  FFF55D5A  11                beq.s   loc_FFF55D63  ; XREF OUT: 0xFFF55D63:loc_FFF55D63
  FFF55D5B  EF71              mov.l   r7, r1
  FFF55D5D  EF82              mov.l   r8, r2
  FFF55D5F  05605E00          bsr.a   sub_FFF5BBBF  ; XREF OUT: 0xFFF5BBBF:sub_FFF5BBBF
loc_FFF55D63:
  ; XREF IN: 0xFFF55D5A(Code_Near_Jump)
  FFF55D63  6218              add     #1, r8
  FFF55D65  6219              add     #1, r9
  FFF55D67  717710            add     #10h, r7, r7
loc_FFF55D6A:
  ; XREF IN: 0xFFF55D54(Code_Near_Jump)
  FFF55D6A  4769              cmp     r6, r9
  FFF55D6C  29EA              blt.b   loc_FFF55D56  ; XREF OUT: 0xFFF55D56:loc_FFF55D56
  FFF55D6E  3F6904            rtsd    #10h, r6-r9
