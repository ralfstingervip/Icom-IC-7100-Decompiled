; ============================================================================
; Function: sub_FFF5A5C4
; Address:  0xFFF5A5C4 - 0xFFF5A5EE (size=42 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF5A232 (sub_FFF5A21E) [Code_Near_Call]
;   <- 0xFFF5A3A9 (sub_FFF5A396) [Code_Near_Call]
;   <- 0xFFF5A4C0 (sub_FFF5A4AD) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
; ============================================================================

sub_FFF5A5C4:
  ; XREF IN: 0xFFF5A232(Code_Near_Call), 0xFFF5A3A9(Code_Near_Call), 0xFFF5A4C0(Code_Near_Call)
  FFF5A5C4  7EA6              push.l  r6
  FFF5A5C6  0531B7FD          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF5A5CA  FB4215F70000      mov.l   #byte_F715, r4  ; XREF OUT: 0x0000F715:byte_F715
  FFF5A5D0  5845              movu.b  [r4], r5
  FFF5A5D2  6105              cmp     #0, r5
  FFF5A5D4  210F              bne.b   loc_FFF5A5E3  ; XREF OUT: 0xFFF5A5E3:loc_FFF5A5E3
  FFF5A5D6  FB4216F70000      mov.l   #byte_F716, r4  ; XREF OUT: 0x0000F716:byte_F716
  FFF5A5DC  5845              movu.b  [r4], r5
  FFF5A5DE  6606              mov.l   #0, r6
  FFF5A5E0  6105              cmp     #0, r5
  FFF5A5E2  13                beq.s   loc_FFF5A5E5  ; XREF OUT: 0xFFF5A5E5:loc_FFF5A5E5
loc_FFF5A5E3:
  ; XREF IN: 0xFFF5A5D4(Code_Near_Jump)
  FFF5A5E3  6616              mov.l   #1, r6
loc_FFF5A5E5:
  ; XREF IN: 0xFFF5A5E2(Code_Near_Jump)
  FFF5A5E5  052FB7FD          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF5A5E9  EF61              mov.l   r6, r1
  FFF5A5EB  3F6601            rtsd    #4, r6-r6
