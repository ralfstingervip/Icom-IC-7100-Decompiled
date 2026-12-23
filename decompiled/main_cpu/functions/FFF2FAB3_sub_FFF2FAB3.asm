; ============================================================================
; Function: sub_FFF2FAB3
; Address:  0xFFF2FAB3 - 0xFFF2FB0D (size=90 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF30645 (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF30B60 (sub_FFF30996) [Code_Near_Call]
;   <- 0xFFF30D91 (sub_FFF30BDD) [Code_Near_Call]
;   <- 0xFFF31286 (sub_FFF31101) [Code_Near_Call]
;   <- 0xFFF314B4 (sub_FFF312EB) [Code_Near_Call]
;   <- 0xFFF33527 (sub_FFF33411) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF5B952 (sub_FFF5B952) [Code_Near_Call]
;   -> 0xFFF5B8E1 (sub_FFF5B8E1) [Code_Near_Call]
;   -> 0xFFF5BE97 (sub_FFF5BE97) [Code_Near_Call]
; ============================================================================

sub_FFF2FAB3:
  ; XREF IN: 0xFFF30645(Code_Near_Call), 0xFFF30B60(Code_Near_Call), 0xFFF30D91(Code_Near_Call), 0xFFF31286(Code_Near_Call), 0xFFF314B4(Code_Near_Call), 0xFFF33527(Code_Near_Call)
  FFF2FAB3  6E68              pushm   r6-r8
  FFF2FAB5  7100E8            add     #-18h, sp, sp
  FFF2FAB8  EF26              mov.l   r2, r6
  FFF2FABA  EF37              mov.l   r3, r7
  FFF2FABC  EF18              mov.l   r1, r8
  FFF2FABE  FB2297C8F9FF      mov.l   #off_FFF9C897, r2  ; XREF OUT: 0xFFF9C897:off_FFF9C897
  FFF2FAC4  6643              mov.l   #4, r3
  FFF2FAC6  EF61              mov.l   r6, r1
  FFF2FAC8  0533BB04          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF2FACC  6101              cmp     #0, r1
  FFF2FACE  2014              beq.b   loc_FFF2FAE2  ; XREF OUT: 0xFFF2FAE2:loc_FFF2FAE2
  FFF2FAD0  FB2297C8F9FF      mov.l   #off_FFF9C897, r2  ; XREF OUT: 0xFFF9C897:off_FFF9C897
  FFF2FAD6  6643              mov.l   #4, r3
  FFF2FAD8  EF71              mov.l   r7, r1
  FFF2FADA  0521BB04          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF2FADE  6101              cmp     #0, r1
  FFF2FAE0  210E              bne.b   loc_FFF2FAEE  ; XREF OUT: 0xFFF2FAEE:loc_FFF2FAEE
loc_FFF2FAE2:
  ; XREF IN: 0xFFF2FACE(Code_Near_Jump)
  FFF2FAE2  EF81              mov.l   r8, r1
  FFF2FAE4  6663              mov.l   #6, r3
  FFF2FAE6  754214            mov.l   #14h, r2
  FFF2FAE9  7F88              sstr.b
  FFF2FAEB  3F6809            rtsd    #24h, r6-r8 ; '$'
loc_FFF2FAEE:
  ; XREF IN: 0xFFF2FAE0(Code_Near_Jump)
  FFF2FAEE  EF01              mov.l   sp, r1
  FFF2FAF0  EF62              mov.l   r6, r2
  FFF2FAF2  0560BE02          bsr.a   sub_FFF5B952  ; XREF OUT: 0xFFF5B952:sub_FFF5B952
  FFF2FAF6  71010C            add     #18h+var_C, sp, r1
  FFF2FAF9  EF72              mov.l   r7, r2
  FFF2FAFB  05E6BD02          bsr.a   sub_FFF5B8E1  ; XREF OUT: 0xFFF5B8E1:sub_FFF5B8E1
  FFF2FAFF  71030C            add     #18h+var_C, sp, r3
  FFF2FB02  EF02              mov.l   sp, r2
  FFF2FB04  EF81              mov.l   r8, r1
  FFF2FB06  0591C302          bsr.a   sub_FFF5BE97  ; XREF OUT: 0xFFF5BE97:sub_FFF5BE97
  FFF2FB0A  3F6809            rtsd    #24h, r6-r8
