; ============================================================================
; Function: sub_FFF796FC
; Address:  0xFFF796FC - 0xFFF7973E (size=66 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7A661 (sub_FFF7A65F) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF77E01 (sub_FFF77E01) [Code_Near_Call]
;   -> 0xFFF7A535 (sub_FFF7A535) [Code_Near_Call]
;   -> 0xFFF78068 (sub_FFF78068) [Code_Near_Call]
;   -> 0xFFF77FA9 (sub_FFF77FA9) [Code_Near_Call]
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
; ============================================================================

sub_FFF796FC:
  ; XREF IN: 0xFFF7A661(Code_Near_Call)
  FFF796FC  6E68              pushm   r6-r8
  FFF796FE  FB52EC2B0000      mov.l   #byte_2BEC, r5  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF79704  EC58              mov.l   [r5], r8
  FFF79706  39FBE6            bsr.w   sub_FFF77E01  ; XREF OUT: 0xFFF77E01:sub_FFF77E01
  FFF79709  6607              mov.l   #0, r7
  FFF7970B  711600            add     #0, r1, r6
  FFF7970E  292B              blt.b   loc_FFF79739  ; XREF OUT: 0xFFF79739:loc_FFF79739
  FFF79710  EC81              mov.l   [r8], r1
  FFF79712  05230E00          bsr.a   sub_FFF7A535  ; XREF OUT: 0xFFF7A535:sub_FFF7A535
  FFF79716  6601              mov.l   #0, r1
  FFF79718  3950E9            bsr.w   sub_FFF78068  ; XREF OUT: 0xFFF78068:sub_FFF78068
  FFF7971B  ED8103            mov.l   0Ch[r8], r1
  FFF7971E  EF62              mov.l   r6, r2
  FFF79720  3989E8            bsr.w   sub_FFF77FA9  ; XREF OUT: 0xFFF77FA9:sub_FFF77FA9
  FFF79723  6101              cmp     #0, r1
  FFF79725  15                beq.s   loc_FFF7972A  ; XREF OUT: 0xFFF7972A:loc_FFF7972A
  FFF79726  F11204            bset    #2, 4[r1].b
  FFF79729  0D                bra.s   loc_FFF7972E  ; XREF OUT: 0xFFF7972E:loc_FFF7972E
loc_FFF7972A:
  ; XREF IN: 0xFFF79725(Code_Near_Jump)
  FFF7972A  FB7AFAB9          mov.l   #-4606h, r7
loc_FFF7972E:
  ; XREF IN: 0xFFF79729(Code_Near_Jump)
  FFF7972E  EC81              mov.l   [r8], r1
  FFF79730  051B0E00          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
  FFF79734  EF71              mov.l   r7, r1
  FFF79736  3F6803            rtsd    #0Ch, r6-r8
loc_FFF79739:
  ; XREF IN: 0xFFF7970E(Code_Near_Jump)
  FFF79739  EF61              mov.l   r6, r1
  FFF7973B  3F6803            rtsd    #0Ch, r6-r8
