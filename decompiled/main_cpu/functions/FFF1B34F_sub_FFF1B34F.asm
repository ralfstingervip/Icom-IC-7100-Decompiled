; ============================================================================
; Function: sub_FFF1B34F
; Address:  0xFFF1B34F - 0xFFF1B36A (size=27 bytes, chunks=1)
; ============================================================================

sub_FFF1B34F:
  FFF1B34F  6101              cmp     #0, r1
  FFF1B351  2016              beq.b   loc_FFF1B367  ; XREF OUT: 0xFFF1B367:loc_FFF1B367
  FFF1B353  6603              mov.l   #0, r3
  FFF1B355  0F                bra.s   loc_FFF1B35C  ; XREF OUT: 0xFFF1B35C:loc_FFF1B35C
loc_FFF1B356:
  ; XREF IN: 0xFFF1B362(Code_Near_Jump)
  FFF1B356  4723              cmp     r2, r3
  FFF1B358  220C              bgeu.b  loc_FFF1B364  ; XREF OUT: 0xFFF1B364:loc_FFF1B364
  FFF1B35A  6213              add     #1, r3
loc_FFF1B35C:
  ; XREF IN: 0xFFF1B355(Code_Near_Jump)
  FFF1B35C  5815              movu.b  [r1], r5
  FFF1B35E  6211              add     #1, r1
  FFF1B360  6105              cmp     #0, r5
  FFF1B362  21F4              bne.b   loc_FFF1B356  ; XREF OUT: 0xFFF1B356:loc_FFF1B356
loc_FFF1B364:
  ; XREF IN: 0xFFF1B358(Code_Near_Jump)
  FFF1B364  EF31              mov.l   r3, r1
  FFF1B366  02                rts
loc_FFF1B367:
  ; XREF IN: 0xFFF1B351(Code_Near_Jump)
  FFF1B367  6601              mov.l   #0, r1
  FFF1B369  02                rts
