; ============================================================================
; Function: sub_FFF5842A
; Address:  0xFFF5842A - 0xFFF584BE (size=148 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF53577 (sub_FFF53559) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF583B3 (sub_FFF583B3) [Code_Near_Call]
;   -> 0xFFF445F8 (sub_FFF445F8) [Code_Near_Call]
;   -> 0xFFF44611 (sub_FFF44611) [Code_Near_Call]
;   -> 0xFFF4E06B (sub_FFF4E06B) [Code_Near_Call]
;   -> 0xFFF57A31 (sub_FFF57A31) [Code_Near_Call]
;   -> 0xFFF4E033 (sub_FFF4E033) [Code_Near_Call]
;   -> 0xFFF4E0A5 (sub_FFF4E0A5) [Code_Near_Call]
;   -> 0xFFF57C19 (sub_FFF57C19) [Code_Near_Call]
;   -> 0xFFF58405 (sub_FFF58405) [Code_Near_Call]
; ============================================================================

sub_FFF5842A:
  ; XREF IN: 0xFFF53577(Code_Near_Call)
  FFF5842A  6E67              pushm   r6-r7
  FFF5842C  7100E0            add     #-20h, sp, sp
  FFF5842F  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF58435  5845              movu.b  [r4], r5
  FFF58437  6115              cmp     #1, r5
  FFF58439  3A8200            beq.w   loc_FFF584BB  ; XREF OUT: 0xFFF584BB:loc_FFF584BB
  FFF5843C  FB3213F70000      mov.l   #byte_F713, r3  ; XREF OUT: 0x0000F713:byte_F713
  FFF58442  5835              movu.b  [r3], r5
  FFF58444  6105              cmp     #0, r5
  FFF58446  2175              bne.b   loc_FFF584BB  ; XREF OUT: 0xFFF584BB:loc_FFF584BB
  FFF58448  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF5844E  5A45B105          movu.b  5B1h[r4], r5
  FFF58452  6105              cmp     #0, r5
  FFF58454  14                beq.s   loc_FFF58458  ; XREF OUT: 0xFFF58458:loc_FFF58458
  FFF58455  6615              mov.l   #1, r5
  FFF58457  0B                bra.s   loc_FFF5845A  ; XREF OUT: 0xFFF5845A:loc_FFF5845A
loc_FFF58458:
  ; XREF IN: 0xFFF58454(Code_Near_Jump)
  FFF58458  6605              mov.l   #0, r5
loc_FFF5845A:
  ; XREF IN: 0xFFF58457(Code_Near_Jump)
  FFF5845A  EF56              mov.l   r5, r6
  FFF5845C  3957FF            bsr.w   sub_FFF583B3  ; XREF OUT: 0xFFF583B3:sub_FFF583B3
  FFF5845F  EF17              mov.l   r1, r7
  FFF58461  0597C1FE          bsr.a   sub_FFF445F8  ; XREF OUT: 0xFFF445F8:sub_FFF445F8
  FFF58465  6101              cmp     #0, r1
  FFF58467  2027              beq.b   loc_FFF5848E  ; XREF OUT: 0xFFF5848E:loc_FFF5848E
  FFF58469  EF01              mov.l   sp, r1
  FFF5846B  5B66              movu.b  r6, r6
  FFF5846D  05A4C1FE          bsr.a   sub_FFF44611  ; XREF OUT: 0xFFF44611:sub_FFF44611
  FFF58471  6106              cmp     #0, r6
  FFF58473  202F              beq.b   loc_FFF584A2  ; XREF OUT: 0xFFF584A2:loc_FFF584A2
  FFF58475  710118            add     #20h+var_8, sp, r1
  FFF58478  05F35BFF          bsr.a   sub_FFF4E06B  ; XREF OUT: 0xFFF4E06B:sub_FFF4E06B
  FFF5847C  710218            add     #20h+var_8, sp, r2
  FFF5847F  710108            add     #20h+var_18, sp, r1
  FFF58482  05AFF5FF          bsr.a   sub_FFF57A31  ; XREF OUT: 0xFFF57A31:sub_FFF57A31
  FFF58486  6101              cmp     #0, r1
  FFF58488  211A              bne.b   loc_FFF584A2  ; XREF OUT: 0xFFF584A2:loc_FFF584A2
  FFF5848A  6606              mov.l   #0, r6
  FFF5848C  2E16              bra.b   loc_FFF584A2  ; XREF OUT: 0xFFF584A2:loc_FFF584A2
loc_FFF5848E:
  ; XREF IN: 0xFFF58467(Code_Near_Jump)
  FFF5848E  EF01              mov.l   sp, r1
  FFF58490  05A35BFF          bsr.a   sub_FFF4E033  ; XREF OUT: 0xFFF4E033:sub_FFF4E033
  FFF58494  710108            add     #20h+var_18, sp, r1
  FFF58497  05D45BFF          bsr.a   sub_FFF4E06B  ; XREF OUT: 0xFFF4E06B:sub_FFF4E06B
  FFF5849B  710110            add     #20h+var_10, sp, r1
  FFF5849E  05075CFF          bsr.a   sub_FFF4E0A5  ; XREF OUT: 0xFFF4E0A5:sub_FFF4E0A5
loc_FFF584A2:
  ; XREF IN: 0xFFF58473(Code_Near_Jump), 0xFFF58488(Code_Near_Jump), 0xFFF5848C(Code_Near_Jump)
  FFF584A2  6621              mov.l   #2, r1
  FFF584A4  3975F7            bsr.w   sub_FFF57C19  ; XREF OUT: 0xFFF57C19:sub_FFF57C19
  FFF584A7  FB3213F70000      mov.l   #byte_F713, r3  ; XREF OUT: 0x0000F713:byte_F713
  FFF584AD  F83401            mov.b   #1, [r3]
  FFF584B0  EF02              mov.l   sp, r2
  FFF584B2  6641              mov.l   #4, r1
  FFF584B4  5B63              movu.b  r6, r3
  FFF584B6  EF74              mov.l   r7, r4
  FFF584B8  394DFF            bsr.w   sub_FFF58405  ; XREF OUT: 0xFFF58405:sub_FFF58405
loc_FFF584BB:
  ; XREF IN: 0xFFF58439(Code_Near_Jump), 0xFFF58446(Code_Near_Jump)
  FFF584BB  3F670A            rtsd    #28h, r6-r7
