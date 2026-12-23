; ============================================================================
; Function: sub_FFF1EDFE
; Address:  0xFFF1EDFE - 0xFFF1EE4A (size=76 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF1EDFE:
  ; XREF IN: 0xFFF7F254(Data_Offset)
  FFF1EDFE  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF1EE04  B059              movu.b  1[r5], r1
  FFF1EE06  64F1              and     #0Fh, r1
  FFF1EE08  0571F6FE          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF1EE0C  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF1EE12  F457              btst    #7, [r5].b
  FFF1EE14  2133              bne.b   loc_FFF1EE47  ; XREF OUT: 0xFFF1EE47:loc_FFF1EE47
  FFF1EE16  6141              cmp     #4, r1
  FFF1EE18  202F              beq.b   loc_FFF1EE47  ; XREF OUT: 0xFFF1EE47:loc_FFF1EE47
  FFF1EE1A  6151              cmp     #5, r1
  FFF1EE1C  202B              beq.b   loc_FFF1EE47  ; XREF OUT: 0xFFF1EE47:loc_FFF1EE47
  FFF1EE1E  6161              cmp     #6, r1
  FFF1EE20  2027              beq.b   loc_FFF1EE47  ; XREF OUT: 0xFFF1EE47:loc_FFF1EE47
  FFF1EE22  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF1EE28  5A45B105          movu.b  5B1h[r4], r5
  FFF1EE2C  6105              cmp     #0, r5
  FFF1EE2E  2119              bne.b   loc_FFF1EE47  ; XREF OUT: 0xFFF1EE47:loc_FFF1EE47
  FFF1EE30  FB225BEEF1FF      mov.l   #sub_FFF1EE5B, r2  ; XREF OUT: 0xFFF1EE5B:sub_FFF1EE5B
  FFF1EE36  FB124AEEF1FF      mov.l   #sub_FFF1EE4A, r1  ; XREF OUT: 0xFFF1EE4A:sub_FFF1EE4A
  FFF1EE3C  6604              mov.l   #0, r4
  FFF1EE3E  75437D            mov.l   #7Dh, r3 ; '}'
  FFF1EE41  390FFE            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1EE44  6611              mov.l   #1, r1
  FFF1EE46  02                rts
loc_FFF1EE47:
  ; XREF IN: 0xFFF1EE14(Code_Near_Jump), 0xFFF1EE18(Code_Near_Jump), 0xFFF1EE1C(Code_Near_Jump), 0xFFF1EE20(Code_Near_Jump), 0xFFF1EE2E(Code_Near_Jump)
  FFF1EE47  6621              mov.l   #2, r1
  FFF1EE49  02                rts
