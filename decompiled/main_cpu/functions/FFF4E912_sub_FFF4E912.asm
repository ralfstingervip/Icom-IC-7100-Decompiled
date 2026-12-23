; ============================================================================
; Function: sub_FFF4E912
; Address:  0xFFF4E912 - 0xFFF4E93D (size=43 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4EA6C (sub_FFF4E93D) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4E8EF (sub_FFF4E8EF) [Code_Near_Call]
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF0E697 (sub_FFF0E697) [Code_Near_Call]
; ============================================================================

sub_FFF4E912:
  ; XREF IN: 0xFFF4EA6C(Code_Near_Call)
  FFF4E912  7EA6              push.l  r6
  FFF4E914  39DBFF            bsr.w   sub_FFF4E8EF  ; XREF OUT: 0xFFF4E8EF:sub_FFF4E8EF
  FFF4E917  6606              mov.l   #0, r6
  FFF4E919  6101              cmp     #0, r1
  FFF4E91B  211B              bne.b   loc_FFF4E936  ; XREF OUT: 0xFFF4E936:loc_FFF4E936
  FFF4E91D  05B984FE          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF4E921  6101              cmp     #0, r1
  FFF4E923  2113              bne.b   loc_FFF4E936  ; XREF OUT: 0xFFF4E936:loc_FFF4E936
  FFF4E925  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF4E92B  F55732            btst    #7, 32h[r5].b
  FFF4E92E  18                bne.s   loc_FFF4E936  ; XREF OUT: 0xFFF4E936:loc_FFF4E936
  FFF4E92F  0568FDFB          bsr.a   sub_FFF0E697  ; XREF OUT: 0xFFF0E697:sub_FFF0E697
  FFF4E933  6101              cmp     #0, r1
  FFF4E935  13                beq.s   loc_FFF4E938  ; XREF OUT: 0xFFF4E938:loc_FFF4E938
loc_FFF4E936:
  ; XREF IN: 0xFFF4E91B(Code_Near_Jump), 0xFFF4E923(Code_Near_Jump), 0xFFF4E92E(Code_Near_Jump)
  FFF4E936  6616              mov.l   #1, r6
loc_FFF4E938:
  ; XREF IN: 0xFFF4E935(Code_Near_Jump)
  FFF4E938  EF61              mov.l   r6, r1
  FFF4E93A  3F6601            rtsd    #4, r6-r6
