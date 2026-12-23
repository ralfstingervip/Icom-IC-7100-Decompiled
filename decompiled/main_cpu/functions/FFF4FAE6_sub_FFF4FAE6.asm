; ============================================================================
; Function: sub_FFF4FAE6
; Address:  0xFFF4FAE6 - 0xFFF4FB5A (size=116 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4FE07 (sub_FFF4FE07) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF4E04A (sub_FFF4E04A) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF4F869 (sub_FFF4F869) [Code_Near_Call]
;   -> 0xFFF4E082 (sub_FFF4E082) [Code_Near_Call]
;   -> 0xFFF4F883 (sub_FFF4F883) [Code_Near_Call]
;   -> 0xFFF4E0BC (sub_FFF4E0BC) [Code_Near_Call]
;   -> 0xFFF4F89D (sub_FFF4F89D) [Code_Near_Call]
; ============================================================================

sub_FFF4FAE6:
  ; XREF IN: 0xFFF4FE07(Code_Near_Call)
  FFF4FAE6  6E67              pushm   r6-r7
  FFF4FAE8  0562E5FF          bsr.a   sub_FFF4E04A  ; XREF OUT: 0xFFF4E04A:sub_FFF4E04A
  FFF4FAEC  FB72F9E80000      mov.l   #byte_E8F9, r7  ; XREF OUT: 0x0000E8F9:byte_E8F9
  FFF4FAF2  EF12              mov.l   r1, r2
  FFF4FAF4  EF71              mov.l   r7, r1
  FFF4FAF6  6673              mov.l   #7, r3
  FFF4FAF8  0503BB02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4FAFC  6101              cmp     #0, r1
  FFF4FAFE  2011              beq.b   loc_FFF4FB0F  ; XREF OUT: 0xFFF4FB0F:loc_FFF4FB0F
  FFF4FB00  054AE5FF          bsr.a   sub_FFF4E04A  ; XREF OUT: 0xFFF4E04A:sub_FFF4E04A
  FFF4FB04  EF12              mov.l   r1, r2
  FFF4FB06  EF71              mov.l   r7, r1
  FFF4FB08  6673              mov.l   #7, r3
  FFF4FB0A  7F8F              smovf
  FFF4FB0C  395DFD            bsr.w   sub_FFF4F869  ; XREF OUT: 0xFFF4F869:sub_FFF4F869
loc_FFF4FB0F:
  ; XREF IN: 0xFFF4FAFE(Code_Near_Jump)
  FFF4FB0F  0573E5FF          bsr.a   sub_FFF4E082  ; XREF OUT: 0xFFF4E082:sub_FFF4E082
  FFF4FB13  717607            add     #7, r7, r6
  FFF4FB16  EF12              mov.l   r1, r2
  FFF4FB18  EF61              mov.l   r6, r1
  FFF4FB1A  6673              mov.l   #7, r3
  FFF4FB1C  05DFBA02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4FB20  6101              cmp     #0, r1
  FFF4FB22  2011              beq.b   loc_FFF4FB33  ; XREF OUT: 0xFFF4FB33:loc_FFF4FB33
  FFF4FB24  055EE5FF          bsr.a   sub_FFF4E082  ; XREF OUT: 0xFFF4E082:sub_FFF4E082
  FFF4FB28  EF12              mov.l   r1, r2
  FFF4FB2A  EF61              mov.l   r6, r1
  FFF4FB2C  6673              mov.l   #7, r3
  FFF4FB2E  7F8F              smovf
  FFF4FB30  3953FD            bsr.w   sub_FFF4F883  ; XREF OUT: 0xFFF4F883:sub_FFF4F883
loc_FFF4FB33:
  ; XREF IN: 0xFFF4FB22(Code_Near_Jump)
  FFF4FB33  0589E5FF          bsr.a   sub_FFF4E0BC  ; XREF OUT: 0xFFF4E0BC:sub_FFF4E0BC
  FFF4FB37  71760E            add     #0Eh, r7, r6
  FFF4FB3A  EF12              mov.l   r1, r2
  FFF4FB3C  EF61              mov.l   r6, r1
  FFF4FB3E  6673              mov.l   #7, r3
  FFF4FB40  05BBBA02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4FB44  6101              cmp     #0, r1
  FFF4FB46  2011              beq.b   loc_FFF4FB57  ; XREF OUT: 0xFFF4FB57:loc_FFF4FB57
  FFF4FB48  0574E5FF          bsr.a   sub_FFF4E0BC  ; XREF OUT: 0xFFF4E0BC:sub_FFF4E0BC
  FFF4FB4C  EF12              mov.l   r1, r2
  FFF4FB4E  EF61              mov.l   r6, r1
  FFF4FB50  6673              mov.l   #7, r3
  FFF4FB52  7F8F              smovf
  FFF4FB54  3949FD            bsr.w   sub_FFF4F89D  ; XREF OUT: 0xFFF4F89D:sub_FFF4F89D
loc_FFF4FB57:
  ; XREF IN: 0xFFF4FB46(Code_Near_Jump)
  FFF4FB57  3F6702            rtsd    #8, r6-r7
