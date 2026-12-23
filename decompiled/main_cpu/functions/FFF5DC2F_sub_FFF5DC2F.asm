; ============================================================================
; Function: sub_FFF5DC2F
; Address:  0xFFF5DC2F - 0xFFF5DC62 (size=51 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6994C (sub_FFF697B6) [Code_Near_Call]
;   <- 0xFFF69EEF (sub_FFF69D19) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Jump]
; ============================================================================

sub_FFF5DC2F:
  ; XREF IN: 0xFFF6994C(Code_Near_Call), 0xFFF69EEF(Code_Near_Call)
  FFF5DC2F  6E67              pushm   r6-r7
  FFF5DC31  EF15              mov.l   r1, r5
  FFF5DC33  EF37              mov.l   r3, r7
  FFF5DC35  EF26              mov.l   r2, r6
  FFF5DC37  FB123B160100      mov.l   #byte_1163B, r1  ; XREF OUT: 0x0001163B:byte_1163B
  FFF5DC3D  EF52              mov.l   r5, r2
  FFF5DC3F  FB36FF            mov.l   #-1, r3
  FFF5DC42  7F87              smovu
  FFF5DC44  FB4238690000      mov.l   #byte_6938, r4  ; XREF OUT: 0x00006938:byte_6938
  FFF5DC4A  D346              mov.w   r6, [r4]
  FFF5DC4C  FB4221160100      mov.l   #byte_11621, r4  ; XREF OUT: 0x00011621:byte_11621
  FFF5DC52  FB5210150000      mov.l   #byte_1510, r5  ; XREF OUT: 0x00001510:byte_1510
  FFF5DC58  F84402            mov.b   #2, [r4]
  FFF5DC5B  E357              mov.l   r7, [r5]
  FFF5DC5D  6F67              popm    r6-r7
  FFF5DC5F  380CFF            bra.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
