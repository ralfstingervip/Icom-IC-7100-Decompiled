; ============================================================================
; Function: sub_FFF6F51B
; Address:  0xFFF6F51B - 0xFFF6F593 (size=120 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64DD5 (sub_FFF64D38) [Code_Near_Call]
; ============================================================================

sub_FFF6F51B:
  ; XREF IN: 0xFFF64DD5(Code_Near_Call)
  FFF6F51B  6605              mov.l   #0, r5
  FFF6F51D  FB4296270100      mov.l   #byte_12796, r4  ; XREF OUT: 0x00012796:byte_12796
  FFF6F523  C345              mov.b   r5, [r4]
  FFF6F525  FB4298270100      mov.l   #byte_12798, r4  ; XREF OUT: 0x00012798:byte_12798
  FFF6F52B  C345              mov.b   r5, [r4]
  FFF6F52D  FB4297270100      mov.l   #byte_12797, r4  ; XREF OUT: 0x00012797:byte_12797
  FFF6F533  C345              mov.b   r5, [r4]
  FFF6F535  FB429B2B0100      mov.l   #byte_12B9B, r4  ; XREF OUT: 0x00012B9B:byte_12B9B
  FFF6F53B  C345              mov.b   r5, [r4]
  FFF6F53D  FB56FF            mov.l   #-1, r5
  FFF6F540  FB42B02B0000      mov.l   #byte_2BB0, r4  ; XREF OUT: 0x00002BB0:byte_2BB0
  FFF6F546  E345              mov.l   r5, [r4]
  FFF6F548  6604              mov.l   #0, r4
  FFF6F54A  FB32B42B0000      mov.l   #byte_2BB4, r3  ; XREF OUT: 0x00002BB4:byte_2BB4
  FFF6F550  E334              mov.l   r4, [r3]
  FFF6F552  FB329C2B0100      mov.l   #byte_12B9C, r3  ; XREF OUT: 0x00012B9C:byte_12B9C
  FFF6F558  C334              mov.b   r4, [r3]
  FFF6F55A  FB42B82B0000      mov.l   #byte_2BB8, r4  ; XREF OUT: 0x00002BB8:byte_2BB8
  FFF6F560  E345              mov.l   r5, [r4]
  FFF6F562  6605              mov.l   #0, r5
  FFF6F564  FB42BC2B0000      mov.l   #byte_2BBC, r4  ; XREF OUT: 0x00002BBC:byte_2BBC
  FFF6F56A  E345              mov.l   r5, [r4]
  FFF6F56C  FB4299270100      mov.l   #byte_12799, r4  ; XREF OUT: 0x00012799:byte_12799
  FFF6F572  C345              mov.b   r5, [r4]
  FFF6F574  FB429A270100      mov.l   #byte_1279A, r4  ; XREF OUT: 0x0001279A:byte_1279A
  FFF6F57A  C345              mov.b   r5, [r4]
  FFF6F57C  FB42682A0000      mov.l   #byte_2A68, r4  ; XREF OUT: 0x00002A68:byte_2A68
  FFF6F582  5845              movu.b  [r4], r5
  FFF6F584  75251F            and     #1Fh, r5
  FFF6F587  C345              mov.b   r5, [r4]
  FFF6F589  FB42E8880000      mov.l   #byte_88E8, r4  ; XREF OUT: 0x000088E8:byte_88E8
  FFF6F58F  F84500            mov.w   #0, [r4]
  FFF6F592  02                rts
