; ============================================================================
; Function: sub_FFF213F4
; Address:  0xFFF213F4 - 0xFFF21456 (size=98 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF212A4 (sub_FFF212A4) [Code_Near_Call]
;   -> 0xFFF21262 (sub_FFF21262) [Code_Near_Call]
;   -> 0xFFF24F9B (sub_FFF24F9B) [Code_Near_Call]
;   -> 0xFFF21795 (sub_FFF21795) [Code_Near_Call]
;   -> 0xFFF24EDF (sub_FFF24EDF) [Code_Near_Call]
; ============================================================================

sub_FFF213F4:
  ; XREF IN: 0xFFF2134F(Data_Offset)
  FFF213F4  7EA6              push.l  r6
  FFF213F6  39AEFE            bsr.w   sub_FFF212A4  ; XREF OUT: 0xFFF212A4:sub_FFF212A4
  FFF213F9  6111              cmp     #1, r1
  FFF213FB  17                beq.s   loc_FFF21402  ; XREF OUT: 0xFFF21402:loc_FFF21402
  FFF213FC  6121              cmp     #2, r1
  FFF213FE  2042              beq.b   loc_FFF21440  ; XREF OUT: 0xFFF21440:loc_FFF21440
  FFF21400  2E4F              bra.b   loc_FFF2144F  ; XREF OUT: 0xFFF2144F:loc_FFF2144F
loc_FFF21402:
  ; XREF IN: 0xFFF213FB(Code_Near_Jump)
  FFF21402  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF21408  5A45B105          movu.b  5B1h[r4], r5
  FFF2140C  6626              mov.l   #2, r6
  FFF2140E  6105              cmp     #0, r5
  FFF21410  2141              bne.b   loc_FFF21451  ; XREF OUT: 0xFFF21451:loc_FFF21451
  FFF21412  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF21418  F55707            btst    #7, 7[r5].b
  FFF2141B  2136              bne.b   loc_FFF21451  ; XREF OUT: 0xFFF21451:loc_FFF21451
  FFF2141D  FB4262340000      mov.l   #byte_3462, r4  ; XREF OUT: 0x00003462:byte_3462
  FFF21423  5845              movu.b  [r4], r5
  FFF21425  6105              cmp     #0, r5
  FFF21427  2011              beq.b   loc_FFF21438  ; XREF OUT: 0xFFF21438:loc_FFF21438
  FFF21429  8AC5              mov.b   0Ah[r4], r5
  FFF2142B  6105              cmp     #0, r5
  FFF2142D  1E                bne.s   loc_FFF21433  ; XREF OUT: 0xFFF21433:loc_FFF21433
  FFF2142E  8ACD              mov.b   0Bh[r4], r5
  FFF21430  6105              cmp     #0, r5
  FFF21432  16                beq.s   loc_FFF21438  ; XREF OUT: 0xFFF21438:loc_FFF21438
loc_FFF21433:
  ; XREF IN: 0xFFF2142D(Code_Near_Jump)
  FFF21433  392FFE            bsr.w   sub_FFF21262  ; XREF OUT: 0xFFF21262:sub_FFF21262
  FFF21436  6636              mov.l   #3, r6
loc_FFF21438:
  ; XREF IN: 0xFFF21427(Code_Near_Jump), 0xFFF21432(Code_Near_Jump)
  FFF21438  6601              mov.l   #0, r1
  FFF2143A  05613B00          bsr.a   sub_FFF24F9B  ; XREF OUT: 0xFFF24F9B:sub_FFF24F9B
  FFF2143E  2E13              bra.b   loc_FFF21451  ; XREF OUT: 0xFFF21451:loc_FFF21451
loc_FFF21440:
  ; XREF IN: 0xFFF213FE(Code_Near_Jump)
  FFF21440  395503            bsr.w   sub_FFF21795  ; XREF OUT: 0xFFF21795:sub_FFF21795
  FFF21443  EF16              mov.l   r1, r6
  FFF21445  754246            mov.l   #46h, r2 ; 'F'
  FFF21448  6621              mov.l   #2, r1
  FFF2144A  05953A00          bsr.a   sub_FFF24EDF  ; XREF OUT: 0xFFF24EDF:sub_FFF24EDF
  FFF2144E  0B                bra.s   loc_FFF21451  ; XREF OUT: 0xFFF21451:loc_FFF21451
loc_FFF2144F:
  ; XREF IN: 0xFFF21400(Code_Near_Jump)
  FFF2144F  6626              mov.l   #2, r6
loc_FFF21451:
  ; XREF IN: 0xFFF21410(Code_Near_Jump), 0xFFF2141B(Code_Near_Jump), 0xFFF2143E(Code_Near_Jump), 0xFFF2144E(Code_Near_Jump)
  FFF21451  EF61              mov.l   r6, r1
  FFF21453  3F6601            rtsd    #4, r6-r6
