; ============================================================================
; Function: sub_FFF37A7E
; Address:  0xFFF37A7E - 0xFFF37AC0 (size=66 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF4DADD (sub_FFF4DADD) [Code_Near_Call]
;   -> 0xFFF4DAE7 (sub_FFF4DAE7) [Code_Near_Call]
;   -> 0xFFF4DB15 (sub_FFF4DB15) [Code_Near_Call]
;   -> 0xFFF4DB38 (sub_FFF4DB38) [Code_Near_Call]
;   -> 0xFFF3799D (sub_FFF3799D) [Code_Near_Call]
; ============================================================================

sub_FFF37A7E:
  ; XREF IN: 0xFFF7FE78(Data_Offset)
  FFF37A7E  FB421DB6F9FF      mov.l   #unk_FFF9B61D, r4  ; XREF OUT: 0xFFF9B61D:unk_FFF9B61D
  FFF37A84  5B11              movu.b  r1, r1
  FFF37A86  FEC143            movu.b  [r1, r4], r3
  FFF37A89  6605              mov.l   #0, r5
  FFF37A8B  755316            cmp     #16h, r3
  FFF37A8E  1F                bne.s   loc_FFF37A95  ; XREF OUT: 0xFFF37A95:loc_FFF37A95
  FFF37A8F  054E6001          bsr.a   sub_FFF4DADD  ; XREF OUT: 0xFFF4DADD:sub_FFF4DADD
  FFF37A93  2E28              bra.b   loc_FFF37ABB  ; XREF OUT: 0xFFF37ABB:loc_FFF37ABB
loc_FFF37A95:
  ; XREF IN: 0xFFF37A8E(Code_Near_Jump)
  FFF37A95  755317            cmp     #17h, r3
  FFF37A98  1F                bne.s   loc_FFF37A9F  ; XREF OUT: 0xFFF37A9F:loc_FFF37A9F
  FFF37A99  054E6001          bsr.a   sub_FFF4DAE7  ; XREF OUT: 0xFFF4DAE7:sub_FFF4DAE7
  FFF37A9D  2E1E              bra.b   loc_FFF37ABB  ; XREF OUT: 0xFFF37ABB:loc_FFF37ABB
loc_FFF37A9F:
  ; XREF IN: 0xFFF37A98(Code_Near_Jump)
  FFF37A9F  755329            cmp     #29h, r3 ; ')'
  FFF37AA2  1F                bne.s   loc_FFF37AA9  ; XREF OUT: 0xFFF37AA9:loc_FFF37AA9
  FFF37AA3  05726001          bsr.a   sub_FFF4DB15  ; XREF OUT: 0xFFF4DB15:sub_FFF4DB15
  FFF37AA7  2E14              bra.b   loc_FFF37ABB  ; XREF OUT: 0xFFF37ABB:loc_FFF37ABB
loc_FFF37AA9:
  ; XREF IN: 0xFFF37AA2(Code_Near_Jump)
  FFF37AA9  75532A            cmp     #2Ah, r3 ; '*'
  FFF37AAC  1E                bne.s   loc_FFF37AB2  ; XREF OUT: 0xFFF37AB2:loc_FFF37AB2
  FFF37AAD  058B6001          bsr.a   sub_FFF4DB38  ; XREF OUT: 0xFFF4DB38:sub_FFF4DB38
  FFF37AB1  0A                bra.s   loc_FFF37ABB  ; XREF OUT: 0xFFF37ABB:loc_FFF37ABB
loc_FFF37AB2:
  ; XREF IN: 0xFFF37AAC(Code_Near_Jump)
  FFF37AB2  755318            cmp     #18h, r3
  FFF37AB5  10                beq.s   loc_FFF37ABD  ; XREF OUT: 0xFFF37ABD:loc_FFF37ABD
  FFF37AB6  EF31              mov.l   r3, r1
  FFF37AB8  39E5FE            bsr.w   sub_FFF3799D  ; XREF OUT: 0xFFF3799D:sub_FFF3799D
loc_FFF37ABB:
  ; XREF IN: 0xFFF37A93(Code_Near_Jump), 0xFFF37A9D(Code_Near_Jump), 0xFFF37AA7(Code_Near_Jump), 0xFFF37AB1(Code_Near_Jump)
  FFF37ABB  EF15              mov.l   r1, r5
loc_FFF37ABD:
  ; XREF IN: 0xFFF37AB5(Code_Near_Jump)
  FFF37ABD  EF51              mov.l   r5, r1
  FFF37ABF  02                rts
