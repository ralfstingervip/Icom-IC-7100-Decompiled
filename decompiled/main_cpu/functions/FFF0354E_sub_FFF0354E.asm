; ============================================================================
; Function: sub_FFF0354E
; Address:  0xFFF0354E - 0xFFF03592 (size=68 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF03548 (sub_FFF0352E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF03998 (sub_FFF03998) [Code_Near_Call]
; ============================================================================

sub_FFF0354E:
  ; XREF IN: 0xFFF03548(Code_Near_Call), 0xFFF03536(Data_Offset)
  FFF0354E  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF03554  5854              movu.b  [r5], r4
  FFF03556  FB22102C0000      mov.l   #byte_2C10, r2  ; XREF OUT: 0x00002C10:byte_2C10
  FFF0355C  B3A5              movu.b  0Eh[r2], r5
  FFF0355E  714301            add     #1, r4, r3
  FFF03561  EF31              mov.l   r3, r1
  FFF03563  6105              cmp     #0, r5
  FFF03565  2010              beq.b   loc_FFF03575  ; XREF OUT: 0xFFF03575:loc_FFF03575
  FFF03567  6115              cmp     #1, r5
  FFF03569  2012              beq.b   loc_FFF0357B  ; XREF OUT: 0xFFF0357B:loc_FFF0357B
  FFF0356B  6125              cmp     #2, r5
  FFF0356D  2013              beq.b   loc_FFF03580  ; XREF OUT: 0xFFF03580:loc_FFF03580
  FFF0356F  6135              cmp     #3, r5
  FFF03571  2013              beq.b   loc_FFF03584  ; XREF OUT: 0xFFF03584:loc_FFF03584
  FFF03573  2E15              bra.b   loc_FFF03588  ; XREF OUT: 0xFFF03588:loc_FFF03588
loc_FFF03575:
  ; XREF IN: 0xFFF03565(Code_Near_Jump)
  FFF03575  6104              cmp     #0, r4
  FFF03577  2011              beq.b   loc_FFF03588  ; XREF OUT: 0xFFF03588:loc_FFF03588
  FFF03579  2E11              bra.b   loc_FFF0358A  ; XREF OUT: 0xFFF0358A:loc_FFF0358A
loc_FFF0357B:
  ; XREF IN: 0xFFF03569(Code_Near_Jump)
  FFF0357B  714102            add     #2, r4, r1
  FFF0357E  2E0C              bra.b   loc_FFF0358A  ; XREF OUT: 0xFFF0358A:loc_FFF0358A
loc_FFF03580:
  ; XREF IN: 0xFFF0356D(Code_Near_Jump)
  FFF03580  714105            add     #5, r4, r1
  FFF03583  0F                bra.s   loc_FFF0358A  ; XREF OUT: 0xFFF0358A:loc_FFF0358A
loc_FFF03584:
  ; XREF IN: 0xFFF03571(Code_Near_Jump)
  FFF03584  714108            add     #8, r4, r1
  FFF03587  0B                bra.s   loc_FFF0358A  ; XREF OUT: 0xFFF0358A:loc_FFF0358A
loc_FFF03588:
  ; XREF IN: 0xFFF03573(Code_Near_Jump), 0xFFF03577(Code_Near_Jump)
  FFF03588  EF31              mov.l   r3, r1
loc_FFF0358A:
  ; XREF IN: 0xFFF03579(Code_Near_Jump), 0xFFF0357E(Code_Near_Jump), 0xFFF03583(Code_Near_Jump), 0xFFF03587(Code_Near_Jump)
  FFF0358A  5B11              movu.b  r1, r1
  FFF0358C  390C04            bsr.w   sub_FFF03998  ; XREF OUT: 0xFFF03998:sub_FFF03998
  FFF0358F  6601              mov.l   #0, r1
  FFF03591  02                rts
