; ============================================================================
; Function: sub_FFF2F397
; Address:  0xFFF2F397 - 0xFFF2F3DC (size=69 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2E85B (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF2EC57 (sub_FFF2E6C3) [Code_Near_Call]
; ============================================================================

sub_FFF2F397:
  ; XREF IN: 0xFFF2E85B(Code_Near_Call), 0xFFF2EC57(Code_Near_Call)
  FFF2F397  FB52FC080000      mov.l   #byte_8FC, r5  ; XREF OUT: 0x000008FC:byte_8FC
  FFF2F39D  5955E3            movu.b  0E3h[r5], r5
  FFF2F3A0  C315              mov.b   r5, [r1]
  FFF2F3A2  6105              cmp     #0, r5
  FFF2F3A4  200C              beq.b   loc_FFF2F3B0  ; XREF OUT: 0xFFF2F3B0:loc_FFF2F3B0
  FFF2F3A6  6155              cmp     #5, r5
  FFF2F3A8  10                beq.s   loc_FFF2F3B0  ; XREF OUT: 0xFFF2F3B0:loc_FFF2F3B0
  FFF2F3A9  6115              cmp     #1, r5
  FFF2F3AB  15                beq.s   loc_FFF2F3B0  ; XREF OUT: 0xFFF2F3B0:loc_FFF2F3B0
  FFF2F3AC  6135              cmp     #3, r5
  FFF2F3AE  2110              bne.b   loc_FFF2F3BE  ; XREF OUT: 0xFFF2F3BE:loc_FFF2F3BE
loc_FFF2F3B0:
  ; XREF IN: 0xFFF2F3A4(Code_Near_Jump), 0xFFF2F3A8(Code_Near_Jump), 0xFFF2F3AB(Code_Near_Jump)
  FFF2F3B0  6211              add     #1, r1
  FFF2F3B2  FB22E2090000      mov.l   #byte_9E2, r2  ; XREF OUT: 0x000009E2:byte_9E2
  FFF2F3B8  754313            mov.l   #13h, r3
  FFF2F3BB  7F8F              smovf
  FFF2F3BD  02                rts
loc_FFF2F3BE:
  ; XREF IN: 0xFFF2F3AE(Code_Near_Jump)
  FFF2F3BE  6125              cmp     #2, r5
  FFF2F3C0  15                beq.s   loc_FFF2F3C5  ; XREF OUT: 0xFFF2F3C5:loc_FFF2F3C5
  FFF2F3C1  6145              cmp     #4, r5
  FFF2F3C3  2118              bne.b   loc_FFF2F3DB  ; XREF OUT: 0xFFF2F3DB:loc_FFF2F3DB
loc_FFF2F3C5:
  ; XREF IN: 0xFFF2F3C0(Code_Near_Jump)
  FFF2F3C5  FB32E0090000      mov.l   #byte_9E0, r3  ; XREF OUT: 0x000009E0:byte_9E0
  FFF2F3CB  D4310A            mov.w   [r3], 14h[r1]
  FFF2F3CE  6211              add     #1, r1
  FFF2F3D0  FB22E2090000      mov.l   #byte_9E2, r2  ; XREF OUT: 0x000009E2:byte_9E2
  FFF2F3D6  754313            mov.l   #13h, r3
  FFF2F3D9  7F8F              smovf
loc_FFF2F3DB:
  ; XREF IN: 0xFFF2F3C3(Code_Near_Jump)
  FFF2F3DB  02                rts
