; ============================================================================
; Function: sub_FFF6E47C
; Address:  0xFFF6E47C - 0xFFF6E4E3 (size=103 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64DC1 (sub_FFF64D38) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6BF81 (sub_FFF6BF81) [Code_Near_Call]
; ============================================================================

sub_FFF6E47C:
  ; XREF IN: 0xFFF64DC1(Code_Near_Call)
  FFF6E47C  6602              mov.l   #0, r2
  FFF6E47E  FB427A270100      mov.l   #byte_1277A, r4  ; XREF OUT: 0x0001277A:byte_1277A
  FFF6E484  C342              mov.b   r2, [r4]
  FFF6E486  FB427C270100      mov.l   #byte_1277C, r4  ; XREF OUT: 0x0001277C:byte_1277C
  FFF6E48C  C342              mov.b   r2, [r4]
  FFF6E48E  FB427B270100      mov.l   #byte_1277B, r4  ; XREF OUT: 0x0001277B:byte_1277B
  FFF6E494  C342              mov.b   r2, [r4]
  FFF6E496  FB12D0880000      mov.l   #byte_88D0, r1  ; XREF OUT: 0x000088D0:byte_88D0
  FFF6E49C  EF23              mov.l   r2, r3
  FFF6E49E  05E3DAFF          bsr.a   sub_FFF6BF81  ; XREF OUT: 0xFFF6BF81:sub_FFF6BF81
  FFF6E4A2  6605              mov.l   #0, r5
  FFF6E4A4  FB42D0880000      mov.l   #byte_88D0, r4  ; XREF OUT: 0x000088D0:byte_88D0
  FFF6E4AA  90C5              mov.w   r5, 4[r4]
  FFF6E4AC  FB427F270100      mov.l   #byte_1277F, r4  ; XREF OUT: 0x0001277F:byte_1277F
  FFF6E4B2  C345              mov.b   r5, [r4]
  FFF6E4B4  FB4294270000      mov.l   #byte_2794, r4  ; XREF OUT: 0x00002794:byte_2794
  FFF6E4BA  F846FF            mov.l   #-1, [r4]
  FFF6E4BD  FB4298270000      mov.l   #byte_2798, r4  ; XREF OUT: 0x00002798:byte_2798
  FFF6E4C3  E345              mov.l   r5, [r4]
  FFF6E4C5  FB427D270100      mov.l   #byte_1277D, r4  ; XREF OUT: 0x0001277D:byte_1277D
  FFF6E4CB  C345              mov.b   r5, [r4]
  FFF6E4CD  FB427E270100      mov.l   #byte_1277E, r4  ; XREF OUT: 0x0001277E:byte_1277E
  FFF6E4D3  C345              mov.b   r5, [r4]
  FFF6E4D5  FB42A0260000      mov.l   #byte_26A0, r4  ; XREF OUT: 0x000026A0:byte_26A0
  FFF6E4DB  5845              movu.b  [r4], r5
  FFF6E4DD  75251F            and     #1Fh, r5
  FFF6E4E0  C345              mov.b   r5, [r4]
  FFF6E4E2  02                rts
