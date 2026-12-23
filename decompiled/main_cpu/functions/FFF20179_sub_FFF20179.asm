; ============================================================================
; Function: sub_FFF20179
; Address:  0xFFF20179 - 0xFFF201D5 (size=92 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF5A82B (sub_FFF5A82B) [Code_Near_Call]
;   -> 0xFFF39EE5 (sub_FFF39EE5) [Code_Near_Call]
;   -> 0xFFF4CB5E (sub_FFF4CB5E) [Code_Near_Call]
; ============================================================================

sub_FFF20179:
  ; XREF IN: 0xFFF7F854(Data_Offset)
  FFF20179  6611              mov.l   #1, r1
  FFF2017B  0B                bra.s   loc_FFF2017E  ; XREF OUT: 0xFFF2017E:loc_FFF2017E
loc_FFF2017C:
  ; XREF IN: 0xFFF7F85C(Data_Offset)
  FFF2017C  6601              mov.l   #0, r1
loc_FFF2017E:
  ; XREF IN: 0xFFF2017B(Code_Near_Jump)
  FFF2017E  7EA6              push.l  r6
  FFF20180  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF20186  EF16              mov.l   r1, r6
  FFF20188  F457              btst    #7, [r5].b
  FFF2018A  2146              bne.b   loc_FFF201D0  ; XREF OUT: 0xFFF201D0:loc_FFF201D0
  FFF2018C  F456              btst    #6, [r5].b
  FFF2018E  2142              bne.b   loc_FFF201D0  ; XREF OUT: 0xFFF201D0:loc_FFF201D0
  FFF20190  059BA603          bsr.a   sub_FFF5A82B  ; XREF OUT: 0xFFF5A82B:sub_FFF5A82B
  FFF20194  6101              cmp     #0, r1
  FFF20196  213A              bne.b   loc_FFF201D0  ; XREF OUT: 0xFFF201D0:loc_FFF201D0
  FFF20198  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2019E  F55732            btst    #7, 32h[r5].b
  FFF201A1  2029              beq.b   loc_FFF201CA  ; XREF OUT: 0xFFF201CA:loc_FFF201CA
  FFF201A3  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF201A9  5A453E01          movu.b  13Eh[r4], r5
  FFF201AD  6105              cmp     #0, r5
  FFF201AF  2016              beq.b   loc_FFF201C5  ; XREF OUT: 0xFFF201C5:loc_FFF201C5
  FFF201B1  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF201B7  C74637            mov.b   r6, 37h[r4]
  FFF201BA  FB42C0D50000      mov.l   #byte_D5C0, r4  ; XREF OUT: 0x0000D5C0:byte_D5C0
  FFF201C0  F84401            mov.b   #1, [r4]
  FFF201C3  2E0D              bra.b   loc_FFF201D0  ; XREF OUT: 0xFFF201D0:loc_FFF201D0
loc_FFF201C5:
  ; XREF IN: 0xFFF201AF(Code_Near_Jump)
  FFF201C5  05209D01          bsr.a   sub_FFF39EE5  ; XREF OUT: 0xFFF39EE5:sub_FFF39EE5
  FFF201C9  0F                bra.s   loc_FFF201D0  ; XREF OUT: 0xFFF201D0:loc_FFF201D0
loc_FFF201CA:
  ; XREF IN: 0xFFF201A1(Code_Near_Jump)
  FFF201CA  5B61              movu.b  r6, r1
  FFF201CC  0592C902          bsr.a   sub_FFF4CB5E  ; XREF OUT: 0xFFF4CB5E:sub_FFF4CB5E
loc_FFF201D0:
  ; XREF IN: 0xFFF2018A(Code_Near_Jump), 0xFFF2018E(Code_Near_Jump), 0xFFF20196(Code_Near_Jump), 0xFFF201C3(Code_Near_Jump), 0xFFF201C9(Code_Near_Jump)
  FFF201D0  6601              mov.l   #0, r1
  FFF201D2  3F6601            rtsd    #4, r6-r6
