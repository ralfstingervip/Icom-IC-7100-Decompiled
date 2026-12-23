; ============================================================================
; Function: sub_FFF0D4CA
; Address:  0xFFF0D4CA - 0xFFF0D4F9 (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0D532 (sub_FFF0D4F9) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Call]
;   -> 0xFFF0D705 (sub_FFF0D705) [Code_Near_Jump]
; ============================================================================

sub_FFF0D4CA:
  ; XREF IN: 0xFFF0D532(Code_Near_Call)
  FFF0D4CA  660F              mov.l   #0, r15
  FFF0D4CC  73F17FCE01        add     #1CE7Fh, r15, r1
  FFF0D4D1  FB228429F8FF      mov.l   #unk_FFF82984, r2  ; XREF OUT: 0xFFF82984:unk_FFF82984
  FFF0D4D7  43F1              sub     r15, r1
  FFF0D4D9  6613              mov.l   #1, r3
  FFF0D4DB  0572A000          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
  FFF0D4DF  6605              mov.l   #0, r5
  FFF0D4E1  735180CE01        add     #1CE80h, r5, r1
  FFF0D4E6  660F              mov.l   #0, r15
  FFF0D4E8  FB22A42DF8FF      mov.l   #unk_FFF82DA4, r2  ; XREF OUT: 0xFFF82DA4:unk_FFF82DA4
  FFF0D4EE  43F1              sub     r15, r1
  FFF0D4F0  6613              mov.l   #1, r3
  FFF0D4F2  055BA000          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
  FFF0D4F6  380F02            bra.w   sub_FFF0D705  ; XREF OUT: 0xFFF0D705:sub_FFF0D705
