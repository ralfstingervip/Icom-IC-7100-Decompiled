; ============================================================================
; Function: sub_FFF3E37B
; Address:  0xFFF3E37B - 0xFFF3E411 (size=150 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3E349 (sub_FFF3E2CF) [Code_Near_Call]
;   <- 0xFFF3E723 (sub_FFF3E6A9) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3E851 (sub_FFF3E851) [Code_Near_Call]
;   -> 0xFFF3E4A3 (sub_FFF3E4A3) [Code_Near_Call]
; ============================================================================

sub_FFF3E37B:
  ; XREF IN: 0xFFF3E349(Code_Near_Call), 0xFFF3E723(Code_Near_Call)
  FFF3E37B  6E67              pushm   r6-r7
  FFF3E37D  5B11              movu.b  r1, r1
  FFF3E37F  FB62C4D90000      mov.l   #byte_D9C4, r6  ; XREF OUT: 0x0000D9C4:byte_D9C4
  FFF3E385  FDC115            shll    #1, r1, r5
  FFF3E388  FB72F8090000      mov.l   #byte_9F8, r7  ; XREF OUT: 0x000009F8:byte_9F8
  FFF3E38E  4B65              add     r6, r5
  FFF3E390  FB421C0A0000      mov.l   #byte_A1C, r4  ; XREF OUT: 0x00000A1C:byte_A1C
  FFF3E396  A1FD              mov.l   r5, 1Ch[r7]
  FFF3E398  F54712            btst    #7, 12h[r4].b
  FFF3E39B  FCDB52            scgeu.l r5
  FFF3E39E  8571              mov.b   r1, 14h[r7]
  FFF3E3A0  715300            add     #0, r5, r3
  FFF3E3A3  12                beq.s   loc_FFF3E3AD  ; XREF OUT: 0xFFF3E3AD:loc_FFF3E3AD
  FFF3E3A4  F972081C0A0000    mov.l   #byte_A1C, 20h[r7]  ; XREF OUT: 0x00000A1C:byte_A1C
  FFF3E3AB  2E1A              bra.b   loc_FFF3E3C5  ; XREF OUT: 0xFFF3E3C5:loc_FFF3E3C5
loc_FFF3E3AD:
  ; XREF IN: 0xFFF3E3A3(Code_Near_Jump)
  FFF3E3AD  39A404            bsr.w   sub_FFF3E851  ; XREF OUT: 0xFFF3E851:sub_FFF3E851
  FFF3E3B0  FB421C0A0000      mov.l   #byte_A1C, r4  ; XREF OUT: 0x00000A1C:byte_A1C
  FFF3E3B6  F54712            btst    #7, 12h[r4].b
  FFF3E3B9  FCDB52            scgeu.l r5
  FFF3E3BC  EF53              mov.l   r5, r3
  FFF3E3BE  F97208E8D90000    mov.l   #byte_D9E8, 20h[r7]  ; XREF OUT: 0x0000D9E8:byte_D9E8
loc_FFF3E3C5:
  ; XREF IN: 0xFFF3E3AB(Code_Near_Jump)
  FFF3E3C5  FB52F8090000      mov.l   #byte_9F8, r5  ; XREF OUT: 0x000009F8:byte_9F8
  FFF3E3CB  7C03              btst    #0, r3
  FFF3E3CD  FCFD5218          bmgeu   #7, 18h[r5].b
  FFF3E3D1  A9FD              mov.l   1Ch[r7], r5
  FFF3E3D3  FB32C073F8FF      mov.l   #unk_FFF873C0, r3  ; XREF OUT: 0xFFF873C0:unk_FFF873C0
  FFF3E3D9  5854              movu.b  [r5], r4
  FFF3E3DB  6601              mov.l   #0, r1
  FFF3E3DD  FE6435            mov.l   [r4, r3], r5
  FFF3E3E0  FB42DECAF9FF      mov.l   #unk_FFF9CADE, r4  ; XREF OUT: 0xFFF9CADE:unk_FFF9CADE
  FFF3E3E6  A07D              mov.l   r5, 4[r7]
  FFF3E3E8  B06D              movu.b  1[r6], r5
  FFF3E3EA  FEC543            movu.b  [r5, r4], r3
  FFF3E3ED  C373              mov.b   r3, [r7]
  FFF3E3EF  39B400            bsr.w   sub_FFF3E4A3  ; XREF OUT: 0xFFF3E4A3:sub_FFF3E4A3
  FFF3E3F2  A87C              mov.l   4[r7], r4
  FFF3E3F4  5875              movu.b  [r7], r5
  FFF3E3F6  6814              shlr    #1, r4
  FFF3E3F8  FF0441            sub     r4, r1, r4
  FFF3E3FB  6015              sub     #1, r5
  FFF3E3FD  A0F4              mov.l   r4, 8[r7]
  FFF3E3FF  5B51              movu.b  r5, r1
  FFF3E401  39A200            bsr.w   sub_FFF3E4A3  ; XREF OUT: 0xFFF3E4A3:sub_FFF3E4A3
  FFF3E404  A87C              mov.l   4[r7], r4
  FFF3E406  6814              shlr    #1, r4
  FFF3E408  4B41              add     r4, r1
  FFF3E40A  6011              sub     #1, r1
  FFF3E40C  A0F9              mov.l   r1, 0Ch[r7]
  FFF3E40E  3F6702            rtsd    #8, r6-r7
