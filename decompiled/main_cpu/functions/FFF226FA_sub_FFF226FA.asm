; ============================================================================
; Function: sub_FFF226FA
; Address:  0xFFF226FA - 0xFFF22740 (size=70 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF22A0E (sub_FFF22A0E) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF226FA:
  ; XREF IN: 0xFFF7F8D4(Data_Offset)
  FFF226FA  7EA6              push.l  r6
  FFF226FC  0538C201          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF22700  0512C301          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF22704  FB32FBAA0000      mov.l   #byte_AAFB, r3  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF2270A  5834              movu.b  [r3], r4
  FFF2270C  FB52DAB5F9FF      mov.l   #unk_FFF9B5DA, r5  ; XREF OUT: 0xFFF9B5DA:unk_FFF9B5DA
  FFF22712  FEC451            movu.b  [r4, r5], r1
  FFF22715  6616              mov.l   #1, r6
  FFF22717  39F702            bsr.w   sub_FFF22A0E  ; XREF OUT: 0xFFF22A0E:sub_FFF22A0E
  FFF2271A  6101              cmp     #0, r1
  FFF2271C  13                beq.s   loc_FFF2271F  ; XREF OUT: 0xFFF2271F:loc_FFF2271F
  FFF2271D  6626              mov.l   #2, r6
loc_FFF2271F:
  ; XREF IN: 0xFFF2271C(Code_Near_Jump)
  FFF2271F  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF22725  5845              movu.b  [r4], r5
  FFF22727  755530            cmp     #30h, r5 ; '0'
  FFF2272A  2111              bne.b   loc_FFF2273B  ; XREF OUT: 0xFFF2273B:loc_FFF2273B
  FFF2272C  6602              mov.l   #0, r2
  FFF2272E  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF22734  6614              mov.l   #1, r4
  FFF22736  EF23              mov.l   r2, r3
  FFF22738  3918C5            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF2273B:
  ; XREF IN: 0xFFF2272A(Code_Near_Jump)
  FFF2273B  EF61              mov.l   r6, r1
  FFF2273D  3F6601            rtsd    #4, r6-r6
