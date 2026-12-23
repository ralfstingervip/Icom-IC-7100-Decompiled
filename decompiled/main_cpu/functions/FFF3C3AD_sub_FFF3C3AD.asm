; ============================================================================
; Function: sub_FFF3C3AD
; Address:  0xFFF3C3AD - 0xFFF3C400 (size=83 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3F122 (sub_FFF3F0DB) [Code_Near_Call]
;   <- 0xFFF3F168 (sub_FFF3F0DB) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Jump]
; ============================================================================

sub_FFF3C3AD:
  ; XREF IN: 0xFFF3F122(Code_Near_Call), 0xFFF3F168(Code_Near_Call)
  FFF3C3AD  FBF2D9C00000      mov.l   #byte_C0D9, r15  ; XREF OUT: 0x0000C0D9:byte_C0D9
  FFF3C3B3  5CF5              movu.w  [r15], r5
  FFF3C3B5  5B11              movu.b  r1, r1
  FFF3C3B7  EF54              mov.l   r5, r4
  FFF3C3B9  6101              cmp     #0, r1
  FFF3C3BB  200F              beq.b   loc_FFF3C3CA  ; XREF OUT: 0xFFF3C3CA:loc_FFF3C3CA
  FFF3C3BD  5DF511            movu.w  22h[r15], r5
  FFF3C3C0  71F305            add     #5, r15, r3
  FFF3C3C3  D335              mov.w   r5, [r3]
  FFF3C3C5  D7F501            mov.w   r5, 2[r15]
  FFF3C3C8  2E2A              bra.b   loc_FFF3C3F2  ; XREF OUT: 0xFFF3C3F2:loc_FFF3C3F2
loc_FFF3C3CA:
  ; XREF IN: 0xFFF3C3BB(Code_Near_Jump)
  FFF3C3CA  5B22              movu.b  r2, r2
  FFF3C3CC  6102              cmp     #0, r2
  FFF3C3CE  2019              beq.b   loc_FFF3C3E7  ; XREF OUT: 0xFFF3C3E7:loc_FFF3C3E7
  FFF3C3D0  5DF10F            movu.w  1Eh[r15], r1
  FFF3C3D3  D7F510            mov.w   r5, 20h[r15]
  FFF3C3D6  D5FF0111          mov.w   2[r15], 22h[r15]
  FFF3C3DA  D7F101            mov.w   r1, 2[r15]
  FFF3C3DD  755424            cmp     #24h, r4 ; '$'
  FFF3C3E0  2A1F              bgt.b   loc_FFF3C3FF  ; XREF OUT: 0xFFF3C3FF:loc_FFF3C3FF
  FFF3C3E2  D1FF0E            mov.w   1Ch[r15], [r15]
  FFF3C3E5  2E17              bra.b   loc_FFF3C3FC  ; XREF OUT: 0xFFF3C3FC:loc_FFF3C3FC
loc_FFF3C3E7:
  ; XREF IN: 0xFFF3C3CE(Code_Near_Jump)
  FFF3C3E7  D5FF010F          mov.w   2[r15], 1Eh[r15]
  FFF3C3EB  D5FF1101          mov.w   22h[r15], 2[r15]
  FFF3C3EF  D7F50E            mov.w   r5, 1Ch[r15]
loc_FFF3C3F2:
  ; XREF IN: 0xFFF3C3C8(Code_Near_Jump)
  FFF3C3F2  755424            cmp     #24h, r4 ; '$'
  FFF3C3F5  2A0A              bgt.b   loc_FFF3C3FF  ; XREF OUT: 0xFFF3C3FF:loc_FFF3C3FF
  FFF3C3F7  5DF110            movu.w  20h[r15], r1
  FFF3C3FA  D3F1              mov.w   r1, [r15]
loc_FFF3C3FC:
  ; XREF IN: 0xFFF3C3E5(Code_Near_Jump)
  FFF3C3FC  38F1FC            bra.w   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF3C3FF:
  ; XREF IN: 0xFFF3C3E0(Code_Near_Jump), 0xFFF3C3F5(Code_Near_Jump)
  FFF3C3FF  02                rts
