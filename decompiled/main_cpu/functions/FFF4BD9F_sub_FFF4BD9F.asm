; ============================================================================
; Function: sub_FFF4BD9F
; Address:  0xFFF4BD9F - 0xFFF4BDD6 (size=55 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4BC91 (sub_FFF4BC48) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF58C53 (sub_FFF58C53) [Code_Near_Call]
;   -> 0xFFF58E39 (sub_FFF58E39) [Code_Near_Call]
;   -> 0xFFF58D7D (sub_FFF58D7D) [Code_Near_Call]
; ============================================================================

sub_FFF4BD9F:
  ; XREF IN: 0xFFF4BC91(Code_Near_Call)
  FFF4BD9F  6E69              pushm   r6-r9
  FFF4BDA1  05B2CE00          bsr.a   sub_FFF58C53  ; XREF OUT: 0xFFF58C53:sub_FFF58C53
  FFF4BDA5  6607              mov.l   #0, r7
  FFF4BDA7  EF78              mov.l   r7, r8
  FFF4BDA9  EF19              mov.l   r1, r9
  FFF4BDAB  2E22              bra.b   loc_FFF4BDCD  ; XREF OUT: 0xFFF4BDCD:loc_FFF4BDCD
loc_FFF4BDAD:
  ; XREF IN: 0xFFF4BDD1(Code_Near_Jump)
  FFF4BDAD  FB52FA390000      mov.l   #byte_39FA, r5  ; XREF OUT: 0x000039FA:byte_39FA
  FFF4BDB3  5D564A            movu.w  94h[r5], r6
  FFF4BDB6  EF81              mov.l   r8, r1
  FFF4BDB8  0581D000          bsr.a   sub_FFF58E39  ; XREF OUT: 0xFFF58E39:sub_FFF58E39
  FFF4BDBC  4716              cmp     r1, r6
  FFF4BDBE  210D              bne.b   loc_FFF4BDCB  ; XREF OUT: 0xFFF4BDCB:loc_FFF4BDCB
  FFF4BDC0  EF81              mov.l   r8, r1
  FFF4BDC2  05BBCF00          bsr.a   sub_FFF58D7D  ; XREF OUT: 0xFFF58D7D:sub_FFF58D7D
  FFF4BDC6  6101              cmp     #0, r1
  FFF4BDC8  1B                bne.s   loc_FFF4BDCB  ; XREF OUT: 0xFFF4BDCB:loc_FFF4BDCB
  FFF4BDC9  6217              add     #1, r7
loc_FFF4BDCB:
  ; XREF IN: 0xFFF4BDBE(Code_Near_Jump), 0xFFF4BDC8(Code_Near_Jump)
  FFF4BDCB  6218              add     #1, r8
loc_FFF4BDCD:
  ; XREF IN: 0xFFF4BDAB(Code_Near_Jump)
  FFF4BDCD  5F71              movu.w  r7, r1
  FFF4BDCF  4798              cmp     r9, r8
  FFF4BDD1  29DC              blt.b   loc_FFF4BDAD  ; XREF OUT: 0xFFF4BDAD:loc_FFF4BDAD
  FFF4BDD3  3F6904            rtsd    #10h, r6-r9
