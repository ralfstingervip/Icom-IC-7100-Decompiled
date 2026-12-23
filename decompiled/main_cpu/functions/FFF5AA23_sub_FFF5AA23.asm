; ============================================================================
; Function: sub_FFF5AA23
; Address:  0xFFF5AA23 - 0xFFF5AA88 (size=101 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5AC25 (sub_FFF5ABCC) [Code_Near_Call]
;   <- 0xFFF5AC3B (sub_FFF5ABCC) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF1AA89 (sub_FFF1AA89) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF5ABAC (sub_FFF5ABAC) [Code_Near_Call]
;   -> 0xFFF1AAA0 (sub_FFF1AAA0) [Code_Near_Call]
; ============================================================================

sub_FFF5AA23:
  ; XREF IN: 0xFFF5AC25(Code_Near_Call), 0xFFF5AC3B(Code_Near_Call)
  FFF5AA23  6E6A              pushm   r6-r10
  FFF5AA25  5B18              movu.b  r1, r8
  FFF5AA27  5B3A              movu.b  r3, r10
  FFF5AA29  FDC384            shll    #3, r8, r4
  FFF5AA2C  FB62F7FB0000      mov.l   #byte_FBF7, r6  ; XREF OUT: 0x0000FBF7:byte_FBF7
  FFF5AA32  EF29              mov.l   r2, r9
  FFF5AA34  4B46              add     r4, r6
  FFF5AA36  FB7297FC0000      mov.l   #byte_FC97, r7  ; XREF OUT: 0x0000FC97:byte_FC97
  FFF5AA3C  610A              cmp     #0, r10
  FFF5AA3E  2110              bne.b   loc_FFF5AA4E  ; XREF OUT: 0xFFF5AA4E:loc_FFF5AA4E
  FFF5AA40  FB62A4FB0000      mov.l   #byte_FBA4, r6  ; XREF OUT: 0x0000FBA4:byte_FBA4
  FFF5AA46  4B46              add     r4, r6
  FFF5AA48  FB72F4FB0000      mov.l   #byte_FBF4, r7  ; XREF OUT: 0x0000FBF4:byte_FBF4
loc_FFF5AA4E:
  ; XREF IN: 0xFFF5AA3E(Code_Near_Jump)
  FFF5AA4E  EF71              mov.l   r7, r1
  FFF5AA50  EF82              mov.l   r8, r2
  FFF5AA52  053700FC          bsr.a   sub_FFF1AA89  ; XREF OUT: 0xFFF1AA89:sub_FFF1AA89
  FFF5AA56  6111              cmp     #1, r1
  FFF5AA58  2010              beq.b   loc_FFF5AA68  ; XREF OUT: 0xFFF5AA68:loc_FFF5AA68
  FFF5AA5A  6683              mov.l   #8, r3
  FFF5AA5C  EF91              mov.l   r9, r1
  FFF5AA5E  EF62              mov.l   r6, r2
  FFF5AA60  059B0B02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF5AA64  6101              cmp     #0, r1
  FFF5AA66  201F              beq.b   loc_FFF5AA85  ; XREF OUT: 0xFFF5AA85:loc_FFF5AA85
loc_FFF5AA68:
  ; XREF IN: 0xFFF5AA58(Code_Near_Jump)
  FFF5AA68  6683              mov.l   #8, r3
  FFF5AA6A  EF92              mov.l   r9, r2
  FFF5AA6C  EF61              mov.l   r6, r1
  FFF5AA6E  7F8F              smovf
  FFF5AA70  6674              mov.l   #7, r4
  FFF5AA72  EF91              mov.l   r9, r1
  FFF5AA74  EF82              mov.l   r8, r2
  FFF5AA76  EFA3              mov.l   r10, r3
  FFF5AA78  393401            bsr.w   sub_FFF5ABAC  ; XREF OUT: 0xFFF5ABAC:sub_FFF5ABAC
  FFF5AA7B  6603              mov.l   #0, r3
  FFF5AA7D  EF71              mov.l   r7, r1
  FFF5AA7F  EF82              mov.l   r8, r2
  FFF5AA81  051F00FC          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
loc_FFF5AA85:
  ; XREF IN: 0xFFF5AA66(Code_Near_Jump)
  FFF5AA85  3F6A05            rtsd    #14h, r6-r10
