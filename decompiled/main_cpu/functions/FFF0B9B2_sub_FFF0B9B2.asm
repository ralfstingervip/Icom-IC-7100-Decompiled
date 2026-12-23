; ============================================================================
; Function: sub_FFF0B9B2
; Address:  0xFFF0B9B2 - 0xFFF0BA0F (size=93 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF0A9AF (sub_FFF0A9AF) [Code_Near_Call]
; ============================================================================

sub_FFF0B9B2:
  ; XREF IN: 0xFFF7DD58(Data_Offset)
  FFF0B9B2  7EA6              push.l  r6
  FFF0B9B4  FB52C3890000      mov.l   #byte_89C3, r5  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0B9BA  FB32AED50000      mov.l   #byte_D5AE, r3  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF0B9C0  C15302            mov.b   2[r5], [r3]
  FFF0B9C3  EF16              mov.l   r1, r6
  FFF0B9C5  054D3003          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF0B9C9  FB32AED50000      mov.l   #byte_D5AE, r3  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF0B9CF  5835              movu.b  [r3], r5
  FFF0B9D1  FD2065            mov.b   r5, [r6+]
  FFF0B9D4  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF0B9DA  F457              btst    #7, [r5].b
  FFF0B9DC  11                beq.s   loc_FFF0B9E5  ; XREF OUT: 0xFFF0B9E5:loc_FFF0B9E5
  FFF0B9DD  7545FF            mov.l   #-1, r5
  FFF0B9E0  FD2065            mov.b   r5, [r6+]
  FFF0B9E3  2E27              bra.b   loc_FFF0BA0A  ; XREF OUT: 0xFFF0BA0A:loc_FFF0BA0A
loc_FFF0B9E5:
  ; XREF IN: 0xFFF0B9DC(Code_Near_Jump)
  FFF0B9E5  5834              movu.b  [r3], r4
  FFF0B9E7  FB32ADD50000      mov.l   #byte_D5AD, r3  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF0B9ED  4434              cmp     [r3], r4
  FFF0B9EF  1A                bne.s   loc_FFF0B9F9  ; XREF OUT: 0xFFF0B9F9:loc_FFF0B9F9
  FFF0B9F0  FB424C080000      mov.l   #byte_84C, r4  ; XREF OUT: 0x0000084C:byte_84C
  FFF0B9F6  EC42              mov.l   [r4], r2
  FFF0B9F8  09                bra.s   loc_FFF0BA01  ; XREF OUT: 0xFFF0BA01:loc_FFF0BA01
loc_FFF0B9F9:
  ; XREF IN: 0xFFF0B9EF(Code_Near_Jump)
  FFF0B9F9  FB52C1D50000      mov.l   #byte_D5C1, r5  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF0B9FF  EC52              mov.l   [r5], r2
loc_FFF0BA01:
  ; XREF IN: 0xFFF0B9F8(Code_Near_Jump)
  FFF0BA01  6613              mov.l   #1, r3
  FFF0BA03  EF61              mov.l   r6, r1
  FFF0BA05  39AAEF            bsr.w   sub_FFF0A9AF  ; XREF OUT: 0xFFF0A9AF:sub_FFF0A9AF
  FFF0BA08  EF16              mov.l   r1, r6
loc_FFF0BA0A:
  ; XREF IN: 0xFFF0B9E3(Code_Near_Jump)
  FFF0BA0A  EF61              mov.l   r6, r1
  FFF0BA0C  3F6601            rtsd    #4, r6-r6
