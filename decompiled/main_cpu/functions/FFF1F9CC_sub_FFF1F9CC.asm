; ============================================================================
; Function: sub_FFF1F9CC
; Address:  0xFFF1F9CC - 0xFFF1FA15 (size=73 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF2C0D2 (sub_FFF2C0D2) [Code_Near_Call]
;   -> 0xFFF1D881 (sub_FFF1D881) [Code_Near_Call]
;   -> 0xFFF2CDF0 (sub_FFF2CDF0) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF1F9CC:
  ; XREF IN: 0xFFF7F724(Data_Offset)
  FFF1F9CC  7EA6              push.l  r6
  FFF1F9CE  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF1F9D4  5831              movu.b  [r3], r1
  FFF1F9D6  05FCC600          bsr.a   sub_FFF2C0D2  ; XREF OUT: 0xFFF2C0D2:sub_FFF2C0D2
  FFF1F9DA  6101              cmp     #0, r1
  FFF1F9DC  18                bne.s   loc_FFF1F9E4  ; XREF OUT: 0xFFF1F9E4:loc_FFF1F9E4
  FFF1F9DD  39A4DE            bsr.w   sub_FFF1D881  ; XREF OUT: 0xFFF1D881:sub_FFF1D881
  FFF1F9E0  6606              mov.l   #0, r6
  FFF1F9E2  2E2E              bra.b   loc_FFF1FA10  ; XREF OUT: 0xFFF1FA10:loc_FFF1FA10
loc_FFF1F9E4:
  ; XREF IN: 0xFFF1F9DC(Code_Near_Jump)
  FFF1F9E4  FB4222340000      mov.l   #byte_3422, r4  ; XREF OUT: 0x00003422:byte_3422
  FFF1F9EA  5C41              movu.w  [r4], r1
  FFF1F9EC  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF1F9F2  4831              add     [r3], r1
  FFF1F9F4  5B11              movu.b  r1, r1
  FFF1F9F6  05FAD300          bsr.a   sub_FFF2CDF0  ; XREF OUT: 0xFFF2CDF0:sub_FFF2CDF0
  FFF1F9FA  6616              mov.l   #1, r6
  FFF1F9FC  6101              cmp     #0, r1
  FFF1F9FE  13                beq.s   loc_FFF1FA01  ; XREF OUT: 0xFFF1FA01:loc_FFF1FA01
  FFF1F9FF  6626              mov.l   #2, r6
loc_FFF1FA01:
  ; XREF IN: 0xFFF1F9FE(Code_Near_Jump)
  FFF1FA01  6602              mov.l   #0, r2
  FFF1FA03  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF1FA09  6614              mov.l   #1, r4
  FFF1FA0B  EF23              mov.l   r2, r3
  FFF1FA0D  3943F2            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF1FA10:
  ; XREF IN: 0xFFF1F9E2(Code_Near_Jump)
  FFF1FA10  EF61              mov.l   r6, r1
  FFF1FA12  3F6601            rtsd    #4, r6-r6
