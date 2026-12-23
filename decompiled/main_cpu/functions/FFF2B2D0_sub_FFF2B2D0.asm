; ============================================================================
; Function: sub_FFF2B2D0
; Address:  0xFFF2B2D0 - 0xFFF2B301 (size=49 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF37AFE (sub_FFF37AFC) [Code_Near_Call]
;   <- 0xFFF522EE (sub_FFF522DE) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF36DC8 (sub_FFF36DC8) [Code_Near_Call]
; ============================================================================

sub_FFF2B2D0:
  ; XREF IN: 0xFFF37AFE(Code_Near_Call), 0xFFF522EE(Code_Near_Call)
  FFF2B2D0  7EA6              push.l  r6
  FFF2B2D2  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF2B2D8  5A45B105          movu.b  5B1h[r4], r5
  FFF2B2DC  6606              mov.l   #0, r6
  FFF2B2DE  6105              cmp     #0, r5
  FFF2B2E0  211A              bne.b   loc_FFF2B2FA  ; XREF OUT: 0xFFF2B2FA:loc_FFF2B2FA
  FFF2B2E2  05E6BA00          bsr.a   sub_FFF36DC8  ; XREF OUT: 0xFFF36DC8:sub_FFF36DC8
  FFF2B2E6  6101              cmp     #0, r1
  FFF2B2E8  2014              beq.b   loc_FFF2B2FC  ; XREF OUT: 0xFFF2B2FC:loc_FFF2B2FC
  FFF2B2EA  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2B2F0  594534            movu.b  34h[r4], r5
  FFF2B2F3  6865              shlr    #6, r5
  FFF2B2F5  5B55              movu.b  r5, r5
  FFF2B2F7  6125              cmp     #2, r5
  FFF2B2F9  1B                bne.s   loc_FFF2B2FC  ; XREF OUT: 0xFFF2B2FC:loc_FFF2B2FC
loc_FFF2B2FA:
  ; XREF IN: 0xFFF2B2E0(Code_Near_Jump)
  FFF2B2FA  6616              mov.l   #1, r6
loc_FFF2B2FC:
  ; XREF IN: 0xFFF2B2E8(Code_Near_Jump), 0xFFF2B2F9(Code_Near_Jump)
  FFF2B2FC  EF61              mov.l   r6, r1
  FFF2B2FE  3F6601            rtsd    #4, r6-r6
