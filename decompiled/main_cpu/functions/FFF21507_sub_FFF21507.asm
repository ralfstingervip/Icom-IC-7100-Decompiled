; ============================================================================
; Function: sub_FFF21507
; Address:  0xFFF21507 - 0xFFF21546 (size=63 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF21507:
  ; XREF IN: 0xFFF7F244(Data_Offset)
  FFF21507  7EA6              push.l  r6
  FFF21509  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF2150F  6626              mov.l   #2, r6
  FFF21511  F55707            btst    #7, 7[r5].b
  FFF21514  212D              bne.b   loc_FFF21541  ; XREF OUT: 0xFFF21541:loc_FFF21541
  FFF21516  B251              movu.b  8[r5], r1
  FFF21518  64F1              and     #0Fh, r1
  FFF2151A  055FCFFE          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF2151E  FB42BEB5F9FF      mov.l   #unk_FFF9B5BE, r4  ; XREF OUT: 0xFFF9B5BE:unk_FFF9B5BE
  FFF21524  FEC145            movu.b  [r1, r4], r5
  FFF21527  6105              cmp     #0, r5
  FFF21529  2018              beq.b   loc_FFF21541  ; XREF OUT: 0xFFF21541:loc_FFF21541
  FFF2152B  FB22BA15F2FF      mov.l   #sub_FFF215BA, r2  ; XREF OUT: 0xFFF215BA:sub_FFF215BA
  FFF21531  FB124615F2FF      mov.l   #sub_FFF21546, r1  ; XREF OUT: 0xFFF21546:sub_FFF21546
  FFF21537  6604              mov.l   #0, r4
  FFF21539  75437D            mov.l   #7Dh, r3 ; '}'
  FFF2153C  3914D7            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF2153F  6616              mov.l   #1, r6
loc_FFF21541:
  ; XREF IN: 0xFFF21514(Code_Near_Jump), 0xFFF21529(Code_Near_Jump)
  FFF21541  EF61              mov.l   r6, r1
  FFF21543  3F6601            rtsd    #4, r6-r6
