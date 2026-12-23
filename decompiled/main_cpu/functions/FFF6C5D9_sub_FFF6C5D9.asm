; ============================================================================
; Function: sub_FFF6C5D9
; Address:  0xFFF6C5D9 - 0xFFF6C61F (size=70 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6D511 (sub_FFF6D3AB) [Code_Near_Call]
;   <- 0xFFF6D64A (sub_FFF6D59D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6BFB8 (sub_FFF6BFB8) [Code_Near_Call]
; ============================================================================

sub_FFF6C5D9:
  ; XREF IN: 0xFFF6D511(Code_Near_Call), 0xFFF6D64A(Code_Near_Call)
  FFF6C5D9  6E6A              pushm   r6-r10
  FFF6C5DB  6607              mov.l   #0, r7
  FFF6C5DD  EF78              mov.l   r7, r8
  FFF6C5DF  EF16              mov.l   r1, r6
  FFF6C5E1  EF29              mov.l   r2, r9
  FFF6C5E3  FBA2207CF8FF      mov.l   #byte_FFF87C20, r10; BE32 data -> 0xFFF9F3F0  ; XREF OUT: 0xFFF87C20:byte_FFF87C20
loc_FFF6C5E9:
  ; XREF IN: 0xFFF6C600(Code_Near_Jump)
  FFF6C5E9  EF61              mov.l   r6, r1
  FFF6C5EB  EF82              mov.l   r8, r2
  FFF6C5ED  EFA3              mov.l   r10, r3
  FFF6C5EF  39C9F9            bsr.w   sub_FFF6BFB8  ; XREF OUT: 0xFFF6BFB8:sub_FFF6BFB8
  FFF6C5F2  4B16              add     r1, r6
  FFF6C5F4  4B17              add     r1, r7
  FFF6C5F6  6218              add     #1, r8
  FFF6C5F8  FD2069            mov.b   r9, [r6+]
  FFF6C5FB  6217              add     #1, r7
  FFF6C5FD  755814            cmp     #14h, r8
  FFF6C600  29E9              blt.b   loc_FFF6C5E9  ; XREF OUT: 0xFFF6C5E9:loc_FFF6C5E9
  FFF6C602  EFA3              mov.l   r10, r3
  FFF6C604  754214            mov.l   #14h, r2
  FFF6C607  EF61              mov.l   r6, r1
  FFF6C609  39AFF9            bsr.w   sub_FFF6BFB8  ; XREF OUT: 0xFFF6BFB8:sub_FFF6BFB8
  FFF6C60C  4B17              add     r1, r7
  FFF6C60E  6227              add     #2, r7
  FFF6C610  4B16              add     r1, r6
  FFF6C612  FB42C3F2F9FF      mov.l   #asc_FFF9F2C3, r4; "\r\n"  ; XREF OUT: 0xFFF9F2C3:asc_FFF9F2C3
  FFF6C618  5B71              movu.b  r7, r1
  FFF6C61A  D046              mov.w   [r4], [r6]
  FFF6C61C  3F6A05            rtsd    #14h, r6-r10
