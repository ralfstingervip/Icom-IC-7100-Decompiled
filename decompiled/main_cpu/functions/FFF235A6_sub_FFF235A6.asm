; ============================================================================
; Function: sub_FFF235A6
; Address:  0xFFF235A6 - 0xFFF235F7 (size=81 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF1F0E6 (sub_FFF1F0E6) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF235A6:
  ; XREF IN: 0xFFF7F64C(Data_Offset)
  FFF235A6  7EA6              push.l  r6
  FFF235A8  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF235AE  B251              movu.b  8[r5], r1
  FFF235B0  64F1              and     #0Fh, r1
  FFF235B2  05C7AEFE          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF235B6  6141              cmp     #4, r1
  FFF235B8  2029              beq.b   loc_FFF235E1  ; XREF OUT: 0xFFF235E1:loc_FFF235E1
  FFF235BA  6151              cmp     #5, r1
  FFF235BC  2025              beq.b   loc_FFF235E1  ; XREF OUT: 0xFFF235E1:loc_FFF235E1
  FFF235BE  6161              cmp     #6, r1
  FFF235C0  2021              beq.b   loc_FFF235E1  ; XREF OUT: 0xFFF235E1:loc_FFF235E1
  FFF235C2  FB42FBAA0000      mov.l   #byte_AAFB, r4  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF235C8  5845              movu.b  [r4], r5
  FFF235CA  6015              sub     #1, r5
  FFF235CC  5B51              movu.b  r5, r1
  FFF235CE  FB52FFD50000      mov.l   #byte_D5FF, r5  ; XREF OUT: 0x0000D5FF:byte_D5FF
  FFF235D4  4451              cmp     [r5], r1
  FFF235D6  10                beq.s   loc_FFF235DE  ; XREF OUT: 0xFFF235DE:loc_FFF235DE
  FFF235D7  390FBB            bsr.w   sub_FFF1F0E6  ; XREF OUT: 0xFFF1F0E6:sub_FFF1F0E6
  FFF235DA  050BBEFE          bsr.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
loc_FFF235DE:
  ; XREF IN: 0xFFF235D6(Code_Near_Jump)
  FFF235DE  6616              mov.l   #1, r6
  FFF235E0  0B                bra.s   loc_FFF235E3  ; XREF OUT: 0xFFF235E3:loc_FFF235E3
loc_FFF235E1:
  ; XREF IN: 0xFFF235B8(Code_Near_Jump), 0xFFF235BC(Code_Near_Jump), 0xFFF235C0(Code_Near_Jump)
  FFF235E1  6626              mov.l   #2, r6
loc_FFF235E3:
  ; XREF IN: 0xFFF235E0(Code_Near_Jump)
  FFF235E3  6602              mov.l   #0, r2
  FFF235E5  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF235EB  6614              mov.l   #1, r4
  FFF235ED  EF23              mov.l   r2, r3
  FFF235EF  3961B6            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF235F2  EF61              mov.l   r6, r1
  FFF235F4  3F6601            rtsd    #4, r6-r6
