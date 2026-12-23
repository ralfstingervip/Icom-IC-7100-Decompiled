; ============================================================================
; Function: sub_FFF61E86
; Address:  0xFFF61E86 - 0xFFF61EDB (size=85 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF621AE (sub_FFF621A7) [Code_Near_Jump]
;   <- 0xFFF622A1 (sub_FFF62277) [Code_Near_Call]
;   <- 0xFFF642E3 (sub_FFF641EA) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AD00 (sub_FFF1AD00) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9F08C: '20  -  -  '
; ============================================================================

sub_FFF61E86:
  ; XREF IN: 0xFFF621AE(Code_Near_Jump), 0xFFF622A1(Code_Near_Call), 0xFFF642E3(Code_Near_Call)
  FFF61E86  6E6A              pushm   r6-r10
  FFF61E88  EF37              mov.l   r3, r7
  FFF61E8A  EF2A              mov.l   r2, r10
  FFF61E8C  FB228CF0F9FF      mov.l   #a20_0, r2; "20  -  -  "  ; XREF OUT: 0xFFF9F08C:a20_0
  FFF61E92  66A3              mov.l   #0Ah, r3
  FFF61E94  EF16              mov.l   r1, r6
  FFF61E96  7F8F              smovf
  FFF61E98  EF72              mov.l   r7, r2
  FFF61E9A  716102            add     #2, r6, r1
  FFF61E9D  6613              mov.l   #1, r3
  FFF61E9F  717901            add     #1, r7, r9
  FFF61EA2  055E8EFB          bsr.a   sub_FFF1AD00  ; XREF OUT: 0xFFF1AD00:sub_FFF1AD00
  FFF61EA6  EF92              mov.l   r9, r2
  FFF61EA8  716105            add     #5, r6, r1
  FFF61EAB  6613              mov.l   #1, r3
  FFF61EAD  717802            add     #2, r7, r8
  FFF61EB0  05508EFB          bsr.a   sub_FFF1AD00  ; XREF OUT: 0xFFF1AD00:sub_FFF1AD00
  FFF61EB4  EF82              mov.l   r8, r2
  FFF61EB6  716108            add     #8, r6, r1
  FFF61EB9  6613              mov.l   #1, r3
  FFF61EBB  05458EFB          bsr.a   sub_FFF1AD00  ; XREF OUT: 0xFFF1AD00:sub_FFF1AD00
  FFF61EBF  610A              cmp     #0, r10
  FFF61EC1  2017              beq.b   loc_FFF61ED8  ; XREF OUT: 0xFFF61ED8:loc_FFF61ED8
  FFF61EC3  EF92              mov.l   r9, r2
  FFF61EC5  EFA1              mov.l   r10, r1
  FFF61EC7  6613              mov.l   #1, r3
  FFF61EC9  05378EFB          bsr.a   sub_FFF1AD00  ; XREF OUT: 0xFFF1AD00:sub_FFF1AD00
  FFF61ECD  EF82              mov.l   r8, r2
  FFF61ECF  71A102            add     #2, r10, r1
  FFF61ED2  6613              mov.l   #1, r3
  FFF61ED4  052C8EFB          bsr.a   sub_FFF1AD00  ; XREF OUT: 0xFFF1AD00:sub_FFF1AD00
loc_FFF61ED8:
  ; XREF IN: 0xFFF61EC1(Code_Near_Jump)
  FFF61ED8  3F6A05            rtsd    #14h, r6-r10
