; ============================================================================
; Function: sub_FFF21368
; Address:  0xFFF21368 - 0xFFF213F4 (size=140 bytes, chunks=1)
; Callees (6):
;   -> 0xFFF212A4 (sub_FFF212A4) [Code_Near_Call]
;   -> 0xFFF2165E (sub_FFF2165E) [Code_Near_Call]
;   -> 0xFFF212DC (sub_FFF212DC) [Code_Near_Call]
;   -> 0xFFF24F9B (sub_FFF24F9B) [Code_Near_Call]
;   -> 0xFFF24EDF (sub_FFF24EDF) [Code_Near_Call]
;   -> 0xFFF24F2D (sub_FFF24F2D) [Code_Near_Call]
; ============================================================================

sub_FFF21368:
  ; XREF IN: 0xFFF21355(Data_Offset)
  FFF21368  6E67              pushm   r6-r7
  FFF2136A  393AFF            bsr.w   sub_FFF212A4  ; XREF OUT: 0xFFF212A4:sub_FFF212A4
  FFF2136D  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF21373  5A45B105          movu.b  5B1h[r4], r5
  FFF21377  EF16              mov.l   r1, r6
  FFF21379  6105              cmp     #0, r5
  FFF2137B  2126              bne.b   loc_FFF213A1  ; XREF OUT: 0xFFF213A1:loc_FFF213A1
  FFF2137D  6216              add     #1, r6
  FFF2137F  39DF02            bsr.w   sub_FFF2165E  ; XREF OUT: 0xFFF2165E:sub_FFF2165E
  FFF21382  5B67              movu.b  r6, r7
  FFF21384  EF76              mov.l   r7, r6
  FFF21386  6101              cmp     #0, r1
  FFF21388  1E                bne.s   loc_FFF2138E  ; XREF OUT: 0xFFF2138E:loc_FFF2138E
  FFF21389  6116              cmp     #1, r6
  FFF2138B  2A07              bgt.b   loc_FFF21392  ; XREF OUT: 0xFFF21392:loc_FFF21392
  FFF2138D  09                bra.s   loc_FFF21396  ; XREF OUT: 0xFFF21396:loc_FFF21396
loc_FFF2138E:
  ; XREF IN: 0xFFF21388(Code_Near_Jump)
  FFF2138E  6126              cmp     #2, r6
  FFF21390  2B06              ble.b   loc_FFF21396  ; XREF OUT: 0xFFF21396:loc_FFF21396
loc_FFF21392:
  ; XREF IN: 0xFFF2138B(Code_Near_Jump)
  FFF21392  6607              mov.l   #0, r7
  FFF21394  EF76              mov.l   r7, r6
loc_FFF21396:
  ; XREF IN: 0xFFF2138D(Code_Near_Jump), 0xFFF21390(Code_Near_Jump)
  FFF21396  FB420AAB0000      mov.l   #byte_AB0A, r4  ; XREF OUT: 0x0000AB0A:byte_AB0A
  FFF2139C  F844FF            mov.b   #-1, [r4]
  FFF2139F  2E13              bra.b   loc_FFF213B2  ; XREF OUT: 0xFFF213B2:loc_FFF213B2
loc_FFF213A1:
  ; XREF IN: 0xFFF2137B(Code_Near_Jump)
  FFF213A1  39BD02            bsr.w   sub_FFF2165E  ; XREF OUT: 0xFFF2165E:sub_FFF2165E
  FFF213A4  EF67              mov.l   r6, r7
  FFF213A6  6101              cmp     #0, r1
  FFF213A8  12                beq.s   loc_FFF213B2  ; XREF OUT: 0xFFF213B2:loc_FFF213B2
  FFF213A9  6607              mov.l   #0, r7
  FFF213AB  6106              cmp     #0, r6
  FFF213AD  1B                bne.s   loc_FFF213B0  ; XREF OUT: 0xFFF213B0:loc_FFF213B0
  FFF213AE  6627              mov.l   #2, r7
loc_FFF213B0:
  ; XREF IN: 0xFFF213AD(Code_Near_Jump)
  FFF213B0  EF76              mov.l   r7, r6
loc_FFF213B2:
  ; XREF IN: 0xFFF2139F(Code_Near_Jump), 0xFFF213A8(Code_Near_Jump)
  FFF213B2  5B71              movu.b  r7, r1
  FFF213B4  3928FF            bsr.w   sub_FFF212DC  ; XREF OUT: 0xFFF212DC:sub_FFF212DC
  FFF213B7  6116              cmp     #1, r6
  FFF213B9  17                beq.s   loc_FFF213C0  ; XREF OUT: 0xFFF213C0:loc_FFF213C0
  FFF213BA  6126              cmp     #2, r6
  FFF213BC  200C              beq.b   loc_FFF213C8  ; XREF OUT: 0xFFF213C8:loc_FFF213C8
  FFF213BE  2E15              bra.b   loc_FFF213D3  ; XREF OUT: 0xFFF213D3:loc_FFF213D3
loc_FFF213C0:
  ; XREF IN: 0xFFF213B9(Code_Near_Jump)
  FFF213C0  6611              mov.l   #1, r1
  FFF213C2  05D93B00          bsr.a   sub_FFF24F9B  ; XREF OUT: 0xFFF24F9B:sub_FFF24F9B
  FFF213C6  2E1F              bra.b   loc_FFF213E5  ; XREF OUT: 0xFFF213E5:loc_FFF213E5
loc_FFF213C8:
  ; XREF IN: 0xFFF213BC(Code_Near_Jump)
  FFF213C8  754246            mov.l   #46h, r2 ; 'F'
  FFF213CB  6621              mov.l   #2, r1
  FFF213CD  05123B00          bsr.a   sub_FFF24EDF  ; XREF OUT: 0xFFF24EDF:sub_FFF24EDF
  FFF213D1  2E14              bra.b   loc_FFF213E5  ; XREF OUT: 0xFFF213E5:loc_FFF213E5
loc_FFF213D3:
  ; XREF IN: 0xFFF213BE(Code_Near_Jump)
  FFF213D3  FB42FAAE0000      mov.l   #byte_AEFA, r4  ; XREF OUT: 0x0000AEFA:byte_AEFA
  FFF213D9  5845              movu.b  [r4], r5
  FFF213DB  6115              cmp     #1, r5
  FFF213DD  14                beq.s   loc_FFF213E1  ; XREF OUT: 0xFFF213E1:loc_FFF213E1
  FFF213DE  6125              cmp     #2, r5
  FFF213E0  1D                bne.s   loc_FFF213E5  ; XREF OUT: 0xFFF213E5:loc_FFF213E5
loc_FFF213E1:
  ; XREF IN: 0xFFF213DD(Code_Near_Jump)
  FFF213E1  054C3B00          bsr.a   sub_FFF24F2D  ; XREF OUT: 0xFFF24F2D:sub_FFF24F2D
loc_FFF213E5:
  ; XREF IN: 0xFFF213C6(Code_Near_Jump), 0xFFF213D1(Code_Near_Jump), 0xFFF213E0(Code_Near_Jump)
  FFF213E5  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF213EB  F055              bset    #5, [r5].b
  FFF213ED  F054              bset    #4, [r5].b
  FFF213EF  6601              mov.l   #0, r1
  FFF213F1  3F6702            rtsd    #8, r6-r7
