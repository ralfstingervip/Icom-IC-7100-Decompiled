; ============================================================================
; Function: sub_FFF5B624
; Address:  0xFFF5B624 - 0xFFF5B651 (size=45 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF55681 (sub_FFF5566A) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF5BB70 (sub_FFF5BB70) [Code_Near_Call]
;   -> 0xFFF54D2B (sub_FFF54D2B) [Code_Near_Call]
;   -> 0xFFF5B56C (sub_FFF5B56C) [Code_Near_Call]
;   -> 0xFFF5C180 (sub_FFF5C180) [Code_Near_Call]
;   -> 0xFFF5C212 (sub_FFF5C212) [Code_Near_Call]
; ============================================================================

sub_FFF5B624:
  ; XREF IN: 0xFFF55681(Code_Near_Call)
  FFF5B624  6E67              pushm   r6-r7
  FFF5B626  5B16              movu.b  r1, r6
  FFF5B628  EF61              mov.l   r6, r1
  FFF5B62A  5B27              movu.b  r2, r7
  FFF5B62C  394405            bsr.w   sub_FFF5BB70  ; XREF OUT: 0xFFF5BB70:sub_FFF5BB70
  FFF5B62F  4717              cmp     r1, r7
  FFF5B631  281D              bge.b   loc_FFF5B64E  ; XREF OUT: 0xFFF5B64E:loc_FFF5B64E
  FFF5B633  EF61              mov.l   r6, r1
  FFF5B635  05F696FF          bsr.a   sub_FFF54D2B  ; XREF OUT: 0xFFF54D2B:sub_FFF54D2B
  FFF5B639  EF61              mov.l   r6, r1
  FFF5B63B  EF72              mov.l   r7, r2
  FFF5B63D  392FFF            bsr.w   sub_FFF5B56C  ; XREF OUT: 0xFFF5B56C:sub_FFF5B56C
  FFF5B640  EF61              mov.l   r6, r1
  FFF5B642  EF72              mov.l   r7, r2
  FFF5B644  393C0B            bsr.w   sub_FFF5C180  ; XREF OUT: 0xFFF5C180:sub_FFF5C180
  FFF5B647  EF61              mov.l   r6, r1
  FFF5B649  EF72              mov.l   r7, r2
  FFF5B64B  39C70B            bsr.w   sub_FFF5C212  ; XREF OUT: 0xFFF5C212:sub_FFF5C212
loc_FFF5B64E:
  ; XREF IN: 0xFFF5B631(Code_Near_Jump)
  FFF5B64E  3F6702            rtsd    #8, r6-r7
