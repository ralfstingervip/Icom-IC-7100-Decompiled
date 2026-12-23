; ============================================================================
; Function: sub_FFF5F974
; Address:  0xFFF5F974 - 0xFFF5F9E5 (size=113 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5FC1B (sub_FFF5FB2F) [Code_Near_Call]
; ============================================================================

sub_FFF5F974:
  ; XREF IN: 0xFFF5FC1B(Code_Near_Call)
  FFF5F974  7EA6              push.l  r6
  FFF5F976  FB6248170000      mov.l   #byte_1748, r6  ; XREF OUT: 0x00001748:byte_1748
  FFF5F97C  EC65              mov.l   [r6], r5
  FFF5F97E  EF1F              mov.l   r1, r15
  FFF5F980  6601              mov.l   #0, r1
  FFF5F982  61A5              cmp     #0Ah, r5
  FFF5F984  213E              bne.b   loc_FFF5F9C2  ; XREF OUT: 0xFFF5F9C2:loc_FFF5F9C2
  FFF5F986  FB429C170000      mov.l   #byte_179C, r4  ; XREF OUT: 0x0000179C:byte_179C
  FFF5F98C  EC45              mov.l   [r4], r5
  FFF5F98E  7705020002        cmp     #20002h, r5
  FFF5F993  2126              bne.b   loc_FFF5F9B9  ; XREF OUT: 0xFFF5F9B9:loc_FFF5F9B9
  FFF5F995  EC65              mov.l   [r6], r5
  FFF5F997  6604              mov.l   #0, r4
  FFF5F999  6015              sub     #1, r5
  FFF5F99B  E365              mov.l   r5, [r6]
  FFF5F99D  EF41              mov.l   r4, r1
loc_FFF5F99F:
  ; XREF IN: 0xFFF5F9B7(Code_Near_Jump)
  FFF5F99F  068464            cmp     [r6].l, r4
  FFF5F9A2  2220              bgeu.b  loc_FFF5F9C2  ; XREF OUT: 0xFFF5F9C2:loc_FFF5F9C2
  FFF5F9A4  FB324C170000      mov.l   #byte_174C, r3  ; XREF OUT: 0x0000174C:byte_174C
  FFF5F9AA  4B13              add     r1, r3
  FFF5F9AC  E13302            mov.l   8[r3], [r3]
  FFF5F9AF  E5330301          mov.l   0Ch[r3], 4[r3]
  FFF5F9B3  6281              add     #8, r1
  FFF5F9B5  6214              add     #1, r4
  FFF5F9B7  2EE8              bra.b   loc_FFF5F99F  ; XREF OUT: 0xFFF5F99F:loc_FFF5F99F
loc_FFF5F9B9:
  ; XREF IN: 0xFFF5F993(Code_Near_Jump)
  FFF5F9B9  7705010002        cmp     #20001h, r5
  FFF5F9BE  2024              beq.b   loc_FFF5F9E2  ; XREF OUT: 0xFFF5F9E2:loc_FFF5F9E2
  FFF5F9C0  2E22              bra.b   loc_FFF5F9E2  ; XREF OUT: 0xFFF5F9E2:loc_FFF5F9E2
loc_FFF5F9C2:
  ; XREF IN: 0xFFF5F984(Code_Near_Jump), 0xFFF5F9A2(Code_Near_Jump)
  FFF5F9C2  EC61              mov.l   [r6], r1
  FFF5F9C4  FB524C170000      mov.l   #byte_174C, r5  ; XREF OUT: 0x0000174C:byte_174C
  FFF5F9CA  6C31              shll    #3, r1
  FFF5F9CC  4B51              add     r5, r1
  FFF5F9CE  E31F              mov.l   r15, [r1]
  FFF5F9D0  EC63              mov.l   [r6], r3
  FFF5F9D2  6245              add     #4, r5
  FFF5F9D4  6C33              shll    #3, r3
  FFF5F9D6  4B35              add     r3, r5
  FFF5F9D8  E352              mov.l   r2, [r5]
  FFF5F9DA  EC65              mov.l   [r6], r5
  FFF5F9DC  6611              mov.l   #1, r1
  FFF5F9DE  6215              add     #1, r5
  FFF5F9E0  E365              mov.l   r5, [r6]
loc_FFF5F9E2:
  ; XREF IN: 0xFFF5F9BE(Code_Near_Jump), 0xFFF5F9C0(Code_Near_Jump)
  FFF5F9E2  3F6601            rtsd    #4, r6-r6
