; ============================================================================
; Function: sub_FFF08408
; Address:  0xFFF08408 - 0xFFF08443 (size=59 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3F6A2 (sub_FFF3F6A2) [Code_Near_Call]
;   -> 0xFFF366E3 (sub_FFF366E3) [Code_Near_Call]
; ============================================================================

sub_FFF08408:
  ; XREF IN: 0xFFF7D774(Data_Offset)
  FFF08408  6E67              pushm   r6-r7
  FFF0840A  FB52C3890000      mov.l   #byte_89C3, r5  ; XREF OUT: 0x000089C3:byte_89C3
  FFF08410  B0D4              movu.b  2[r5], r4
  FFF08412  6627              mov.l   #2, r7
  FFF08414  FB326381F9FF      mov.l   #off_FFF98163, r3  ; XREF OUT: 0xFFF98163:off_FFF98163
  FFF0841A  6606              mov.l   #0, r6
loc_FFF0841C:
  ; XREF IN: 0xFFF08428(Code_Near_Jump)
  FFF0841C  FD3835            movu.b  [r3+], r5
  FFF0841F  4754              cmp     r5, r4
  FFF08421  11                beq.s   loc_FFF0842A  ; XREF OUT: 0xFFF0842A:loc_FFF0842A
  FFF08422  6216              add     #1, r6
  FFF08424  5B66              movu.b  r6, r6
  FFF08426  6116              cmp     #1, r6
  FFF08428  25F4              bleu.b  loc_FFF0841C  ; XREF OUT: 0xFFF0841C:loc_FFF0841C
loc_FFF0842A:
  ; XREF IN: 0xFFF08421(Code_Near_Jump)
  FFF0842A  05787203          bsr.a   sub_FFF3F6A2  ; XREF OUT: 0xFFF3F6A2:sub_FFF3F6A2
  FFF0842E  6101              cmp     #0, r1
  FFF08430  210E              bne.b   loc_FFF0843E  ; XREF OUT: 0xFFF0843E:loc_FFF0843E
  FFF08432  6116              cmp     #1, r6
  FFF08434  240A              bgtu.b  loc_FFF0843E  ; XREF OUT: 0xFFF0843E:loc_FFF0843E
  FFF08436  EF61              mov.l   r6, r1
  FFF08438  05ABE202          bsr.a   sub_FFF366E3  ; XREF OUT: 0xFFF366E3:sub_FFF366E3
  FFF0843C  6607              mov.l   #0, r7
loc_FFF0843E:
  ; XREF IN: 0xFFF08430(Code_Near_Jump), 0xFFF08434(Code_Near_Jump)
  FFF0843E  EF71              mov.l   r7, r1
  FFF08440  3F6702            rtsd    #8, r6-r7
