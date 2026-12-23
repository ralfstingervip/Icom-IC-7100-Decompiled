; ============================================================================
; Function: sub_FFF5AAFB
; Address:  0xFFF5AAFB - 0xFFF5AB36 (size=59 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5AC0C (sub_FFF5ABCC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AA89 (sub_FFF1AA89) [Code_Near_Call]
; ============================================================================

sub_FFF5AAFB:
  ; XREF IN: 0xFFF5AC0C(Code_Near_Call)
  FFF5AAFB  6E69              pushm   r6-r9
  FFF5AAFD  5B11              movu.b  r1, r1
  FFF5AAFF  754614            mov.l   #14h, r6
  FFF5AB02  FB9297FC0000      mov.l   #byte_FC97, r9  ; XREF OUT: 0x0000FC97:byte_FC97
  FFF5AB08  6101              cmp     #0, r1
  FFF5AB0A  19                bne.s   loc_FFF5AB13  ; XREF OUT: 0xFFF5AB13:loc_FFF5AB13
  FFF5AB0B  66A6              mov.l   #0Ah, r6
  FFF5AB0D  FB92F4FB0000      mov.l   #byte_FBF4, r9  ; XREF OUT: 0x0000FBF4:byte_FBF4
loc_FFF5AB13:
  ; XREF IN: 0xFFF5AB0A(Code_Near_Jump)
  FFF5AB13  7548FF            mov.l   #-1, r8
  FFF5AB16  6607              mov.l   #0, r7
  FFF5AB18  2E11              bra.b   loc_FFF5AB29  ; XREF OUT: 0xFFF5AB29:loc_FFF5AB29
loc_FFF5AB1A:
  ; XREF IN: 0xFFF5AB2F(Code_Near_Jump)
  FFF5AB1A  EF91              mov.l   r9, r1
  FFF5AB1C  056DFFFB          bsr.a   sub_FFF1AA89  ; XREF OUT: 0xFFF1AA89:sub_FFF1AA89
  FFF5AB20  6111              cmp     #1, r1
  FFF5AB22  1D                bne.s   loc_FFF5AB27  ; XREF OUT: 0xFFF5AB27:loc_FFF5AB27
  FFF5AB23  EF78              mov.l   r7, r8
  FFF5AB25  2E0C              bra.b   loc_FFF5AB31  ; XREF OUT: 0xFFF5AB31:loc_FFF5AB31
loc_FFF5AB27:
  ; XREF IN: 0xFFF5AB22(Code_Near_Jump)
  FFF5AB27  6217              add     #1, r7
loc_FFF5AB29:
  ; XREF IN: 0xFFF5AB18(Code_Near_Jump)
  FFF5AB29  5B77              movu.b  r7, r7
  FFF5AB2B  EF72              mov.l   r7, r2
  FFF5AB2D  4767              cmp     r6, r7
  FFF5AB2F  29EB              blt.b   loc_FFF5AB1A  ; XREF OUT: 0xFFF5AB1A:loc_FFF5AB1A
loc_FFF5AB31:
  ; XREF IN: 0xFFF5AB25(Code_Near_Jump)
  FFF5AB31  5B81              movu.b  r8, r1
  FFF5AB33  3F6904            rtsd    #10h, r6-r9
