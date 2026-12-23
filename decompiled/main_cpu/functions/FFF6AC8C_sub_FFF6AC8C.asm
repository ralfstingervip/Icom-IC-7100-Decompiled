; ============================================================================
; Function: sub_FFF6AC8C
; Address:  0xFFF6AC8C - 0xFFF6ACDE (size=82 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3C5E6 (sub_FFF3C5CB) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF6B3C0 (sub_FFF6B3C0) [Code_Near_Call]
;   -> 0xFFF6B3F3 (sub_FFF6B3F3) [Code_Near_Call]
; ============================================================================

sub_FFF6AC8C:
  ; XREF IN: 0xFFF3C5E6(Code_Near_Call), 0xFFF7FBF8(Data_Offset), 0xFFF7FC04(Data_Offset)
  FFF6AC8C  6E67              pushm   r6-r7
  FFF6AC8E  F81402            mov.b   #2, [r1]
  FFF6AC91  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF6AC97  EF17              mov.l   r1, r7
  FFF6AC99  6616              mov.l   #1, r6
  FFF6AC9B  F457              btst    #7, [r5].b
  FFF6AC9D  213C              bne.b   loc_FFF6ACD9  ; XREF OUT: 0xFFF6ACD9:loc_FFF6ACD9
  FFF6AC9F  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF6ACA5  5A453001          movu.b  130h[r4], r5
  FFF6ACA9  6115              cmp     #1, r5
  FFF6ACAB  202C              beq.b   loc_FFF6ACD7  ; XREF OUT: 0xFFF6ACD7:loc_FFF6ACD7
  FFF6ACAD  FB42D41A0100      mov.l   #byte_11AD4, r4  ; XREF OUT: 0x00011AD4:byte_11AD4
  FFF6ACB3  5845              movu.b  [r4], r5
  FFF6ACB5  6115              cmp     #1, r5
  FFF6ACB7  2020              beq.b   loc_FFF6ACD7  ; XREF OUT: 0xFFF6ACD7:loc_FFF6ACD7
  FFF6ACB9  66E1              mov.l   #0Eh, r1
  FFF6ACBB  390507            bsr.w   sub_FFF6B3C0  ; XREF OUT: 0xFFF6B3C0:sub_FFF6B3C0
  FFF6ACBE  6101              cmp     #0, r1
  FFF6ACC0  16                beq.s   loc_FFF6ACC6  ; XREF OUT: 0xFFF6ACC6:loc_FFF6ACC6
  FFF6ACC1  393207            bsr.w   sub_FFF6B3F3  ; XREF OUT: 0xFFF6B3F3:sub_FFF6B3F3
  FFF6ACC4  2E15              bra.b   loc_FFF6ACD9  ; XREF OUT: 0xFFF6ACD9:loc_FFF6ACD9
loc_FFF6ACC6:
  ; XREF IN: 0xFFF6ACC0(Code_Near_Jump)
  FFF6ACC6  F87400            mov.b   #0, [r7]
  FFF6ACC9  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6ACCF  5845              movu.b  [r4], r5
  FFF6ACD1  6105              cmp     #0, r5
  FFF6ACD3  1E                bne.s   loc_FFF6ACD9  ; XREF OUT: 0xFFF6ACD9:loc_FFF6ACD9
  FFF6ACD4  F87401            mov.b   #1, [r7]
loc_FFF6ACD7:
  ; XREF IN: 0xFFF6ACAB(Code_Near_Jump), 0xFFF6ACB7(Code_Near_Jump)
  FFF6ACD7  6606              mov.l   #0, r6
loc_FFF6ACD9:
  ; XREF IN: 0xFFF6AC9D(Code_Near_Jump), 0xFFF6ACC4(Code_Near_Jump), 0xFFF6ACD3(Code_Near_Jump)
  FFF6ACD9  EF61              mov.l   r6, r1
  FFF6ACDB  3F6702            rtsd    #8, r6-r7
