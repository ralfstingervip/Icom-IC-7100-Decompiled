; ============================================================================
; Function: sub_FFF1F315
; Address:  0xFFF1F315 - 0xFFF1F33F (size=42 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF1F315:
  ; XREF IN: 0xFFF7F43C(Data_Offset)
  FFF1F315  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1F31B  F455              btst    #5, [r5].b
  FFF1F31D  FCDB40            sceq.l  r4
  FFF1F320  6602              mov.l   #0, r2
  FFF1F322  7C04              btst    #0, r4
  FFF1F324  FCF452            bmgeu   #5, [r5].b
  FFF1F327  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF1F32D  6614              mov.l   #1, r4
  FFF1F32F  EF23              mov.l   r2, r3
  FFF1F331  391FF9            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1F334  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1F33A  F054              bset    #4, [r5].b
  FFF1F33C  6611              mov.l   #1, r1
  FFF1F33E  02                rts
