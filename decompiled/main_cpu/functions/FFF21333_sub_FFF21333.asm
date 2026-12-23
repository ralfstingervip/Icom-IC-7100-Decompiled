; ============================================================================
; Function: sub_FFF21333
; Address:  0xFFF21333 - 0xFFF21368 (size=53 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2165E (sub_FFF2165E) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF21333:
  ; XREF IN: 0xFFF7F26C(Data_Offset)
  FFF21333  7EA6              push.l  r6
  FFF21335  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF2133B  5A45B105          movu.b  5B1h[r4], r5
  FFF2133F  6616              mov.l   #1, r6
  FFF21341  6105              cmp     #0, r5
  FFF21343  200C              beq.b   loc_FFF2134F  ; XREF OUT: 0xFFF2134F:loc_FFF2134F
  FFF21345  391903            bsr.w   sub_FFF2165E  ; XREF OUT: 0xFFF2165E:sub_FFF2165E
  FFF21348  6101              cmp     #0, r1
  FFF2134A  1D                bne.s   loc_FFF2134F  ; XREF OUT: 0xFFF2134F:loc_FFF2134F
  FFF2134B  6626              mov.l   #2, r6
  FFF2134D  2E16              bra.b   loc_FFF21363  ; XREF OUT: 0xFFF21363:loc_FFF21363
loc_FFF2134F:
  ; XREF IN: 0xFFF21343(Code_Near_Jump), 0xFFF2134A(Code_Near_Jump)
  FFF2134F  FB22F413F2FF      mov.l   #sub_FFF213F4, r2  ; XREF OUT: 0xFFF213F4:sub_FFF213F4
  FFF21355  FB126813F2FF      mov.l   #sub_FFF21368, r1  ; XREF OUT: 0xFFF21368:sub_FFF21368
  FFF2135B  6604              mov.l   #0, r4
  FFF2135D  75437D            mov.l   #7Dh, r3 ; '}'
  FFF21360  39F0D8            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF21363:
  ; XREF IN: 0xFFF2134D(Code_Near_Jump)
  FFF21363  EF61              mov.l   r6, r1
  FFF21365  3F6601            rtsd    #4, r6-r6
