; ============================================================================
; Function: sub_FFF3A0B5
; Address:  0xFFF3A0B5 - 0xFFF3A10F (size=90 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3A118 (sub_FFF3A10F) [Code_Near_Call]
;   <- 0xFFF3A920 (sub_FFF3A919) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2B0F0 (sub_FFF2B0F0) [Code_Near_Call]
;   -> 0xFFF1ABDB (sub_FFF1ABDB) [Code_Near_Call]
; ============================================================================

sub_FFF3A0B5:
  ; XREF IN: 0xFFF3A118(Code_Near_Call), 0xFFF3A920(Code_Near_Call)
  FFF3A0B5  6E67              pushm   r6-r7
  FFF3A0B7  EF27              mov.l   r2, r7
  FFF3A0B9  FB22CFC00000      mov.l   #byte_C0CF, r2  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3A0BF  592431            movu.b  31h[r2], r4
  FFF3A0C2  EF16              mov.l   r1, r6
  FFF3A0C4  6DD4              shll    #1Dh, r4
  FFF3A0C6  69E4              shlr    #1Eh, r4
  FFF3A0C8  6C14              shll    #1, r4
  FFF3A0CA  714164            add     #64h, r4, r1 ; 'd'
  FFF3A0CD  5B11              movu.b  r1, r1
  FFF3A0CF  052110FF          bsr.a   sub_FFF2B0F0  ; XREF OUT: 0xFFF2B0F0:sub_FFF2B0F0
  FFF3A0D3  FB324ED50000      mov.l   #byte_D54E, r3  ; XREF OUT: 0x0000D54E:byte_D54E
  FFF3A0D9  E036              mov.l   [r3], [r6]
  FFF3A0DB  FB22CFC00000      mov.l   #byte_C0CF, r2  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3A0E1  592431            movu.b  31h[r2], r4
  FFF3A0E4  6DD4              shll    #1Dh, r4
  FFF3A0E6  69E4              shlr    #1Eh, r4
  FFF3A0E8  6C14              shll    #1, r4
  FFF3A0EA  714165            add     #65h, r4, r1 ; 'e'
  FFF3A0ED  5B11              movu.b  r1, r1
  FFF3A0EF  050110FF          bsr.a   sub_FFF2B0F0  ; XREF OUT: 0xFFF2B0F0:sub_FFF2B0F0
  FFF3A0F3  FB324ED50000      mov.l   #byte_D54E, r3  ; XREF OUT: 0x0000D54E:byte_D54E
  FFF3A0F9  EC34              mov.l   [r3], r4
  FFF3A0FB  E374              mov.l   r4, [r7]
  FFF3A0FD  068464            cmp     [r6].l, r4
  FFF3A100  220C              bgeu.b  loc_FFF3A10C  ; XREF OUT: 0xFFF3A10C:loc_FFF3A10C
  FFF3A102  6643              mov.l   #4, r3
  FFF3A104  EF61              mov.l   r6, r1
  FFF3A106  EF72              mov.l   r7, r2
  FFF3A108  05D30AFE          bsr.a   sub_FFF1ABDB  ; XREF OUT: 0xFFF1ABDB:sub_FFF1ABDB
loc_FFF3A10C:
  ; XREF IN: 0xFFF3A100(Code_Near_Jump)
  FFF3A10C  3F6702            rtsd    #8, r6-r7
