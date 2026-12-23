; ============================================================================
; Function: sub_FFF39DF8
; Address:  0xFFF39DF8 - 0xFFF39E20 (size=40 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF39E33 (sub_FFF39E33) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF39DF8:
  ; XREF IN: 0xFFF7F4B4(Data_Offset)
  FFF39DF8  7EA6              push.l  r6
  FFF39DFA  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF39E00  6626              mov.l   #2, r6
  FFF39E02  F55732            btst    #7, 32h[r5].b
  FFF39E05  16                beq.s   loc_FFF39E0B  ; XREF OUT: 0xFFF39E0B:loc_FFF39E0B
  FFF39E06  392D00            bsr.w   sub_FFF39E33  ; XREF OUT: 0xFFF39E33:sub_FFF39E33
  FFF39E09  EF16              mov.l   r1, r6
loc_FFF39E0B:
  ; XREF IN: 0xFFF39E05(Code_Near_Jump)
  FFF39E0B  6602              mov.l   #0, r2
  FFF39E0D  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF39E13  6614              mov.l   #1, r4
  FFF39E15  EF23              mov.l   r2, r3
  FFF39E17  05394EFE          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF39E1B  EF61              mov.l   r6, r1
  FFF39E1D  3F6601            rtsd    #4, r6-r6
