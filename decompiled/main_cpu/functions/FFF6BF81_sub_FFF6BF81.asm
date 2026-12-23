; ============================================================================
; Function: sub_FFF6BF81
; Address:  0xFFF6BF81 - 0xFFF6BFB8 (size=55 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF6D12F (sub_FFF6D10D) [Code_Near_Call]
;   <- 0xFFF6D3D3 (sub_FFF6D3AB) [Code_Near_Call]
;   <- 0xFFF6E49E (sub_FFF6E47C) [Code_Near_Call]
;   <- 0xFFF6E742 (sub_FFF6E71A) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9F527: ',.;.;,\x08'
; ============================================================================

sub_FFF6BF81:
  ; XREF IN: 0xFFF6D12F(Code_Near_Call), 0xFFF6D3D3(Code_Near_Call), 0xFFF6E49E(Code_Near_Call), 0xFFF6E742(Code_Near_Call)
  FFF6BF81  6E68              pushm   r6-r8
  FFF6BF83  6080              sub     #8, sp
  FFF6BF85  EF18              mov.l   r1, r8
  FFF6BF87  EF26              mov.l   r2, r6
  FFF6BF89  EF37              mov.l   r3, r7
  FFF6BF8B  FB2227F5F9FF      mov.l   #unk_FFF9F527, r2  ; XREF OUT: 0xFFF9F527:unk_FFF9F527
  FFF6BF91  EF01              mov.l   sp, r1
  FFF6BF93  6663              mov.l   #6, r3
  FFF6BF95  7F8F              smovf
  FFF6BF97  5B66              movu.b  r6, r6
  FFF6BF99  6136              cmp     #3, r6
  FFF6BF9B  2904              blt.b   loc_FFF6BF9F  ; XREF OUT: 0xFFF6BF9F:loc_FFF6BF9F
  FFF6BF9D  6626              mov.l   #2, r6
loc_FFF6BF9F:
  ; XREF IN: 0xFFF6BF9B(Code_Near_Jump)
  FFF6BF9F  5B77              movu.b  r7, r7
  FFF6BFA1  6137              cmp     #3, r7
  FFF6BFA3  2904              blt.b   loc_FFF6BFA7  ; XREF OUT: 0xFFF6BFA7:loc_FFF6BFA7
  FFF6BFA5  6627              mov.l   #2, r7
loc_FFF6BFA7:
  ; XREF IN: 0xFFF6BFA3(Code_Near_Jump)
  FFF6BFA7  FDC164            shll    #1, r6, r4
  FFF6BFAA  4B04              add     sp, r4
  FFF6BFAC  C048              mov.b   [r4], [r8]
  FFF6BFAE  C5480101          mov.b   1[r4], 1[r8]
  FFF6BFB2  C78702            mov.b   r7, 2[r8]
  FFF6BFB5  3F6805            rtsd    #14h, r6-r8
