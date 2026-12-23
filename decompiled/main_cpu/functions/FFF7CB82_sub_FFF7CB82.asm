; ============================================================================
; Function: sub_FFF7CB82
; Address:  0xFFF7CB82 - 0xFFF7CC23 (size=161 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7C8DB (sub_FFF7C8D9) [Code_Near_Call]
; ============================================================================

sub_FFF7CB82:
  ; XREF IN: 0xFFF7C8DB(Code_Near_Call)
  FFF7CB82  6080              sub     #8, sp
  FFF7CB84  E302              mov.l   r2, 8+var_8[sp]
  FFF7CB86  A009              mov.l   r1, 8+var_4[sp]
  FFF7CB88  EC02              mov.l   8+var_8[sp], r2
  FFF7CB8A  EF3F              mov.l   r3, r15
  FFF7CB8C  FB320000F07F      mov.l   #7FF00000h, r3
  FFF7CB92  FF4423            and     r2, r3, r4
  FFF7CB95  4734              cmp     r3, r4
  FFF7CB97  2112              bne.b   loc_FFF7CBA9  ; XREF OUT: 0xFFF7CBA9:loc_FFF7CBA9
  FFF7CB99  FD7CC2FFFF0F      tst     #0FFFFFh, r2
  FFF7CB9F  2178              bne.b   loc_FFF7CC17  ; XREF OUT: 0xFFF7CC17:loc_FFF7CC17
  FFF7CBA1  A80D              mov.l   8+var_4[sp], r5
  FFF7CBA3  6105              cmp     #0, r5
  FFF7CBA5  203A              beq.b   loc_FFF7CBDF  ; XREF OUT: 0xFFF7CBDF:loc_FFF7CBDF
  FFF7CBA7  2E70              bra.b   loc_FFF7CC17  ; XREF OUT: 0xFFF7CC17:loc_FFF7CC17
loc_FFF7CBA9:
  ; XREF IN: 0xFFF7CB97(Code_Near_Jump)
  FFF7CBA9  EF23              mov.l   r2, r3
  FFF7CBAB  742300000080      and     #80000000h, r3
  FFF7CBB1  6104              cmp     #0, r4
  FFF7CBB3  2B48              ble.b   loc_FFF7CBFB  ; XREF OUT: 0xFFF7CBFB:loc_FFF7CBFB
  FFF7CBB5  FDB445            shar    #14h, r4, r5
  FFF7CBB8  4BF5              add     r15, r5
  FFF7CBBA  6105              cmp     #0, r5
  FFF7CBBC  2B1F              ble.b   loc_FFF7CBDB  ; XREF OUT: 0xFFF7CBDB:loc_FFF7CBDB
  FFF7CBBE  7605FF07          cmp     #7FFh, r5
  FFF7CBC2  2819              bge.b   loc_FFF7CBDB  ; XREF OUT: 0xFFF7CBDB:loc_FFF7CBDB
  FFF7CBC4  6D45              shll    #14h, r5
  FFF7CBC6  5753              or      r5, r3
  FFF7CBC8  7722FFFF0F        and     #0FFFFFh, r2
  FFF7CBCD  5723              or      r2, r3
  FFF7CBCF  E303              mov.l   r3, 8+var_8[sp]
  FFF7CBD1  E5000101          mov.l   8+var_4[sp], 8+var_4[sp]
  FFF7CBD5  EC02              mov.l   8+var_8[sp], r2
  FFF7CBD7  A809              mov.l   8+var_4[sp], r1
  FFF7CBD9  6702              rtsd    #2
loc_FFF7CBDB:
  ; XREF IN: 0xFFF7CBBC(Code_Near_Jump), 0xFFF7CBC2(Code_Near_Jump)
  FFF7CBDB  610F              cmp     #0, r15
  FFF7CBDD  291E              blt.b   loc_FFF7CBFB  ; XREF OUT: 0xFFF7CBFB:loc_FFF7CBFB
loc_FFF7CBDF:
  ; XREF IN: 0xFFF7CBA5(Code_Near_Jump)
  FFF7CBDF  7DF2              btst    #1Fh, r2
  FFF7CBE1  210E              bne.b   loc_FFF7CBEF  ; XREF OUT: 0xFFF7CBEF:loc_FFF7CBEF
  FFF7CBE3  FB526881F8FF      mov.l   #unk_FFF88168, r5  ; XREF OUT: 0xFFF88168:unk_FFF88168
  FFF7CBE9  EC52              mov.l   [r5], r2
  FFF7CBEB  A859              mov.l   4[r5], r1
  FFF7CBED  6702              rtsd    #2
loc_FFF7CBEF:
  ; XREF IN: 0xFFF7CBE1(Code_Near_Jump)
  FFF7CBEF  FB527081F8FF      mov.l   #unk_FFF88170, r5  ; XREF OUT: 0xFFF88170:unk_FFF88170
  FFF7CBF5  EC52              mov.l   [r5], r2
  FFF7CBF7  A859              mov.l   4[r5], r1
  FFF7CBF9  6702              rtsd    #2
loc_FFF7CBFB:
  ; XREF IN: 0xFFF7CBB3(Code_Near_Jump), 0xFFF7CBDD(Code_Near_Jump)
  FFF7CBFB  6103              cmp     #0, r3
  FFF7CBFD  210E              bne.b   loc_FFF7CC0B  ; XREF OUT: 0xFFF7CC0B:loc_FFF7CC0B
  FFF7CBFF  FB528481F8FF      mov.l   #unk_FFF88184, r5  ; XREF OUT: 0xFFF88184:unk_FFF88184
  FFF7CC05  EC52              mov.l   [r5], r2
  FFF7CC07  A859              mov.l   4[r5], r1
  FFF7CC09  6702              rtsd    #2
loc_FFF7CC0B:
  ; XREF IN: 0xFFF7CBFD(Code_Near_Jump)
  FFF7CC0B  FB52DC81F8FF      mov.l   #unk_FFF881DC, r5  ; XREF OUT: 0xFFF881DC:unk_FFF881DC
  FFF7CC11  EC52              mov.l   [r5], r2
  FFF7CC13  A859              mov.l   4[r5], r1
  FFF7CC15  6702              rtsd    #2
loc_FFF7CC17:
  ; XREF IN: 0xFFF7CB9F(Code_Near_Jump), 0xFFF7CBA7(Code_Near_Jump)
  FFF7CC17  FB526081F8FF      mov.l   #unk_FFF88160, r5  ; XREF OUT: 0xFFF88160:unk_FFF88160
  FFF7CC1D  EC52              mov.l   [r5], r2
  FFF7CC1F  A859              mov.l   4[r5], r1
  FFF7CC21  6702              rtsd    #2
